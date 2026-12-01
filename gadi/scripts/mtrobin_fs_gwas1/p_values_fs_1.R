########################################################################
# GADI:

# Obtain p-value from MR-MtRobin results:
# Uses a resampling procedure to estimate the p_value for a MR-MtRobin object:
# param MR_MtRobin_res a list object returned by \code{MR_MtRobin}.
# param nsamp integer of the number of samples to use in estimating \eqn{P}-value using a null distribution.
# param use_nonconverge logical of whether to use samples resulting in non-convergence of random slope
# return A list of two elements:
# \tabular{ll}{\code{pvalue} \tab numeric of the estimated \eqn{P}-value.
# \code{nsamp_used} \tab integer of the number of samples used in estimating the \eqn{P}-value.
# \code{nsamp_used} is returned because not all \code{nsamp} may be used +
# If \code{use_nonconverge=FALSE} (samples will be dropped if the model does not converge or results in a singular fit of the random slope).
# myRes <- MR_MtRobin(snpID,gwas_betas,gwas_se,eqtl_betas,eqtl_se,eqtl_pvals,LD)
# MR_MtRobin_resample(MR_MtRobin_res=myRes, nsamp=1e4, use_nonconverge=FALSE)

# Load packages:
library(lme4)
library(mvtnorm)
library(data.table)
library(parallel)

# Load main results:
results_1 <- readRDS("/scratch/ab12/abc123/p_values/long_covid_main_fs_1.rds")
# Filter out errors:
results_1 <- results_1[!sapply(results_1, function(x) inherits(x, "simpleError"))]
# Export:
saveRDS(results_1, "/scratch/ab12/abc123/p_values/long_covid_main_fs_1_no_errors.rds")

# Updated Function to calculate the p-value and FDR with parallel processing:
MR_MtRobin_resample <- function(results_1_path, nsamp=1e4, use_nonconverge=FALSE, output_file_path, num_cpus=1){
  # Check and load the results_1 dataset from the specified path:
  if(file.exists(results_1_path)){
    results_1 <- readRDS(results_1_path)
  } else {
    stop("The specified file path for results_1 does not exist.")
  }
  # Initialize a list to store results for each gene:
  pvalues_results <- list()
  # Loop over each gene:
  for(gene_id in names(results_1)) {
    # Check if necessary components are present and not NULL:
    if(is.null(results_1[[gene_id]][["lme_res"]]) || is.null(results_1[[gene_id]][["gwas_res"]]) || is.null(results_1[[gene_id]][["LD"]])) {
      next
    }
    # Create slopes for each information:
    lme_res <- results_1[[gene_id]][["lme_res"]]
    gwas_res <- results_1[[gene_id]][["gwas_res"]]
    LD <- results_1[[gene_id]][["LD"]]
    # Extract data from MR-MtRobin results:
    eqtl_betas <- lme_res@frame$beta_x
    snpID <- lme_res@frame$snpID
    weights <- lme_res@frame$weights
    tstat_MR_MtRobin <- summary(lme_res)$coefficients[1,3]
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
    pval <- round(mean(abs(tstat_nulls) >= abs(tstat_MR_MtRobin)), digits = 3)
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
MR_MtRobin_resample(
  results_1_path = "/scratch/ab12/abc123/p_values/long_covid_main_fs_1_no_errors.rds",
  nsamp = 10000, # Number of bootstrap samples
  use_nonconverge = FALSE, # Whether to use non-converging results, typically FALSE
  output_file_path = "/scratch/ab12/abc123/p_values/MR_pvalue_FDR_results_fs1.txt",
  num_cpus = 48 # Number of CPUs
)
