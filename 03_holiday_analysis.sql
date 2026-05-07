-- ============================================================
-- 03 — Holiday Impact Analysis
-- Walmart Sales Analysis Project
-- ============================================================

USE walmart_db;

-- Q15: How many holiday vs non-holiday weeks exist?
SELECT
  CASE WHEN Holiday_Flag = 1 THEN 'Holiday Week' ELSE 'Regular Week' END AS week_type,
  COUNT(*) AS total_weeks
FROM walmart_sales
GROUP BY Holiday_Flag;

-- Q16: Average weekly sales — holiday vs non-holiday
SELECT
  CASE WHEN Holiday_Flag = 1 THEN 'Holiday Week' ELSE 'Regular Week' END AS week_type,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
  ROUND(SUM(Weekly_Sales), 2) AS total_sales
FROM walmart_sales
GROUP BY Holiday_Flag;

-- Q17: Which store benefits the most from holidays (absolute sales)?
SELECT
  Store,
  ROUND(SUM(CASE WHEN Holiday_Flag = 1 THEN Weekly_Sales ELSE 0 END), 2) AS holiday_sales,
  ROUND(SUM(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales ELSE 0 END), 2) AS regular_sales
FROM walmart_sales
GROUP BY Store
ORDER BY holiday_sales DESC;

-- Q18: Holiday lift % per store (which store gains most % during holidays?)
SELECT Store,
  ROUND(AVG(CASE WHEN Holiday_Flag = 1 THEN Weekly_Sales END), 2) AS holiday_avg,
  ROUND(AVG(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales END), 2) AS regular_avg,
  ROUND(100.0 *
    (AVG(CASE WHEN Holiday_Flag = 1 THEN Weekly_Sales END) -
     AVG(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales END)) /
    NULLIF(AVG(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales END), 0)
  , 2) AS holiday_lift_pct
FROM walmart_sales
GROUP BY Store
ORDER BY holiday_lift_pct DESC;
