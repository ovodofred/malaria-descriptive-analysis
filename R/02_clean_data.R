library(readr)
library(dplyr)
library(janitor)

raw <- read_csv("data/raw/nigeria_pf_pr_raw.csv", show_col_types = FALSE)

clean <- raw %>%
  clean_names() %>%
  mutate(
    pr = as.numeric(pr),
    year_start = as.numeric(year_start),
    latitude = as.numeric(latitude),
    longitude = as.numeric(longitude)
  ) %>%
  mutate(pr = ifelse(pr > 1, pr / 100, pr)) %>%
  filter(!is.na(pr), pr >= 0, pr <= 1) %>%
  filter(!is.na(year_start)) %>%
  distinct()

write_csv(clean, "data/processed/nigeria_pf_pr_clean.csv")
message("Clean rows: ", nrow(clean))
