# EatSure Cloud Kitchen Brand and Prep Time Analysis

## Overview

This is a learning portfolio project by Arijit Majumder, MBA Data Analytics graduate and fresher Data Analyst.
Industry: Food delivery cloud kitchen. Primary tool: MySQL SQL. Dashboard font: Tahoma style compact sans.

Business question: Which kitchen brands hold prep time during dinner peak without losing rating?

## Data honesty note

The dataset is clearly labelled realistic synthetic data generated for learning.
It is not internal company data and it does not claim any real company performance.
Every insight below was computed from the included cleaned CSV with 3,480 records.

## Dashboard

![Dashboard](dashboard.png)

The dashboard uses a company inspired colour theme, KPI cards, a category bar chart,
a monthly trend, an outcome rate chart and a scatter view. It is not a plain white template.

## Key insights

| Metric | Value | Business meaning |
|---|---|---|
| Records analysed | 3,480 | Enough rows to compare categories and months with stable averages |
| Total order value inr | 50.93 lakh INR | Overall scale of the analysed activity |
| Average order value inr | 1,463 INR | Typical value before skew is considered |
| Median order value inr | 1,381 INR | Midpoint record, useful beside the mean |
| Average prep minutes | 30.0 | Operating level of the secondary driver |
| Delivered Within 45Min rate | 69.2% | Share of records reaching the tracked outcome |
| Top category | Desserts | Largest contributor at 20.4% of total value |
| Top segment | Late Night | Largest segment at 25.7% of total value |
| Peak month | May 2025 | Highest monthly total at 4.62 lakh INR |
| Correlation, value with secondary metric | 0.39 | Direction and strength of association, not causation |
| Average rating | 4.04 out of 5 | Experience quality signal in the synthetic records |

## Category summary

| Kitchen Brand | Records | Total value | Outcome rate |
|---|---|---|---|
| Desserts | 510 | 10.37 lakh INR | 76.9% |
| South Indian | 549 | 9.04 lakh INR | 67.4% |
| Healthy Bowls | 498 | 9.01 lakh INR | 69.7% |
| Biryani Brand | 858 | 8.64 lakh INR | 66.3% |
| North Indian | 555 | 7.77 lakh INR | 68.8% |
| Pizza Brand | 510 | 6.10 lakh INR | 68.4% |

## Segment summary

| Order Slot | Records | Total value | Outcome rate |
|---|---|---|---|
| Late Night | 886 | 13.11 lakh INR | 70.0% |
| Afternoon | 869 | 12.71 lakh INR | 70.3% |
| Lunch Peak | 874 | 12.61 lakh INR | 69.7% |
| Dinner Peak | 851 | 12.50 lakh INR | 66.9% |

## Process, step by step

1. Framed the business question before touching the data, so every chart answers a decision.
2. Generated clearly labelled synthetic records with a fixed random seed for reproducibility.
3. Checked missing values, duplicates, date range and numeric ranges after generation.
4. Standardised category and segment labels so grouping does not split the same label twice.
5. Created the cleaned CSV with one row per record and typed columns for order_value_inr, prep_minutes and delivered_within_45min.
6. Aggregated by kitchen_brand to compare volume, total value, average value and outcome rate together.
7. Aggregated by order_slot to see whether segment mix explains category differences.
8. Built a monthly trend to separate steady movement from one month spikes.
9. Compared mean with median to spot skew from large records.
10. Measured correlation between order_value_inr and prep_minutes and treated it as association, not proof of cause.
11. Ranked categories and segments so recommendations start where impact is largest.
12. Designed the dashboard with KPI cards first, then category, trend, outcome and scatter views.
13. Used Tahoma style compact sans on the dashboard so this project has its own visual identity.
14. Wrote findings only from numbers computed in the included data file.
15. Added limitations and a short interview explanation so the work can be defended honestly.

## Findings and recommendations

### Finding 1: Desserts leads on total value

It contributes 10.37 lakh INR, which is 20.4% of the total across 3,480 records.

Recommendation: Protect the drivers behind this category first, because small percentage gains here move the overall number most.

### Finding 2: Desserts has the strongest outcome rate

Its delivered within 45min rate is 76.9%, against 66.3% for Biryani Brand.

Recommendation: Study what differs in process, mix and timing before copying the playbook to weaker categories.

### Finding 3: Late Night is the largest segment

It accounts for 25.7% of total value.

Recommendation: Segment level targets should reflect this weight instead of treating every segment as equal.

### Finding 4: Peak month was May 2025

Monthly value reached 4.62 lakh INR in that month.

Recommendation: Check whether seasonality, campaigns or supply explain the peak before forecasting it forward.

### Finding 5: Average value sits above the median

Mean is 1,463 INR and median is 1,381 INR, so larger records pull the average up.

Recommendation: Report median beside mean in reviews so a few large records do not hide the typical experience.

### Finding 6: Secondary metric moves with value, correlation 0.39

Average prep minutes is 30.0 across the dataset.

Recommendation: Treat this as association only. Test changes on a small cohort before claiming cause and effect.

### Finding 7: Overall outcome rate is 69.2%

Average rating is 4.04 out of 5 in the synthetic records.

Recommendation: Set the next improvement target from the best category rate, then track weekly with the same definition.

## Files

| File | Purpose |
|---|---|
| README.md | Project file described in the run section |
| dashboard.png | Project file described in the run section |
| data/eatsure_cloud_kitchen_sql_cleaned.csv | Project file described in the run section |
| linkedin_draft.md | Project file described in the run section |
| sql_queries.sql | Project file described in the run section |
| analysis.db | Project file described in the run section |
| results/ | Project file described in the run section |

## How to run or recreate

1. Open the cleaned CSV in the data folder and confirm the column names.
2. Recreate the KPI cards from the key insights table definitions.
3. Build the category bar chart, monthly trend, outcome rate chart and scatter view in that order.
4. Apply the colour theme and the Tahoma style compact sans font family used on dashboard.png.
5. For SQL files, load the CSV into a table named records and run queries in order.
6. For Excel files, start on the Summary sheet, then inspect Data and Formulas Used.
7. For the Docker project, run docker compose up from the project folder, then open localhost port 8501.
8. Containers were not claimed as run during creation. The compose file is provided for local verification.

## Skills demonstrated

1. Business question framing for food delivery cloud kitchen analytics.
2. Data cleaning and typed CSV preparation.
3. Aggregation by category, segment and month.
4. KPI definition with mean, median, share and outcome rate.
5. Correlation reading with honest causation limits.
6. Dashboard storytelling with colour, hierarchy and a distinct font.
7. Tool specific work in MySQL SQL.
8. Recommendation writing tied to computed evidence.

## What I learned

1. Averages need medians beside them when large records skew the mean.
2. Category rank changes when volume, value and outcome rate are read together.
3. Monthly peaks need a seasonality check before they become forecasts.
4. A dashboard reads faster when KPI cards answer scale before charts explain mix.
5. Honest synthetic data labelling keeps a learning portfolio credible in interviews.

## Limitations

1. Synthetic data cannot prove real customer or company behaviour.
2. No cost, margin or competitor data is included, so profit conclusions are out of scope.
3. Correlation in this file does not establish cause and effect.
4. Category effects were built into generation, so real data may rank categories differently.
5. The next version should use a public dataset with a cited source and refresh the findings.

## Sixty second interview explanation

I built this food delivery cloud kitchen project to answer one question: Which kitchen brands hold prep time during dinner peak without losing rating?
I prepared 3,480 clearly labelled synthetic records, cleaned them into one typed table,
then compared category, segment and monthly views. The headline result is that
Desserts contributes 20.4% of total value, while
Desserts reaches a 76.9% outcome rate.
I used MySQL SQL for the analysis layer and designed the dashboard in Tahoma style compact sans
so the story is readable in under a minute. My recommendation is to protect the
leading category, learn from the best outcome rate, and test changes on a small
cohort before scaling, because correlation here is not proof of causation.

## Author

Arijit Majumder, fresher Data Analyst. Strongest tools: Power BI, Advanced Excel and SQL.
