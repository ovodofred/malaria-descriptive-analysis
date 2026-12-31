library(readr)
library(dplyr)
library(ggplot2)

clean <- read_csv("data/processed/nigeria_pf_pr_clean.csv", show_col_types = FALSE)

p1 <- ggplot(clean, aes(x = pr)) +
  geom_histogram(bins = 20, fill = "#2b5c8f", color = "white") +
  labs(
    title = "Distribution of Malaria Parasite Prevalence (Nigeria)",
    x = "Plasmodium falciparum prevalence (proportion)",
    y = "Number of survey observations"
  ) +
  theme_minimal(base_size = 12)

ggsave("outputs/figures/prevalence_histogram.png", p1, width = 8, height = 5, dpi = 150)

p2 <- ggplot(clean, aes(x = factor(year_start), y = pr)) +
  geom_boxplot(fill = "#7fb3d5", outlier.alpha = 0.5) +
  labs(
    title = "Malaria Prevalence by Survey Start Year",
    x = "Survey start year",
    y = "Prevalence (proportion)"
  ) +
  theme_minimal(base_size = 11) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("outputs/figures/prevalence_by_year_boxplot.png", p2, width = 9, height = 5, dpi = 150)

p3 <- ggplot(clean, aes(x = longitude, y = latitude, color = pr)) +
  geom_point(size = 1.8, alpha = 0.75) +
  scale_color_viridis_c(name = "Prevalence", limits = c(0, 1)) +
  coord_fixed(ratio = 1.1) +
  labs(
    title = "Survey Locations and Malaria Prevalence in Nigeria",
    x = "Longitude",
    y = "Latitude"
  ) +
  theme_minimal(base_size = 12)

ggsave("outputs/figures/prevalence_map.png", p3, width = 8, height = 6, dpi = 150)
message("Figures saved to outputs/figures/")
