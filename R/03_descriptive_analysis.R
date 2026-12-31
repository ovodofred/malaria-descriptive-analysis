library(readr)
library(dplyr)

clean <- read_csv("data/processed/nigeria_pf_pr_clean.csv", show_col_types = FALSE)

table1 <- clean %>%
  summarise(
    total_records = n(),
    mean_prevalence = round(mean(pr, na.rm = TRUE), 4),
    median_prevalence = round(median(pr, na.rm = TRUE), 4),
    sd_prevalence = round(sd(pr, na.rm = TRUE), 4),
    min_prevalence = round(min(pr, na.rm = TRUE), 4),
    max_prevalence = round(max(pr, na.rm = TRUE), 4),
    q1_prevalence = round(quantile(pr, 0.25, na.rm = TRUE), 4),
    q3_prevalence = round(quantile(pr, 0.75, na.rm = TRUE), 4),
    earliest_year = min(year_start, na.rm = TRUE),
    latest_year = max(year_start, na.rm = TRUE)
  )

by_year <- clean %>%
  group_by(year_start) %>%
  summarise(
    n = n(),
    mean_prevalence = round(mean(pr, na.rm = TRUE), 4),
    median_prevalence = round(median(pr, na.rm = TRUE), 4),
    .groups = "drop"
  ) %>%
  arrange(year_start)

write_csv(table1, "outputs/tables/table1_summary.csv")
write_csv(by_year, "outputs/tables/prevalence_by_year.csv")
message("Tables saved to outputs/tables/")
