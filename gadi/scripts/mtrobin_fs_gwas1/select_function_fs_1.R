# select_IV function:

library(matrixStats) # It needs to be installed separately
#library(BiocManager) # It needs to be installed separately
library(snpStats) # It needs to be installed separately
library(utils) # R package installed by default
library(parallel) # R package installed by default

# Step 1: Open the eQTL file:
eqtl_covid_exposure <- read.table("/data/eqtl_all_tissues_110.txt",
                                  header = TRUE,
                                  sep = "",
                                  stringsAsFactors = FALSE)

# Step 2: Open the GWAS input data set:
gwas_covid_outcome <- read.table("/data/long_covid_gwas_1_subset.txt",
                                 header = TRUE,
                                 sep = "",
                                 stringsAsFactors = FALSE)

# Step 3: Open the genes input data set:
all_genes <- read.table("/data/all_genes_110.txt",
                        header = TRUE,
                        sep = "",
                        stringsAsFactors = FALSE)

# Step 4: Convert the previous list of genes into a vector:
all_genes_vector <- all_genes$gene_id

# Step 5: Save the paths of the GTEx files:
gtex_covid_bed <- "/data/WGS_GTEx_long_covid_rsID.bed"
gtex_covid_bim <- "/data/WGS_GTEx_long_covid_rsID.bim"
gtex_covid_fam <- "/data/WGS_GTEx_long_covid_rsID.fam"

# Step 6: Create a variable for the path to the directory to save the LD matrix results:
ld_matrix_dir <- "/data/ld_matrix_fs_1"

# Step 7: Create the directory if it doesn't exist:
if (!dir.exists(ld_matrix_dir)) {
  dir.create(ld_matrix_dir)
}

# Step 8: Modify the original select_IV_fs() function to accept NAs from the eQTL and calculate the LD matrix inside:
# select_IV_fs() function --> Starts with no variables and adds one at a time:
select_IV_fs <- function(geneID,
                         eqtl_data,
                         nTiss,
                         bed_file,
                         bim_file,
                         fam_file,
                         ld_matrix_path,
                         ld_thresh=0.5,
                         pval_thresh=0.001,
                         nTiss_thresh=3){

  ## Subset eQTL dataset to gene of interest:
  if(!(geneID %in% eqtl_data$gene_id)) stop("Gene is missing in eQTL dataset")
  eqtl_data <- subset(eqtl_data, gene_id == geneID)

  # pval_mat <- as.matrix(eqtl_data[,paste0("pvalue_",1:nTiss)])
  pval_mat <- as.matrix(subset(eqtl_data,select=paste0("pvalue_",1:nTiss)))
  eqtl_data$min_p <- matrixStats::rowMins(pval_mat, na.rm = TRUE) # Mod1: I added na.rm = TRUE
  eqtl_data$nTissThresh_p <- apply(pval_mat, 1, function(x) sort(x)[nTiss_thresh])
  eqtl_data <- subset(eqtl_data, nTissThresh_p < pval_thresh)

  ## Ensure same sign for tissues with p < pval_thresh:
  betas <- as.matrix(subset(eqtl_data,select=paste0("beta_",1:nTiss)))
  pvals <- as.matrix(subset(eqtl_data,select=paste0("pvalue_",1:nTiss)))
  pvals_lt001 <- pvals<0.001
  betas_sig <- betas*pvals_lt001
  #sig_neg_eQTL <- as.numeric(apply(betas_sig,1,function(x) any(x < -1e-15)))
  #sig_pos_eQTL <- as.numeric(apply(betas_sig,1,function(x) any(x > 1e-15)))
  sig_neg_eQTL <- as.numeric(apply(betas_sig, 1, function(x) any((!is.na(x) & x < -1e-15)))) # Mod2: I added is.na()
  sig_pos_eQTL <- as.numeric(apply(betas_sig, 1, function(x) any((!is.na(x) & x > 1e-15)))) # Mod3: I added is.na()
  eqtl_data$pos_sig_eQTL <- sig_pos_eQTL
  eqtl_data$neg_sig_eQTL <- sig_neg_eQTL
  eqtl_data <- subset(eqtl_data, !(pos_sig_eQTL==1 & neg_sig_eQTL==1))

  if(nrow(eqtl_data)==0) stop(paste0("No cis-SNPs for gene with p<",pval_thresh," in at least ",nTiss_thresh," tissues."))

  ## Obtain a set of candidate SNPs:
  SNP_pool <- eqtl_data$variant_id
  if(length(SNP_pool)==1){
    return(SNP_pool)
  }

  # Calculate the LD matrix:
  snp_data <- read.plink(bed_file, bim_file, fam_file)
  snp_matrix <- snp_data$genotypes
  numeric_matrix <- as(snp_matrix, "numeric")
  # Restrict LD matrix to SNPs in the data set:
  df_subset <- numeric_matrix[, colnames(numeric_matrix) %in% SNP_pool]
  LD <- cor(df_subset, use="pairwise.complete")
  LD_r2 <- LD^2
  # Export a .txt file of the LD matrix:
  utils::write.table(LD,
                     file = ld_matrix_path,
                     sep = " ",
                     row.names = TRUE,
                     col.names = TRUE,
                     quote = FALSE)

  ## Select the best SNPs remaining in SNP_pool based on minimum p-value:
  selected_snps <- NULL
  while(length(SNP_pool) > 1){

    ## Identify top SNPs in pool:
    eqtl_data <- subset(eqtl_data, variant_id %in% SNP_pool)
    next_snp_idx <- which.min(eqtl_data$min_p)
    next_snp <- eqtl_data$variant_id[next_snp_idx]
    selected_snps <-c(selected_snps,next_snp)

    ## Identify SNPs not in high LD with top SNPs in the pool:
    LD_idx <- which(row.names(LD_r2)==next_snp)
    LD_keep_idx <- which(LD_r2[LD_idx,] < ld_thresh)
    LD_r2 <- LD_r2[LD_keep_idx,LD_keep_idx]
    SNP_pool <- names(LD_keep_idx)
  }
  selected_snps <- c(selected_snps, SNP_pool)
  return(selected_snps)
}

# Step 9: Define the number of cores to use for the parallelism process:
num_cores <- 48

# Step 10: Apply the function to each gene id:
result_list <- mclapply(all_genes_vector, function(geneID) {
  # Generate a unique file path for the LD matrix of this gene
  ld_matrix_path <- file.path(ld_matrix_dir, paste0("ld_matrix_", geneID, ".txt"))

  tryCatch({
    select_IV_fs(geneID = geneID,
                 eqtl_data = eqtl_covid_exposure,
                 nTiss = 49,
                 bed_file = gtex_covid_bed,
                 bim_file = gtex_covid_bim,
                 fam_file = gtex_covid_fam,
                 ld_matrix_path = ld_matrix_path,
                 ld_thresh = 0.5,
                 pval_thresh = 0.001,
                 nTiss_thresh = 1)
  }, error = function(e) print(e))
}, mc.cores = num_cores)

# Step 11: Name the elements of the list with corresponding gene ids:
names(result_list) <- all_genes_vector

# Step 12: Save the previous result as a .rds file:
saveRDS(result_list, file = "/data/long_covid_IVs_fs_1.rds")
