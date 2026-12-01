# Project 5: Customer Segmentation & Revenue Intelligence

## Project Overview
This project uses SQL and the Chinook music store database to analyze customer value, purchase frequency, recency, geographic performance, music preferences, and revenue contribution.

## Business Problem
The store wants to understand its customer base beyond total sales. It needs to identify high-value and frequent purchasers, customers who may be inactive, differences between countries, and the music preferences associated with customer purchases.

## Dataset
- **Database:** Chinook
- **Main tables used:** `Customer`, `Invoice`, `InvoiceLine`, `Track`, `Genre`, `Album`, and `Artist`
- **Database setup:** See [Database_Setup.md](Database_Setup.md).

## Business Questions
The SQL analysis addresses these questions:

1. Who are the highest-spending customers?
2. Who are the most frequent purchasers?
3. Which customers have not purchased recently?
4. Which countries have the highest-value customers?
5. What is the average lifetime spending per customer?
6. Which music genres are most popular among customers?
7. Which artists generate the highest revenue?
8. Which tracks are purchased most frequently?
9. How can customers be segmented into High, Medium, and Low Value groups?
10. How can customers be ranked by total spending within each country?
11. Which customers spend more than the average customer spending?
12. Who are the top three highest-spending customers in each country?
13. Which customers have purchased tracks from multiple music genres?
14. What percentage of total store revenue does each customer contribute?
15. How does store revenue accumulate over time?
16. Which month had the highest revenue?

## SQL Concepts Used
- Joins across customer, invoice, invoice-line, track, album, artist, and genre tables
- Aggregations using `SUM`, `AVG`, and `COUNT`
- `GROUP BY` and `HAVING`
- Subqueries and derived tables
- `CASE` expressions for customer-value segmentation
- Window functions: `RANK()` and `DENSE_RANK()`
- Common Table Expressions (CTEs)
- Date functions and cumulative revenue calculations
- Revenue contribution and percentage calculations

## Customer Segmentation Logic
The SQL script assigns customer segments based on total invoice spending:
- **High Value:** total spending greater than or equal to 40
- **Medium Value:** total spending greater than or equal to 20 and below 40
- **Low Value:** total spending below 20

These thresholds are the rules implemented in the SQL query; they are not claims about an externally defined industry standard.

## How to Run
1. Set up the Chinook database using [Database_Setup.md](Database_Setup.md).
2. Open `Project_5_Customer_Segmentation.sql` in MySQL Workbench.
3. Confirm that the `Chinook` schema is available.
4. Execute the queries and review the results.

## Key Findings
The SQL file is designed to reveal customer spending and purchase frequency, purchase recency, country-level customer value, customer segments, within-country customer rankings, genre diversity, revenue contribution, and monthly/cumulative revenue.

**Note:** Numeric findings and the names of top customers, countries, genres, or months should be filled in after executing the queries. Query outputs were not included with the submitted SQL file, so this README does not invent result values.

## Business Insights and Recommendations
After reviewing the query outputs, the store can:
- Design retention campaigns for customers whose last purchase is older than the six-month recency threshold used in the query.
- Provide tailored loyalty offers to high-value customers.
- Investigate country-level differences in average customer spending and total revenue.
- Use genre diversity and popular-genre results to support personalized recommendations.
- Review each customer's revenue contribution to understand revenue concentration.
- Use monthly and cumulative revenue trends to support campaign timing and sales planning.

## Project Files
- `Project_5_Customer_Segmentation.sql` — SQL queries for the analysis.
- `README.md` — project documentation.
- `Database_Setup.md` — database import and execution instructions.

## Conclusion
This project applies SQL aggregation, subqueries, CTEs, and window functions to build a practical view of customer value and revenue behavior in the Chinook music store database.
