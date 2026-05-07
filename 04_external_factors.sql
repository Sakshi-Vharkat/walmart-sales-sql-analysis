-- ============================================================
-- 04 — External Factors Analysis
-- Walmart Sales Analysis Project
-- (Temperature, Fuel Price, Unemployment)
-- ============================================================

USE walmart_db;

-- Q19: Does temperature affect sales? (Cold / Mild / Hot buckets)
SELECT
  CASE
    WHEN Temperature < 40 THEN 'Cold (< 40°F)'
    WHEN Temperature < 70 THEN 'Mild (40–70°F)'
    ELSE 'Hot (> 70°F)'
  END AS temp_bucket,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
  COUNT(*) AS total_weeks
FROM walmart_sales
GROUP BY temp_bucket
ORDER BY avg_sales DESC;

-- Q20: How does fuel price affect sales?
SELECT
  CASE
    WHEN Fuel_Price < 3   THEN 'Low (< $3)'
    WHEN Fuel_Price < 3.8 THEN 'Medium ($3–$3.8)'
    ELSE 'High (> $3.8)'
  END AS fuel_band,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
  COUNT(*) AS total_weeks
FROM walmart_sales
GROUP BY fuel_band
ORDER BY avg_sales DESC;

-- Q21: How does unemployment rate impact weekly sales?
SELECT
  CASE
    WHEN Unemployment < 6 THEN 'Low (< 6%)'
    WHEN Unemployment < 9 THEN 'Medium (6–9%)'
    ELSE 'High (> 9%)'
  END AS unemployment_band,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
  COUNT(*) AS total_weeks
FROM walmart_sales
GROUP BY unemployment_band
ORDER BY avg_sales DESC;

-- Q22: Combined external factors summary
SELECT
  CASE WHEN Temperature < 40 THEN 'Cold' WHEN Temperature < 70 THEN 'Mild' ELSE 'Hot' END AS temp,
  CASE WHEN Unemployment < 6 THEN 'Low' WHEN Unemployment < 9 THEN 'Medium' ELSE 'High' END AS unemployment,
  ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
  COUNT(*) AS weeks
FROM walmart_sales
GROUP BY temp, unemployment
ORDER BY avg_sales DESC;
