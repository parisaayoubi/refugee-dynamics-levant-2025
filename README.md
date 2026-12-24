# Refugee Dynamics in the Levant (2025)

## Overview

This project visualizes refugee displacement patterns across the Levant using data from the end of 2025.

Two complementary maps were created:

1. Refugee-Producing Countries in the Levant
2. Refugee-Hosting Countries in the Levant

Together, these maps illustrate the unequal geography of forced displacement in the Levant. They also show how much that geography depends on who is counted. Most Palestinian refugees in the region are registered by the United Nations Relief and Works Agency for Palestine Refugees in the Near East (UNRWA), and therefore, they are counted separately from refugees under the mandate of the United Nations High Commissioner for Refugees (UNHCR). Each map therefore presents two versions: one using UNHCR data alone, and one that also includes refugees registered by UNRWA.

---

## Research Question

How do refugee-producing and refugee-hosting patterns differ across Levant countries in 2025, and how do these patterns change when Palestinian refugees registered by UNRWA are included?

---

## Data Source

[UNHCR Refugee Data Finder](https://www.unhcr.org/refugee-statistics) (end of 2025)

The database includes refugees under UNHCR’s mandate and, separately, Palestine refugees registered by UNRWA. The figures used in this project are saved in `data/levant_refugees_2025.csv`.

| | UNHCR: origin | UNRWA: origin | UNHCR: hosted | UNRWA: hosted |
|---|---:|---:|---:|---:|
| Syria | 4,865,764 | | 9,885 | 357,985 |
| Palestine | 48,323 | 5,964,782 | not reported | 2,484,580 |
| Lebanon | 9,568 | | 535,168 | 228,274 |
| Jordan | 5,471 | | 436,226 | 2,398,179 |

UNRWA’s total also includes 495,764 registered refugees whose current location is listed as unknown.

---

## Maps

### Refugee-Producing Countries

![Refugee-producing countries in the Levant, counted by UNHCR alone and with UNRWA](refugee_producing_countries_levant_2025.png)

This map visualizes refugee populations by country of origin.

Key findings:

- According to UNHCR data alone, Syria accounts for approximately 4.9 million refugees, or 99% of the total from these four countries, reflecting the scale and duration of displacement associated with the Syrian civil war.
- When refugees registered by UNRWA are included, Palestine becomes the largest source of refugees, with approximately 6 million people, or 55% of the total. This includes approximately 2.5 million refugees living in the West Bank and Gaza. Without them, the figure is approximately 3.5 million, compared with 4.9 million from Syria.

---

### Refugee-Hosting Countries

![Refugee-hosting countries in the Levant, counted by UNHCR alone and with UNRWA](refugee_hosting_countries_levant_2025.png)

This map visualizes refugee populations hosted by Levant countries.

Key findings:

- Lebanon hosts approximately 535,000 refugees according to UNHCR, and 763,000 when refugees registered by UNRWA are included.
- Jordan hosts approximately 436,000 refugees according to UNHCR. When UNRWA figures are included, that number rises to 2.8 million.
- Syria appears to host relatively few refugees, at fewer than 10,000, until approximately 358,000 Palestinian refugees are included.
- UNHCR does not report a refugee-hosting figure for Palestine, although approximately 2.5 million refugees are registered with UNRWA in the West Bank and Gaza.

---

## Why Palestinian Refugees Are Missing

UNHCR and UNRWA have separate mandates. UNRWA serves Palestine refugees in Jordan, Lebanon, Syria, the West Bank, and Gaza, while UNHCR generally becomes responsible for Palestinian refugees only when they are outside those areas. As a result, a map of the Levant that relies on UNHCR data alone leaves out most Palestinian refugees in the region where most of them live.

I made this mistake in the first version of this project. The original maps showed fewer than 50,000 refugees from Palestine, and I described Syria as the source of the overwhelming majority of refugees from the region. That was accurate only within UNHCR’s count.

This omission is critical; Palestinians have been displaced since 1948, and theirs is one of the longest-lasting refugee crises in the world. When they are absent from regional data, their displacement can appear smaller than it is, and so can the responsibility carried by the countries and communities that host them.

---

## Limitations

- UNHCR and UNRWA use different mandates and registration systems, and their figures are not perfectly comparable.
- UNRWA’s figures include the descendants of Palestinians displaced in 1948. Many of those living in Jordan hold Jordanian citizenship.
- Refugees living in the West Bank and Gaza appear in both maps, as refugees from Palestine and as refugees hosted there. UNRWA registers them because they or their families lost their homes in 1948, whereas UNHCR generally counts people as refugees only when they are outside their country of origin.
- UNRWA’s count is based on registration, and not everyone registered in a country still lives there.
- Both agencies count people who are registered or officially estimated. The number of displaced people living in each country may be higher.
- The maps show total counts and do not account for differences in population size. Lebanon’s share of responsibility, for example, is much greater relative to its population than these figures suggest.
- Displacement in the region is changing quickly, and these figures represent a single point in time.
- Israel appears in the base map but was not included in the analysis.

---

## Methods

Maps were created in R using:

- sf (spatial data processing)
- ggplot2 (visualization)
- dplyr (data manipulation)
- rnaturalearth (country boundary data)

Country boundaries were obtained through the Natural Earth dataset. Both maps use the same logarithmic color scale, so shades can be compared between them.

To reproduce the maps, download this repository, set the main project folder as the working directory in R, and run both scripts.

---

## Project Files

- `refugees_producing_countries_levant.R`
- `refugee_hosting_countries_levant.R`
- `refugee_producing_countries_levant_2025.png`
- `refugee_hosting_countries_levant_2025.png`
- `data/levant_refugees_2025.csv`

---

## Author

Parisa Ayoubi, MPH

Interests: infectious diseases, the impacts of conflict, health inequities, Middle Eastern and North African populations, and spatial epidemiology.
