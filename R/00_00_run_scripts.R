## ---- docker-path
script_path <- rstudioapi::getActiveDocumentContext()$path
script_dir <- dirname(script_path)
parent_dir <- dirname(script_dir)
setwd(parent_dir)

## ---- run-scripts
renv::restore()
source("R/00_load_packages.R")
source("R/01_load_data.R")
source("R/02_process_data.R")
source("R/03_analyse_data.R")
source("R/04_visualise_data.R")
