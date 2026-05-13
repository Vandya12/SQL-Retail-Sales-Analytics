--INITIAL DATA INSPECTION

--Total Rows
SELECT COUNT(*) AS total_rows
FROM online_retail;

--Column Information
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'online_retail';

--Check Null Values
SELECT
    COUNT(*) FILTER (WHERE InvoiceNo IS NULL) AS null_invoice,
    COUNT(*) FILTER (WHERE StockCode IS NULL) AS null_stockcode,
    COUNT(*) FILTER (WHERE Description IS NULL) AS null_description,
    COUNT(*) FILTER (WHERE Quantity IS NULL) AS null_quantity,
    COUNT(*) FILTER (WHERE InvoiceDate IS NULL) AS null_invoicedate,
    COUNT(*) FILTER (WHERE UnitPrice IS NULL) AS null_unitprice,
    COUNT(*) FILTER (WHERE CustomerID IS NULL) AS null_customerid,
    COUNT(*) FILTER (WHERE Country IS NULL) AS null_country
FROM online_retail;

--Check Duplicate Rows
SELECT *,
       COUNT(*) AS duplicate_count
FROM online_retail
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1;

--Check Negative/Invalid Quantities
SELECT *
FROM online_retail
WHERE Quantity <= 0;

--Check Invalid Prices
SELECT *
FROM online_retail
WHERE UnitPrice <= 0;

--Identify Cancelled Orders
SELECT *
FROM online_retail
WHERE InvoiceNo LIKE 'C%';

--CREATE CLEANED DATASET

--Create cleaned data(table)
CREATE TABLE retail_cleaned AS
SELECT *
FROM online_retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND CustomerID IS NOT NULL
  AND InvoiceNo NOT LIKE 'C%';

--Verify Cleaned Data
SELECT COUNT(*) AS cleaned_rows
FROM retail_cleaned;

--Add Revenue Column(KPI)
ALTER TABLE retail_cleaned
ADD COLUMN revenue NUMERIC;

UPDATE retail_cleaned
SET revenue = Quantity * UnitPrice;

--Verify
SELECT *
FROM retail_cleaned
LIMIT 10;