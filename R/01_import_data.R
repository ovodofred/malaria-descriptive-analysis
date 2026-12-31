library(malariaAtlas)
library(readr)

message("Downloading Pf parasite rate data for Nigeria from Malaria Atlas Project...")
nga_raw <- getPR(country = "Nigeria", species = "Pf")

write_csv(nga_raw, "data/raw/nigeria_pf_pr_raw.csv")
message("Saved raw data: ", nrow(nga_raw), " rows.")
