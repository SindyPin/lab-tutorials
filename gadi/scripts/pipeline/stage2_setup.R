# setup function:

library(parallel) # R package installed by default

# Step 1: Open the eQTL file:
exposure_all <- read.table("/data/exposure_all.txt",
                                  header = TRUE,
                                  sep = "",
                                  stringsAsFactors = FALSE)

# Step 2: Open the GWAS input data set:
outcome_all <- read.table("/data/outcome_1.txt",
                                 header = TRUE,
                                 sep = "",
                                 stringsAsFactors = FALSE)

# Step 3: Open the list of genes-SNPs:
result_selectedIVs <- readRDS("/data/stage1_selected.rds")

# Step 4: Create a variable for the path to the LD matrix directory:
ld_matrix_dir <- "/data/ld_matrix"

# Step 5: Setup the model method using the following setup function:
build_model_input <- function(geneID,
                             snpID,
                             eqtl_data,
                             gwas_data,
                             ld_matrix_path,
                             nTiss){
  tryCatch({
    ## Check if the gene is present and subset
    if(!(geneID %in% eqtl_data$gene_id)) stop("Gene is missing in eQTL dataset")
    eqtl_data <- subset(eqtl_data, gene_id == geneID)

    ## Confirm all SNPs are present in the dataset
    if(!all(snpID %in% eqtl_data$variant_id)) stop("Some SNPs missing in eQTL dataset")
    if(!all(snpID %in% gwas_data$variant_id)) stop("Some SNPs missing in GWAS dataset")

    # Read the LD matrix from a file
    LD <- as.matrix(utils::read.table(ld_matrix_path,
                                      header = TRUE,
                                      check.names = FALSE))

    if(!all(snpID %in% colnames(LD))) stop("Some SNPs missing in LD matrix")

    ## Align data
    eqtl_data <- eqtl_data[match(snpID,eqtl_data$variant_id),]
    gwas_data <- gwas_data[match(snpID,gwas_data$variant_id),]
    LD <- LD[match(snpID,rownames(LD)),match(snpID,colnames(LD))]

    eqtl_betas <- as.matrix(eqtl_data[,paste0("beta_",1:nTiss)])
    eqtl_se <- as.matrix(eqtl_data[,paste0("SE_",1:nTiss)])
    eqtl_pvals <- as.matrix(eqtl_data[,paste0("pvalue_",1:nTiss)])
    gwas_betas <- gwas_data$beta
    gwas_se <- gwas_data$SE

    row.names(eqtl_betas) <- row.names(eqtl_se) <- row.names(eqtl_pvals) <- eqtl_data$variant_id

    return(list(snpID=snpID,gwas_betas=gwas_betas,gwas_se=gwas_se,
                eqtl_betas=eqtl_betas,eqtl_se=eqtl_se,eqtl_pvals=eqtl_pvals,LD=LD))
  }, error = function(e) print(e))
}

# Step 6: Apply the previous setup function:

# Step 6.1: Initialize an empty list to store the results:
setup_results <- list()

# Step 6.2: Define the number of cores to use for the parallelism process:
num_cores <- 36

# Step 6.3: Loop over each gene in result_selectedIVs:
setup_results <- mclapply(names(result_selectedIVs), function(geneID) {

  # Step 6.3.1: Get the SNPs associated with each gene:
  snpID <- result_selectedIVs[[geneID]]

  # Step 6.3.2: Generate a unique file path for the LD matrix of this gene:
  ld_matrix_path <- file.path(ld_matrix_dir, paste0("ld_matrix_", geneID, ".txt"))

  # Step 6.3.3: Call the build_model_input() function with the parameters for each gene:
  return(tryCatch({
    build_model_input(geneID = geneID,
                     snpID = snpID,
                     eqtl_data = exposure_all,
                     gwas_data = outcome_all,
                     ld_matrix_path = ld_matrix_path,
                     nTiss = 49)
  }, error = function(e) print(e)))
}, mc.cores = num_cores)

# Step 7: Assign names to the list:
names(setup_results) <- names(result_selectedIVs)

# Step 8: Save the previous result as a .rds file:
saveRDS(setup_results, file = "/data/stage2_input.rds")
