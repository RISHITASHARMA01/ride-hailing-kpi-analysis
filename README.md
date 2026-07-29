# Ride-Hailing Business KPI Dashboard & Root Cause Analysis

## Overview
Analyzed 150,000 ride-booking records from the **NCR Ride Bookings** dataset using SQL and Excel to track core business KPIs and identify the drivers behind ride cancellations. The goal was to move beyond surface-level metrics and understand *why* cancellations happen, not just how often.

## Key Metrics
| Metric | Value |
|---|---|
| Completion rate | 62% |
| Overall cancellation rate | ~25% |
| Average fare | ₹508 |
| Average ride distance | 26 km |

## Key Finding
Cancellation rate stays remarkably flat (~24–26%) across **all hours of the day and all days of the week** — there is no meaningful time-based pattern. This indicates cancellations are **not driven by demand/time-of-day dynamics**, but instead by **operational issues**, primarily:
- Wrong address provided by customer
- Driver not approaching the pickup location
- Other customer-related cancellation reasons

This reframes the problem from "when do cancellations spike?" to "what operational breakdowns cause them?" — pointing toward fixes in address verification and driver-dispatch/approach flows rather than surge-style time-based interventions.

## Tools Used
- **SQL (SQLite)** — booking status breakdowns, hourly/day-of-week cancellation trends, cancellation reason analysis, fare/distance/rating aggregations by vehicle type
- **Python (pandas)** — data cleaning and preprocessing prior to analysis
- **Excel** — KPI tracking dashboard built with `COUNTIF`/`COUNTIFS`/`AVERAGEIFS` formulas, pivot-style summaries, and supporting charts

## Repository Structure
```
├── sql/
│   └── kpi_queries.sql                     # SQL analysis queries
├── excel/
│   └── Ride_Hailing_KPI_Dashboard.xlsx     # Excel KPI tracker & dashboard
└── README.md
```

## Note
This was a self-initiated project to build hands-on business analytics skills — practicing end-to-end KPI tracking and root-cause analysis using SQL and Excel on a realistic, large-scale dataset.
