# Tourism Sales Performance

## Executive summary

This portfolio case study examines how a tourism company can target its outreach and improve its tour-package sales process. The analysis covers **4,888 customer records, 920 purchases, and an overall conversion rate of 18.82%**. Young Adult Travelers had the highest segment conversion rate, while Standard Family Travelers generated the most purchases.

![Tourism Sales Performance portfolio poster](tourism-sales-portfolio-dashboard-no-banner.png)

## Business question

Which customer segments should the tourism company prioritize, and how can the VP of Sales improve outreach, product pitches, and follow-up?

## Stakeholder requirements

- Profile customers by demographics, occupation, and travel behavior.
- Compare purchase volume and conversion across customer segments, contact methods, and city tiers.
- Examine how conversion varies by pitch duration, product, and number of follow-ups.
- Build an interactive dashboard and recommend sales tests for the VP of Sales.

## Dashboard

[View the interactive Tableau dashboard](https://public.tableau.com/views/TourismSalesPerformance/ExecutiveSalesDashboard)

Use the filters to explore results by customer segment, product, city tier, and job type.

## Dataset and source

- **Customer records:** 4,888
- **Purchases:** 920
- **Overall conversion rate:** 18.82%
- **Conversion rate definition:** Purchases divided by customer records in the group being analyzed.

The project uses `Tourism--1-.xlsx`, the source workbook supplied with the **Data in Motion Travel Analytics** case study brief. It contains customer demographics, travel preferences, sales interactions, and purchase outcomes. The original source workbook is not included as a separate file in this repository.

## Tools used

- **SQL Server** for data cleaning, validation, and exploratory analysis
- **Tableau** for calculated fields, interactive filters, and dashboard design
- **Excel** for supporting analysis
- **PowerPoint** for presenting findings and recommendations

## Analytical approach

1. Checked customer records for duplicates, missing values, inconsistent categories, and unusual numeric values in SQL Server.
2. Profiled customers by age and travel behavior and examined the relationship between monthly income and trip count.
3. Grouped customers into traveler segments and compared conversion rates alongside purchase counts.
4. Compared outcomes across contact methods, city tiers, pitch durations, and combinations of product and follow-up count.
5. Built a Tableau dashboard and translated the findings into recommendations for the VP of Sales.

## SQL analysis

- [01 — Data cleaning and validation](analysis/01_data_cleaning.sql)
- [02 — Exploratory data analysis](analysis/02_exploratory_analysis.sql)

## Supporting materials

- [Excel analysis workbook](analysis/Tourism...working.xlsx)
- [PowerPoint slides](analysis/Tourism_Full_Consulting_Deck.pptx)

## Key insights

- **Family travelers represented 76% of customers.** Customers aged 26–45 accounted for about 68% of all records.
- **Young Adult Travelers had the highest segment conversion rate at 25.18%**, generating 106 purchases. Premium Family Travelers converted at 23.45% and generated 337 purchases. Standard Family Travelers generated the most purchases (368), with a conversion rate of 16.15%.
- **Company-invited customers converted at 21.85%**, compared with 17.62% for customers who made their own enquiries.
- **Tier 1 generated the most purchases (520)**, while Tier 3 had the highest observed conversion rate (23.60%).
- **Pitches lasting 20–30 minutes had the highest observed conversion rate (24.27%)** among the duration groups.
- **Monthly income and trip count had a weak positive correlation** (Pearson’s *r* = 0.1391).
- **Among customers who preferred 4–5-star properties, conversion varied across products and follow-up counts.** Group sizes should be checked before interpreting extreme percentages.

## Recommendations for the VP of Sales

1. Pilot targeted outreach to Premium Family Travelers and Young Adult Travelers. Track conversion and purchase volume together.
2. Test company-initiated outreach against the current approach using comparable customer groups.
3. Maintain coverage in Tier 1 and pilot targeted campaigns in Tier 3 to see whether its higher observed conversion holds at greater volume.
4. Test 20–30 minute pitches against the current approach before setting a standard pitch length.
5. Add customer counts to the product and follow-up heatmap before changing follow-up targets.

## Repository structure

```text
tourism-sales-performance/
├── analysis/
│   ├── 01_data_cleaning.sql
│   ├── 02_exploratory_analysis.sql
│   ├── Tourism...working.xlsx
│   └── Tourism_Full_Consulting_Deck.pptx
├── tourism-sales-portfolio-dashboard-no-banner.png
└── README.md
```

## Limitations

- The comparisons are observational. Controlled tests would help determine whether changing outreach or pitch length improves conversion.
- Product and follow-up percentages can be unstable when few customers fall into a group.
- The dataset covers customers who were pitched tourism products. Findings may differ for the wider tourism market.

## Author

**Joy Ezike** — [Portfolio](https://joy-ezike.my.canva.site/) | [LinkedIn](https://www.linkedin.com/in/joy-ezike/)
