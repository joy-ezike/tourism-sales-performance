# Tourism Sales Performance

## Project overview

This portfolio case study examines how a tourism company can better understand its customers, target its outreach, and improve its tour-package sales pitches.

**4,888 customers · 920 purchases · 18.82% overall conversion**

![Tourism Sales Performance portfolio poster](tourism-sales-portfolio-dashboard-no-banner.png)

[View the interactive dashboard on Tableau Public](https://public.tableau.com/views/TourismSalesPerformance/ExecutiveSalesDashboard)

## Approach

- Used SQL Server to check for duplicate customers, missing values, and inconsistent categories.
- Compared purchase counts and conversion rates across customer segments, contact methods, city tiers, and pitch durations.
- Built a Tableau dashboard with filters for segment, product, city tier, and job type.
- Used Excel and PowerPoint as supporting tools.

## Data source

The project uses `Tourism--1-.xlsx`, the workbook supplied with the **Data in Motion Travel Analytics** case study brief. It contains customer demographics, travel preferences, sales interactions, and purchase outcomes for customers who were pitched tourism products.

The source workbook is not included in this repository.

## SQL analysis

- [01 — Data cleaning and validation](analysis/01_data_cleaning.sql)
- [02 — Exploratory data analysis](analysis/02_exploratory_analysis.sql)

## Supporting materials

- [Excel analysis workbook](analysis/Tourism...working.xlsx)
- [PowerPoint slides](analysis/Tourism_Full_Consulting_Deck.pptx)
  

## Key findings

- **Families accounted for 76% of customers.** Young Adult Travelers had the highest observed conversion rate (25.18%), while Standard Family Travelers generated more purchases (368 vs. 106).
- **Company-invited customers converted at 21.85%**, compared with 17.62% for self-enquiries.
- **Tier 1 generated the most purchases (520)**, while Tier 3 had the highest observed conversion rate (23.60%).
- **Pitches lasting 20–30 minutes had the highest observed conversion rate (24.27%)** among the duration groups.

## Recommendations for the VP of Sales

Pilot targeted outreach to young adults and premium families. Test 20–30 minute pitches against the current approach, and track purchase volume alongside conversion. Check the number of customers in each product and follow-up group before changing follow-up targets.

## Limitations

These comparisons show associations in the dataset. A controlled test would help determine whether changes to pitch length or outreach improve conversion.
