# ==================================================
# Refugee-Producing Countries in the Levant (2025)
#
# Author: Parisa Ayoubi, MPH
#
# Purpose:
# To visualize refugee populations by country of origin
# across selected Levant countries, with and without
# Palestine refugees registered by UNRWA.
#
# Data source:
# UNHCR Refugee Data Finder (end of 2025), including
# UNRWA figures published by UNHCR
#
# Notes:
# UNHCR counts Palestinian refugees only when they fall
# under its own mandate. Palestine refugees registered by
# UNRWA are counted separately.
#
# Run this script from the main project folder.
# The data file should be saved in data/.
# ==================================================

library(sf)
library(ggplot2)
library(dplyr)
library(rnaturalearth)
library(tibble)

# ---------------------------
# step 1: load world boundaries
# ---------------------------

world <- ne_countries(
  scale = "medium",
  returnclass = "sf"
)

# ---------------------------
# step 2: load refugee data
# ---------------------------

refugee_data <- read.csv(
  "data/levant_refugees_2025.csv"
)

# ---------------------------
# step 3: create both counts
# ---------------------------

# the first count uses UNHCR alone
# the second adds refugees registered by UNRWA

unhcr_only <- refugee_data %>%
  transmute(
    name = country,
    count_type = "UNHCR only",
    refugees = unhcr_origin
  )

unhcr_unrwa <- refugee_data %>%
  transmute(
    name = country,
    count_type = "UNHCR and UNRWA",
    refugees = coalesce(unhcr_origin, 0) + coalesce(unrwa_origin, 0)
  )

refugee_counts <- bind_rows(
  unhcr_only,
  unhcr_unrwa
) %>%
  mutate(
    count_type = factor(
      count_type,
      levels = c("UNHCR only", "UNHCR and UNRWA")
    )
  )

print(refugee_counts)

# ---------------------------
# step 4: join data to boundaries
# ---------------------------

levant_map <- world %>%
  select(name) %>%
  inner_join(
    refugee_counts,
    by = "name"
  )

# ---------------------------
# step 5: create labels
# ---------------------------

format_refugees <- function(x) {
  case_when(
    is.na(x) ~ "not reported",
    x >= 1000000 ~ sprintf("%.1fM", x / 1000000),
    x >= 10000 ~ sprintf("%.0fK", x / 1000),
    TRUE ~ sprintf("%.1fK", x / 1000)
  )
}

label_positions <- tibble(
  name = c("Jordan", "Lebanon", "Palestine", "Syria"),
  lon = c(36.6, 34.4, 33.8, 38.7),
  lat = c(31.2, 34.2, 32.4, 35.0)
)

map_labels <- refugee_counts %>%
  left_join(
    label_positions,
    by = "name"
  ) %>%
  mutate(
    label = paste0(name, "\n", format_refugees(refugees))
  )

# ---------------------------
# step 6: create map
# ---------------------------

# both maps in this project use the same color scale,
# so shades can be compared between them

refugee_map <- ggplot() +
  
  # regional context (light gray neighboring countries)
  geom_sf(
    data = world %>%
      filter(
        name %in% c(
          "Turkey",
          "Iraq",
          "Saudi Arabia",
          "Egypt",
          "Israel",
          "Cyprus"
        )
      ),
    fill = "grey95",
    color = "grey80",
    linewidth = 0.3
  ) +
  
  # main Levant countries
  geom_sf(
    data = levant_map,
    aes(fill = refugees),
    color = "grey35",
    linewidth = 0.4
  ) +
  
  # labels
  geom_text(
    data = map_labels,
    aes(
      x = lon,
      y = lat,
      label = label
    ),
    size = 3.4,
    fontface = "bold",
    lineheight = 0.9
  ) +
  
  facet_wrap(~count_type) +
  
  scale_fill_gradient(
    name = "Refugees (log scale)",
    low = "#e8f1fa",
    high = "#5c80bc",
    transform = "log10",
    limits = c(5000, 6500000),
    breaks = c(10000, 100000, 1000000),
    labels = c("10K", "100K", "1M"),
    na.value = "grey80"
  ) +
  
  coord_sf(
    xlim = c(32.5, 43),
    ylim = c(29, 38),
    expand = FALSE
  ) +
  
  labs(
    title = "Refugee-Producing Countries in the Levant, 2025",
    subtitle = "Refugees by country of origin, as counted by UNHCR alone and with UNRWA",
    x = NULL,
    y = NULL,
    caption = "Source: UNHCR Refugee Data Finder and UNRWA, end of 2025"
  ) +
  
  theme_minimal() +
  
  theme(
    plot.title = element_text(
      size = 18,
      face = "bold",
      hjust = 0.5
    ),
    
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      margin = margin(b = 12)
    ),
    
    plot.caption = element_text(
      size = 9,
      color = "gray40"
    ),
    
    strip.text = element_text(
      size = 13,
      face = "bold"
    ),
    
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    
    panel.grid = element_blank(),
    
    legend.position = "bottom",
    legend.key.width = unit(2, "cm"),
    
    plot.background = element_rect(
      fill = "white",
      color = NA
    )
  )

# display map

refugee_map

# ---------------------------
# step 7: save map
# ---------------------------

ggsave(
  "refugee_producing_countries_levant_2025.png",
  refugee_map,
  width = 11,
  height = 7,
  dpi = 300
)
