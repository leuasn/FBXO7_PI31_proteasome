# Scripts associated with 'Structural basis for regulation of the proteasome 20S core particle by the Parkinsonism-associated proteins FBXO7 and PI31'

![Language](https://img.shields.io/badge/Language-R-blue)
[![bioRxiv](https://img.shields.io/badge/bioRxiv-2026.05.28.728263-red)](https://www.biorxiv.org/content/10.64898/2026.05.28.728263v2)
[![DOI](https://img.shields.io/badge/DOI-10.5281/zenodo.20276561-green)](https://zenodo.org/records/20276561)
![License](https://img.shields.io/badge/License-MIT-lightgrey)


This repository contains scripts related to the **FBXO7–PI31 proteasome interaction** project. This project investigates the interaction of the Parkinson's Disease associated proteins FBXO7 and PI31 with the 20S proteasome, defining the domains of both proteins within the context of a protein complex responsible for direct proteasome interaction using **quantitative proteomics**, **biochemical assays of proteasome activity**, and **single-particle electron cryomicroscopy**

Early-onset genetic forms of Parkinson's Disease are associated with mutations in both FBXO7 and PI31, yet the molecular mechanisms of disease are unclear. These proteins form a complex with each other as an E3 ubiquitin ligase and interact with the proteasome with the domains responsible for proteasome interaction defined by domain mapping followed by structural characterization.

 
📖 Current version of Preprint: [BioRxiv](https://www.biorxiv.org/content/10.64898/2026.05.28.728263v2)

## Folder Structure
This repository contains:
dot_heatmap_3groups_magmaedit.R: an R script for generating bubble plots of selected proteins in FBXO7-IPs
FBXO7IP_PI31_noPRR.csv: The input file containing qunatified proteins in FBXO7 immunoprecipitations, their log2-fold enrichment over control samples.

## Limitations
This script is hard-coded for generating a figure to display, and is based on a dataset for which the selected proteins of interest were already known.


## Requirements
- **R 4.6.0** (Version 2026.04.0+526) with: 'readr', 'dplyr', 'tidyr', 'ggplot2', 'viridis', 'tibble'

## Usage
- **Proteomics:**  
  Run Rmd scripts in RStudio. Input: processed TMTpro data.  
 
  
## Versions of preprints   
📖 Preprint version 2 (current): [BioRxiv](https://www.biorxiv.org/content/10.64898/2026.05.28.728263v2)   
📖 Preprint version 1: [BioRxiv](https://www.biorxiv.org/content/10.64898/2026.05.28.728263)

💾 Zenodo files under: [Zenodo](https://zenodo.org/uploads/20276561)


## Acknowledgments & Funding

We thank members of the Harper and Schulman labs for feedback and support.

This project is supported by:  
- [Aligning Science Across Parkinson’s (ASAP)](https://parkinsonsroadmap.org/)  
- National Institutes of Health (NIH) — (see [nih.gov](https://www.nih.gov/))   
- [Max Planck Society](https://www.mpg.de/en) and Leibniz Prize of the Deutsche Forschungsgemeinschaft
- [Edward R. and Anne G. Lefler Center for the Study of Neurodegenerative Disorders](https://www.lefler.hms.harvard.edu/)  


## Learn more
Are you interested to find out more about what we are doing?  
[Harper Lab](https://harper.hms.harvard.edu/everything-protein-and-organelle-quality-control)  
[Schulman Department](https://www.biochem.mpg.de/schulman)  
[Hanna Group](https://hanna.bwh.harvard.edu/)
