# README

## Seurat
Seurat is an R toolkit developed for single-cell genomics, with a focus on scRNA-seq data.   It provides methods for QC, analysis, and exploration of single-cell data, including clustering, differential expression, and trajectory inference.  Seurat is widely used in the field for integrating multimodal datasets and visualizing complex biological systems.  

---

## PBMC Tutorial Data
This repository includes example data from the Seurat guided tutorial using PBMCs (Peripheral Blood Mononuclear Cells).  
- The raw files for barcodes and genes are included in this repo.   The expression count matrix can be found at ([SatijLab](https://satijalab.org/seurat/articles/pbmc3k_tutorial)) along with the rest of the raw data.
- Layout of each file:
  - `barcodes.tsv.gz`: cell barcode identifiers  
  - `features.tsv.gz`: gene identifiers (with gene names and Ensembl IDs)  
  - `matrix.mtx.gz`: sparse gene expression count matrix  

---

## Tanycytes
This repository contains analysis inspired by:  
Brunner M, Lopez-Rodriguez D, Estrada-Meza J, Dali R et al. 
**Fasting induces metabolic switches and spatial redistributions of lipid processing and neuronal interactions in tanycytes"**
Nat Commun 2024 Aug 4;15(1):6604. PMID: 39098920 ([Nature Communications](https://www.nature.com/articles/s41467-024-50913-w)).  

- This paper used single-cell RNA-seq to identify distinct tanycyte populations and their roles in metabolic regulation.  
- My goal is to replicate and extend parts of this analysis using Seurat.  

---

# Data
I use three GEO datasets associated with the paper:  
- **FED** (GSM8253519)  
- **FAST12** (GSM8253520)  
- **FAST24** (GSM8253521)  

Raw data files are **not included** in this repository.  
They can be downloaded directly from GEO or NCBI:  
([NCBI](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE266664))

See `data/README.md` for instructions on file placement and folder structure.  

---

## Repo Structure
- `README.md` → project documentation 
- `pbmc/` → PBMC Seurat tutorial files  
- `tanycytes/` → R scripts for QC, clustering, and downstream analysis  
- `data/` → empty (instructions only)  
- `results/` → figures, tables, and summary outputs  
