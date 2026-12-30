---
layout: page
title: Day-Ahead Wind Power Forecast
description: Combining three weather forecasts to predict tomorrow's hourly wind power output
img: assets/img/projects/wind-card.png
og_image: /assets/img/projects/wind-two-weeks-en.png
importance: 12
category: Personal
---

| Period | Dec 2026                                 |
| ------ | ---------------------------------------- |
| Tech   | Python, scikit-learn, pandas, matplotlib |

I predicted the next day's output, hour by hour from 00:00 to 24:00, for the Hangyeong wind farm (21 MW) on Jeju Island. The goal was to find out whether combining several weather forecasts works better than using one.

### Result

The test period was one year from April 2025 (8,742 hours). Error is the mean absolute error as a percentage of installed capacity.

| Method                                      |     Error |
| ------------------------------------------- | --------: |
| Average by month and hour of day            |    10.54% |
| IFS forecast                                |     6.59% |
| ICON forecast                               |     6.03% |
| GFS forecast                                |     5.92% |
| All three forecasts in one model            |     5.67% |
| **Simple average of the three predictions** | **5.56%** |

{% include figure.liquid path="assets/img/projects/wind-two-weeks-en.png" class="img-fluid rounded z-depth-1" alt="Predicted range and actual output over two weeks in January 2026" caption="Two weeks of the test period. The blue band is the 10-90% prediction range and the black line is the actual output." zoomable=true %}

### Caveats

- A few turbines were barely running during the test period, so the low error is due in large part to the lower output itself.
- The 10-90% prediction range contained 96.5% of the actual values. The target is 80%, so the range is too wide.
- The table shows results from retraining every month on the latest generation data. However, that data is published only once a year. If I train once and use the model for a year, the error of the simple average is 5.84%, which is still lower than using a single forecast.
- I tested with fake forecasts and fake generation data, and confirmed that no forecast or generation data released after the prediction time is used.

{% include figure.liquid path="assets/img/projects/wind-monthly-error-en.png" class="img-fluid rounded z-depth-1" alt="Mean absolute error and actual peak output by month" caption="Error by month (top) and actual peak output in that month (bottom). 'Combined' is the method that puts all three forecasts in one model." zoomable=true %}

<small>Generation data: Korea Southern Power (Korea Public Data Portal). Weather forecasts: [Open-Meteo.com](https://open-meteo.com/) (CC BY 4.0), originally from NOAA GFS, DWD ICON and ECMWF IFS, interpolated and processed. Wind farm coordinates: © OpenStreetMap contributors (ODbL).</small>
