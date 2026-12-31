pkgs <- c("malariaAtlas", "dplyr", "readr", "janitor", "ggplot2")
new_pkgs <- pkgs[!(pkgs %in% installed.packages()[, "Package"])]
if (length(new_pkgs) > 0) install.packages(new_pkgs)

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)

source("R/01_import_data.R")
source("R/02_clean_data.R")
source("R/03_descriptive_analysis.R")
source("R/04_figures.R")
