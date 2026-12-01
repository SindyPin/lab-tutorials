########################################################################
# GADI:

# Obtain p-value from the model results:
# Uses a resampling procedure to estimate the p_value for a the model object:
# param model_res a list object returned by \code{fit_model}.
# param nsamp integer of the number of samples to use in estimating \eqn{P}-value using a null distribution.
# param use_nonconverge logical of whether to use samples resulting in non-convergence of random slope
# return A list of two elements:
# \tabular{ll}{\code{pvalue} \tab numeric of the estimated \eqn{P}-value.
# \code{nsamp_used} \tab integer of the number of samples used in estimating the \eqn{P}-value.
# \code{nsamp_used} is returned because not all \code{nsamp} may be used +
# If \code{use_nonconverge=FALSE} (samples will be dropped if the model does not converge or results in a singular fit of the random slope).
# myRes <- fit_model(snpID,gwas_betas,gwas_se,eqtl_betas,eqtl_se,eqtl_pvals,LD)
# resample_pvalues(model_res=myRes, nsamp=1e4, use_nonconverge=FALSE)

# Load packages:
library(lme4)
library(mvtnorm)
library(data.table)
library(parallel)

# Load main results:
results_main <- readRDS("/scratch/ab12/abc123/stage4/stage3_results.rds")
# Filter out errors:
results_main <- results_main[!sapply(results_main, function(x) inherits(x, "simpleError"))]
# Export:
saveRDS(results_main, "/scratch/ab12/abc123/stage4/stage3_results_clean.rds")

# Updated Function to calculate the p-value and FDR with parallel processing:
resample_pvalues <- function(results_path, nsamp=1e4, use_nonconverge=FALSE, output_file_path, num_cpus=1){
  # Check and load the results_main dataset from the specified path:
  if(file.exists(results_path)){
    results_main <- readRDS(results_path)
  } else {
    stop("The specified file path for results_main does not exist.")
  }
  # Initialize a list to store results for each gene:
  pvalues_results <- list()
  # Loop over each gene:
  for(gene_id in names(results_main)) {
    # Check if necessary components are present and not NULL:
    if(is.null(results_main[[gene_id]][["lme_res"]]) || is.null(results_main[[gene_id]][["gwas_res"]]) || is.null(results_main[[gene_id]][["LD"]])) {
      next
    }
    # Create slopes for each information:
    lme_res <- results_main[[gene_id]][["lme_res"]]
    gwas_res <- results_main[[gene_id]][["gwas_res"]]
    LD <- results_main[[gene_id]][["LD"]]
    # Extract data from the model results:
    eqtl_betas <- lme_res@frame$beta_x
    snpID <- lme_res@frame$snpID
    weights <- lme_res@frame$weights
    tstat_fit_model <- summary(lme_res)$coefficients[1,3]
    gwas_se <- gwas_res$gwas_se
    # Bootstrapped null distribution, accounting for LD correlations:
    beta_gwas_nullMat <- mvtnorm::rmvnorm(nsamp, mean=rep(0, length(gwas_se)), sigma=diag(gwas_se) %*% LD %*% diag(gwas_se))
    colnames(beta_gwas_nullMat) <- gwas_res$snpID
    # Return data types:
    tstat_nulls <- mclapply(1:nsamp, function(i) {
      beta_gwas_null <- beta_gwas_nullMat[i, snpID]
      tryCatch({
        # LMM equation:
        lme_null <- lme4::lmer(eqtl_betas~(beta_gwas_null-1)+(beta_gwas_null-1|snpID), weights=weights)
        return(summary(lme_null)$coefficients[1,3])
      }, error=function(e) {
        if(!use_nonconverge) return(NA)
      })
    }, mc.cores = num_cpus)
    tstat_nulls <- unlist(tstat_nulls)
    tstat_nulls <- tstat_nulls[!is.na(tstat_nulls)] # Remove NAs
    nsamp_used <- length(tstat_nulls)
    # Calculate the p-value and round it to 3 decimal places:
    pval <- round(mean(abs(tstat_nulls) >= abs(tstat_fit_model)), digits = 3)
    # Store the results for the current gene in the list:
    pvalues_results[[gene_id]] <- list(pvalue=pval, nsamp_used=nsamp_used)
  }
  # Calculate FDR:
  all_pvalues <- sapply(pvalues_results, function(x) x$pvalue)
  fdr_values <- p.adjust(all_pvalues, method = "BH")
  # Combine results with FDR values:
  for(i in seq_along(fdr_values)) {
    pvalues_results[[names(fdr_values)[i]]]$fdr <- fdr_values[i]
  }
  # Prepare results dataframe:
  results_df <- do.call(rbind, lapply(names(pvalues_results), function(gene_id) {
    data.frame(gene_id = gene_id,
               pvalue = sprintf("%.3f", pvalues_results[[gene_id]]$pvalue), # Format pvalue with 3 decimal places
               nsamp_used = pvalues_results[[gene_id]]$nsamp_used,
               fdr = sprintf("%.15f", pvalues_results[[gene_id]]$fdr), # Keep full precision for fdr
               stringsAsFactors = FALSE)
  }))
  # Write the results to the output file, ensuring the formatting is kept
  write.table(results_df, file = output_file_path, sep = "\t", row.names = FALSE, quote = FALSE, col.names = TRUE)
  return(pvalues_results)
}

# Call the previous function:
resample_pvalues(
  results_path = "/scratch/ab12/abc123/stage4/stage3_results_clean.rds",
  nsamp = 10000, # Number of bootstrap samples
  use_nonconverge = FALSE, # Whether to use non-converging results, typically FALSE
  output_file_path = "/scratch/ab12/abc123/stage4/stage4_pvalues_fdr.txt",
  num_cpus = 48 # Number of CPUs
)
