## Housekeeping
# https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSM8253520

install.packages("Seurat", dependancies = TRUE)
install.packages(c("zoo", "plyr", "gridExtra", "sp", "spam", "patchwork"))

library(dplyr)
library(patchwork)
library(Seurat)

setwd("D:/Seurat/tanycytes")

## Load data
fed_dir <- "D:/Seurat/tanycytes/GSM8253519_fed"
fast12_dir <- "D:/Seurat/tanycytes/GSM8253520_fast12"
fast24_dir <- "D:/Seurat/tanycytes/GSM8253521_fast24"
list.files(fed_dir)

fed.data <- Read10X(data.dir = fed_dir)
fed <- CreateSeuratObject(
                          counts = fed.data, assay = "RNA",
                          min.cells = 5, min.features = 200)
fast12.data <- Read10X(data.dir = fast12_dir)
fast12 <- CreateSeuratObject(
                             counts = fast12.data, assay = "RNA",
                             min.cells = 5, min.features = 200)
fast24.data <- Read10X(data.dir = fast24_dir)
fast24 <- CreateSeuratObject(
                             counts = fast24.data, assay = "RNA",
                             min.cells = 5, min.features = 200)

# data_dir <- "D:/Seurat/tanycytes/zip_files"
# list.files(data_dir) # Should show barcodes.tsv.gz, features.tsv.gz, and matrix.mtx.gz
# data <- Read10X(data.dir = data_dir)
# seurat_object = CreateSeuratObject(counts = data$`Gene Expression`)
# seurat_object[['Protein']] = CreateAssayObject(counts = data$`Antibody Capture`)


fed.data[["percent.mt"]] <- PercentageFeatureSet(fed.data, pattern = "^MT-")
