# SQL Retail Sales Analytics using PostgreSQL

## Project Overview
Analyzed transactional retail sales data using SQL in PostgreSQL to identify business insights related to revenue, customer behavior, product performance, and sales trends.

The project involved:
- Data cleaning
- KPI analysis
- Customer analytics
- Product analysis
- Country-wise revenue analysis
- Advanced SQL queries

---

## Dataset
**Dataset:** Online Retail Dataset

### Main Columns
- InvoiceNo
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

---

## Technologies Used
- PostgreSQL
- pgAdmin
- SQL
- CSV Dataset

---

## Data Cleaning
Performed:
- Removal of cancelled orders
- Removal of null customer IDs
- Removal of invalid quantity and price values
- Duplicate record checks

---

## Dataset Summary

| Metric | Count |
|---|---|
| Total Rows | 541,909 |
| Cleaned Rows | 397,884 |

---

## SQL Concepts Used
- GROUP BY
- Aggregate Functions
- CASE Statements
- CTEs
- Window Functions
- Revenue Calculations
- Date-Based Analysis

---

## Business Analysis
The project answers business questions such as:
- Which products generated highest revenue?
- Which customers spent the most?
- Which countries generated highest sales?
- What were the monthly sales trends?
- How significant were repeat customers?

---

## Sample Query

```sql
SELECT Country,
       ROUND(SUM(revenue),2) AS total_revenue
FROM retail_cleaned
GROUP BY Country
ORDER BY total_revenue DESC;
```

---

## Key Insights
- Repeat customers contributed significantly to revenue.
- Some products consistently generated high sales volume.
- Revenue varied across countries and time periods.
- Data cleaning was essential due to cancelled transactions and missing customer IDs.

---

## Project Structure

```text
SQL-Retail-Analytics/
│
├── dataset/
├── sql_queries/
├── screenshots/
└── README.md
```

---

## Conclusion
This project demonstrates practical SQL skills for retail sales analytics including data cleaning, KPI analysis, customer analysis, and business insight generation.
