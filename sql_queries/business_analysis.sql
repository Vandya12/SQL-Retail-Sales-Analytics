--REVENUE KPIs

--Total Revenue
SELECT ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_cleaned;

--Average Order Value
SELECT ROUND(
    SUM(revenue) / COUNT(DISTINCT InvoiceNo),
2) AS average_order_value
FROM retail_cleaned;

--Total Unique Customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM retail_cleaned;

--Total Orders
SELECT COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_cleaned;

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--PRODUCT ANALYSIS

--Top 10 Selling Products
SELECT Description,
       SUM(Quantity) AS total_quantity_sold
FROM retail_cleaned
GROUP BY Description
ORDER BY total_quantity_sold DESC
LIMIT 10;

--Top Revenue-Generating Products
SELECT Description,
       ROUND(SUM(revenue),2) AS total_revenue
FROM retail_cleaned
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;

--Most Frequently Purchased Products
SELECT Description,
       COUNT(*) AS purchase_frequency
FROM retail_cleaned
GROUP BY Description
ORDER BY purchase_frequency DESC
LIMIT 10;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--CUSTOMER ANALYSIS

--Top Customers by Spending
SELECT CustomerID,
       ROUND(SUM(revenue),2) AS total_spent
FROM retail_cleaned
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;

--Customers with Highest Number of Orders
SELECT CustomerID,
       COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_cleaned
GROUP BY CustomerID
ORDER BY total_orders DESC
LIMIT 10;

--Repeat Customers
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT CustomerID
    FROM retail_cleaned
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
) AS repeated;

---------------------------------------------------------------------------------------------------------------------------------------------------

--COUNTRY ANALYSIS

--Revenue by Country
SELECT Country,
       ROUND(SUM(revenue),2) AS total_revenue
FROM retail_cleaned
GROUP BY Country
ORDER BY total_revenue DESC;

--Orders by Country
SELECT Country,
       COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_cleaned
GROUP BY Country
ORDER BY total_orders DESC;

--Country having highest orders
SELECT Country,
       COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_cleaned
GROUP BY Country
ORDER BY total_orders DESC
LIMIT 1;

----------------------------------------------------------------------------------------------------------------------------------------------

--TIME ANALYSIS

--Monthly Revenue Trend
SELECT
    DATE_TRUNC('month', InvoiceDate) AS month,
    ROUND(SUM(revenue),2) AS monthly_revenue
FROM retail_cleaned
GROUP BY month
ORDER BY month;

--Peak Sales Month
SELECT
    DATE_TRUNC('month', InvoiceDate) AS month,
    ROUND(SUM(revenue),2) AS revenue
FROM retail_cleaned
GROUP BY month
ORDER BY revenue DESC
LIMIT 1;

------------------------------------------------------------------------------------------------------------------------------

--OTHER IMPORTANT ANALYSIS

--Customer Spending Rank
SELECT CustomerID,
       ROUND(SUM(revenue),2) AS total_spending,
       RANK() OVER(ORDER BY SUM(revenue) DESC) AS customer_rank
FROM retail_cleaned
GROUP BY CustomerID;

--MOST ORDERED PRODUCTS
SELECT
    Description,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    RANK() OVER (
        ORDER BY COUNT(DISTINCT InvoiceNo) DESC
    ) AS product_rank
FROM retail_cleaned
GROUP BY Description
ORDER BY total_orders DESC;

--Revenue Category using CASE
SELECT Description,
       ROUND(SUM(revenue),2) AS total_revenue,
       CASE
           WHEN SUM(revenue) > 50000 THEN 'High Revenue'
           WHEN SUM(revenue) > 10000 THEN 'Medium Revenue'
           ELSE 'Low Revenue'
       END AS revenue_category
FROM retail_cleaned
GROUP BY Description;

--Common Table Expression Example(customers whose total sales are greater than 10000)
WITH customer_sales AS (
    SELECT CustomerID,
           SUM(revenue) AS total_sales
    FROM retail_cleaned
    GROUP BY CustomerID
)

SELECT *
FROM customer_sales
WHERE total_sales > 10000
ORDER BY total_sales DESC;