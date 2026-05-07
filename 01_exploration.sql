-- ============================================================
-- 01 — Data Exploration
-- Walmart Sales Analysis Project
-- ============================================================

USE walmart_db;

-- Q1: Preview the first 10 records
SELECT * FROM walmart_sales LIMIT 10;

-- Q2: Count total rows in the dataset
SELECT COUNT(*) AS total_records FROM walmart_sales;

-- Q3: Check for NULL values in key columns
SELECT
  COUNT(*) - COUNT(Weekly_Sales)  AS null_sales,
  COUNT(*) - COUNT(Temperature)   AS null_temp,
  COUNT(*) - COUNT(Fuel_Price)    AS null_fuel,
  COUNT(*) - COUNT(Unemployment)  AS null_unemployment
FROM walmart_sales;

-- Q4: How many unique stores are there?
SELECT COUNT(DISTINCT Store) AS unique_stores FROM walmart_sales;

-- Q5: What is the date range of the dataset?
SELECT
  MIN(Date) AS start_date,
  MAX(Date) AS end_date
FROM walmart_sales;

-- Q6: How many weeks of data per store?
SELECT
  Store,
  COUNT(*) AS total_weeks
FROM walmart_sales
GROUP BY Store
ORDER BY Store;

-- Q7: What is the overall average weekly sales?
SELECT ROUND(AVG(Weekly_Sales), 2) AS avg_weekly_sales
FROM walmart_sales;
