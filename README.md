# E-Commerce Sales Analysis

An end-to-end analysis of a global e-commerce dataset (2011–2014) using **Excel, MySQL and Power BI**. Completed as a data analytics internship project at **Primeor Solutions**.

## Objective

Find what drives sales and profit, where the business is losing money, and what can be done about it.

## Key Numbers

| Metric | Value |
|---|---|
| Total sales | 12.64M |
| Total profit | 1.47M |
| Profit margin | 11.6% |
| Unique orders | 25,029 (51,270 order lines) |
| Customers / countries | 796 / 147 |
| Average discount | 14.3% |

## Workflow

1. **Data cleaning (Excel):** removed 54 duplicates, filled missing values (imputed sales and profit are flagged), standardised date formats, converted text sales to numbers and trimmed extra spaces. Rows went from 51,325 to 51,270.
2. **Excel analysis:** pivot tables and an interactive dashboard with year and market slicers.
3. **SQL analysis (MySQL):** 10 queries on products, customers, regions, categories, discounts, losses and monthly trends.
4. **Power BI:** a three-page dashboard with synced year, market and category slicers.

## Dashboards

### Power BI: Executive Overview
![Executive Overview](Executive_Overview.png)

### Power BI: Sales Analysis
![Sales Analysis](Sales_Analysis.png)

### Power BI: Product & Customer Insights
![Product and Customer Insights](Product___customer_insights.png)

### Excel Dashboard
![Excel Dashboard](Excel_Dashboard.png)

## Key Insights

- Yearly sales grew from 2.26M (2011) to 4.29M (2014), about 90%.
- November and December are the strongest months; February is the weakest.
- Technology is the most profitable category (663K, 14.0% margin).
- Furniture has the lowest margin (7.0%) and the highest average discount (16.8%).
- Tables lose about 64K despite 756K in sales.
- 24.5% of order lines (12,537) make a loss.
- APAC is the largest market (3.59M); Canada is the smallest (67K).

## Recommendations

- Reduce Furniture discounts and reprice Tables.
- Set discount limits on low-margin and loss-making products.
- Plan stock and campaigns around peak months, and run offers in February and July.
- Promote high-profit products such as copiers and phones.
- Investigate low sales in Canada and the Caribbean.

## Repository Files

| File | Description |
|---|---|
| `Raw_Dataset.csv` | Original data |
| `cleaned_Dataset.csv` | Cleaned data |
| `Excel_Analysis.xlsx` | Cleaned data, analysis, pivots and dashboard |
| `SQL_Queries.sql` | Table definition and 10 analysis queries |
| `Power_BI_Dashboard.pbix` | Power BI report |
| `Final_Business_Insights_Report.pdf` | Summary of findings |
| `*.png` | Dashboard screenshots |

## How to Run

1. Clone or download this repository.
2. **Excel:** open `Excel_Analysis.xlsx`.
3. **SQL:** run the `CREATE DATABASE`, `USE` and `CREATE TABLE` statements in `SQL_Queries.sql`, import `cleaned_Dataset.csv` into the table, then run the queries.
4. **Power BI:** open `Power_BI_Dashboard.pbix` in Power BI Desktop.

## Author

**Sushant Lahu Chavan**, BSc Computer Science
