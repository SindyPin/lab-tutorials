# Mt_Robin function:

# Step 1: Load the required libraries:
library(base) # R package installed by default
library(utils) # R package installed by default
library(parallel) # R package installed by default
library(Matrix) # R package installed by default
library(methods) # R package installed by default
library(stats) # R package installed by default
library(lme4) # It needs to be installed separately
library(data.table) # It needs to be installed separately

# Step 2: Main Mt_Robin function:
MR_MtRobin <- function(MR_MtRobin_input,pval_thresh=0.001){
  snpID <- MR_MtRobin_input$snpID
  gwas_betas <- MR_MtRobin_input$gwas_betas
  gwas_se <- MR_MtRobin_input$gwas_se
  eqtl_betas <- MR_MtRobin_input$eqtl_betas
  eqtl_se <- MR_MtRobin_input$eqtl_se
  eqtl_pvals <- MR_MtRobin_input$eqtl_pvals
  LD <- MR_MtRobin_input$LD

  if(ncol(eqtl_betas) != ncol(eqtl_se) | ncol(eqtl_betas) != ncol(eqtl_pvals)){
    stop("eQTL betas, SE and p-values do not all have same number of columns")
  }

  ## determine number of tissues (or conditions/studies/etc.)
  nT <- ncol(eqtl_betas)

  ## rename columns for standardized processing
  colnames(eqtl_betas) <- paste0("beta_",1:nT)
  colnames(eqtl_se) <- paste0("SE_",1:nT)
  colnames(eqtl_pvals) <- paste0("pvalue_",1:nT)

  ## combine eQTL results into data.table
  eqtl_res <- data.table::data.table(snpID,eqtl_betas,eqtl_se,eqtl_pvals)

  # reshape to long format (each SNP-gene-tissue will be row)
  eQTL_res_melt <- data.table::melt(eqtl_res,id.vars=c("snpID"),
                                    measure.vars=patterns("^beta_","^SE_","^pvalue_"),value.name=c("beta","se","pvalue"),
                                    variable.name="tissue")

  ## subset to strong instrumental variables (based on p-value threshold)
  eQTL_res_melt_PltThresh <- subset(eQTL_res_melt, pvalue < pval_thresh)

  ## set up gwas data for merging
  gwas_res <- data.table::data.table(snpID=snpID,gwas_beta=gwas_betas,gwas_se=gwas_se)

  ## merge eQTL and GWAS results
  data.table::setkey(eQTL_res_melt_PltThresh,snpID)
  data.table::setkey(gwas_res,snpID)
  merged_res <- data.table::merge.data.table(eQTL_res_melt_PltThresh,gwas_res)

  ## set up coefficients for reverse regression
  beta_x <- matrix(merged_res$beta,ncol=1)
  beta_y <- matrix(merged_res$gwas_beta,ncol=1)

  ## standard errors (for weights)
  se_x <- matrix(merged_res$se,ncol=1)
  se_y <- matrix(merged_res$gwas_se,ncol=1) ## not used by function; used in resampling (consider returning with results)

  ## identifiers
  snpID <- merged_res$snpID
  lme_res <- lme4::lmer(beta_x~(beta_y-1)+(beta_y-1|snpID),weights=1/se_x^2)

  ## return results from weighted regression with random slopes (and correlated errors) along with GWAS SE and LD (needed for resampling)
  return(list(lme_res=lme_res,gwas_res=gwas_res,LD=LD))
}

# Step 3: Read the previous file:
result_setup <- readRDS("/data/long_covid_setup_fs_1.rds")

# Step 4: Apply the main Mt_Robin function using parallel processing:
no_cores <- 38

cl <- makeCluster(no_cores) # Create a cluster with the number of cores
clusterExport(cl, "MR_MtRobin") # Export the MR_MtRobin function to all the nodes of the cluster
result_list_MtRobin <- parLapply(cl, result_setup, function(MR_MtRobin_input) {
  tryCatch({
    MR_MtRobin(MR_MtRobin_input = MR_MtRobin_input)
  }, error = function(e) print(e))
})
stopCluster(cl) # Stop the cluster once the computation is done

# Step 5: The names of the results will correspond to the gene ids:
names(result_list_MtRobin) <- names(result_setup)

# Step 6: Save the previous result as a .rds file:
saveRDS(result_list_MtRobin, file = "/data/long_covid_main_fs_1.rds")
