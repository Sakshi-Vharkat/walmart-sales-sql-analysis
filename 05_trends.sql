-- ============================================================
-- 05 — Monthly & Yearly Trend Analysis
-- Walmart Sales Analysis Project
-- ============================================================

USE walmart_db;

-- Q23: Total sales by month (all years combined)
SELECT
  DATE_FORMAT(Date, '%Y-%m') AS month,
  ROUND(SUM(Weekly_Sales), 2) AS monthly_sales
FROM walmart_sales
GROUP BY month
ORDER BY month;

-- Q24: Total & average sales per year
SELECT
  YEAR(Date) AS year,
  ROUND(SUM(Weekly_Sales), 2) AS total_sales,
  ROUND(AVG(Weekly_Sales), 2) AS avg_weekly_sales
FROM walmart_sales
GROUP BY year
ORDER BY year;

-- Q25: Which month (1–12) has the highest average sales across all years?
SELECT
  MONTH(Date)               AS month_num,
  MONTHNAME(Date)           AS month_name,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY month_num, month_name
ORDER BY avg_sales DESC;

-- Q26: Best performing month overall (total sales)
SELECT
  DATE_FORMAT(Date, '%Y-%m') AS month,
  ROUND(SUM(Weekly_Sales), 2) AS total_sales
FROM walmart_sales
GROUP BY month
ORDER BY total_sales DESC
LIMIT 5;

-- Q27: Quarter-level sales summary
SELECT
  YEAR(Date) AS year,
  QUARTER(Date) AS quarter,
  ROUND(SUM(Weekly_Sales), 2) AS quarterly_sales
FROM walmart_sales
GROUP BY year, quarter
ORDER BY year, quarter;
