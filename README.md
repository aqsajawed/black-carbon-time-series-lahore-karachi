# Black Carbon Time Series Analysis: Lahore vs Karachi (2022–2023)

A comparative time series analysis of black carbon (BC) concentrations across 20 locations in Lahore and 16 in Karachi, Pakistan, covering 2022 and 2023. The aim was to find out which city has the greater black carbon burden and how levels change by hour, day, month, season and year.

## Data
- **Lahore:** 20 town-level locations (e.g. Saddar, Lytton Road, Shahdara, Iqbal Town)
- **Karachi:** 16 district-level locations (e.g. Korangi Town, SITE Town, Saddar, Gadap Town)
- **Period:** hourly black carbon series for 2022 and 2023
- **Units:** µg/m³
- **Source:** [add the data source here]

## Method
All analysis was done in MATLAB, with Minitab as a supporting tool. For each location and year:
1. Cleaned the time column and rebuilt a continuous hourly timestamp.
2. Calculated mean BC by **hour of day** (24-hour profile), **day of year**, **month**, **season** (Winter = Dec–Feb, Spring = Mar–May, Summer = Jun–Aug, Autumn = Sep–Nov) and **year**.
3. Plotted each time scale for 2022 and 2023, and overlaid the two years to compare them.
4. Exported all results to Excel, one sheet per time scale and year.

## Key results

Mean of the location averages, by city:

| | Lahore 2022 | Lahore 2023 | Karachi 2022 | Karachi 2023 |
|---|---|---|---|---|
| Annual mean | 2.94 | 3.06 | 0.96 | 1.50 |
| Winter (DJF) | 4.41 | 4.83 | 1.47 | 2.80 |
| Spring (MAM) | 1.94 | 1.86 | 0.64 | 0.65 |
| Summer (JJA) | 1.43 | 1.34 | 0.41 | 0.31 |
| Autumn (SON) | 4.00 | 4.26 | 1.31 | 2.27 |

- **Lahore has the higher black carbon level.** Its annual mean was about 3 times Karachi's in 2022 and about 2 times in 2023.
- **Karachi rose much faster.** Its annual mean increased by about 57% from 2022 to 2023, against about 4% in Lahore.
- **Karachi's rise came from autumn and winter.** Spring and summer levels stayed about the same or lower, while November and December 2023 were far higher than in 2022.
- **Strong seasonality in both cities.** Winter and autumn were the highest seasons, and spring and summer the lowest.
- **Highest and lowest locations.** In Lahore, Saddar was highest (3.91 in 2022, 4.08 in 2023) and Iqbal Town lowest (2.54, 2.65). In Karachi, Korangi Town was highest (1.36, 2.14) and Gadap Town lowest (0.70, 1.11).

## Repository contents
- `Comparative_BC_Analysis_LHR_KHI.pdf`: comparative report
- `BC_LHR.pdf`, `KARACHI.pdf`: MATLAB code with outputs and plots for each city
- `KARACHI.m`, `BC_LHR.m`: MATLAB scripts for each city (`BC_LHR.m` was reconstructed from the published code in `BC_LHR.pdf`, as the original file was not available)

## Author
Aqsa Jawed, Computational Mathematics graduate, University of Karachi
