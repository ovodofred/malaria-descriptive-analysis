# Malaria Descriptive Analysis (Nigeria)

## Research question
What is the distribution of malaria parasite prevalence across Nigeria by survey year, and what data quality issues must be handled before analysis?

## Data
Plasmodium falciparum parasite rate survey points for Nigeria from the Malaria Atlas Project (MAP), accessed in R with the `malariaAtlas` package.

## Methods
- Data import from `malariaAtlas::getPR(country = "Nigeria", species = "Pf")`
- Cleaning: standardising prevalence to a 0 to 1 proportion, removing missing values and duplicates
- Descriptive statistics: mean, median, standard deviation, quartiles, range
- Grouped summaries by survey start year
- Figures: histogram, year boxplot, spatial point map

## Folder structure
- `R/01_import_data.R`: downloads raw Nigeria Pf PR data from MAP
- `R/02_clean_data.R`: cleans and exports processed dataset
- `R/03_descriptive_analysis.R`: computes summary tables
- `R/04_figures.R`: generates plots
- `R/00_run_all.R`: runs the full pipeline
- `data/raw/nigeria_pf_pr_raw.csv`: raw MAP extract (2,672 rows)
- `data/processed/nigeria_pf_pr_clean.csv`: cleaned dataset (2,542 rows)
- `outputs/tables/`: summary CSV tables
- `outputs/figures/`: PNG figures

## How to run

    install.packages(c("malariaAtlas", "dplyr", "readr", "janitor", "ggplot2"))
    source("R/00_run_all.R")

## Results summary
A total of **2,542** survey observations for Nigeria were retained after cleaning from 2,672 raw records. Mean P. falciparum prevalence was **0.263** (26.3%, SD 0.257), with a median of **0.208** (IQR 0.000 to 0.438) and values ranging from 0.000 to 1.000. Survey years spanned **1985 to 2021** across 26 years. The largest survey counts came from 2018 (n = 1,352, mean prevalence 0.221), 2021 (n = 567, mean 0.337), 2015 (n = 322, mean 0.237), and 2010 (n = 239, mean 0.324).

Note: The spatial map plots only georeferenced points; MAP masks exact coordinates for DHS survey clusters to protect participant privacy, so many records have missing latitude and longitude.

## Selected outputs

### Distribution of malaria parasite prevalence
![Prevalence histogram](outputs/figures/prevalence_histogram.png)

### Prevalence by survey year
![Prevalence by year](outputs/figures/prevalence_by_year_boxplot.png)

### Survey locations map
![Prevalence map](outputs/figures/prevalence_map.png)

## Conclusion
Open malaria survey data from MAP can be cleaned and summarised reproducibly in R. Basic quality checks (missing prevalence, duplicates, out-of-range values) are essential before modelling. Descriptive findings provide baseline prevalence context for the logistic regression and survival analysis projects in this portfolio.

## Tools
R, malariaAtlas, dplyr, readr, janitor, ggplot2
