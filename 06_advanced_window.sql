-- ============================================================
-- 06 — Advanced Analysis: Window Functions & CTEs
-- Walmart Sales Analysis Project
-- ============================================================

USE walmart_db;

-- Q28: Rank all stores by total revenue using RANK()
SELECT
  Store,
  ROUND(SUM(Weekly_Sales), 2) AS total_sales,
  RANK() OVER (ORDER BY SUM(Weekly_Sales) DESC) AS revenue_rank
FROM walmart_sales
GROUP BY Store;

-- Q29: Week-over-week (WoW) sales change per store using LAG()
SELECT
  Store, Date,
  ROUND(Weekly_Sales, 2) AS this_week,
  ROUND(LAG(Weekly_Sales) OVER (PARTITION BY Store ORDER BY Date), 2) AS last_week,
  ROUND(Weekly_Sales - LAG(Weekly_Sales) OVER (PARTITION BY Store ORDER BY Date), 2) AS wow_change
FROM walmart_sales;

-- Q30: Running cumulative total per store over time
SELECT Store, Date,
  ROUND(Weekly_Sales, 2) AS weekly_sales,
  ROUND(SUM(Weekly_Sales) OVER (PARTITION BY Store ORDER BY Date), 2) AS running_total
FROM walmart_sales
ORDER BY Store, Date;

-- Q31: Best week per store (using ROW_NUMBER + CTE)
WITH ranked AS (
  SELECT Store, Date,
    ROUND(Weekly_Sales, 2) AS weekly_sales,
    ROW_NUMBER() OVER (PARTITION BY Store ORDER BY Weekly_Sales DESC) AS rn
  FROM walmart_sales
)
SELECT Store, Date, weekly_sales
FROM ranked
WHERE rn = 1
ORDER BY weekly_sales DESC;

-- Q32: Stores that consistently beat global average every year
WITH store_yr AS (
  SELECT Store, YEAR(Date) AS yr,
    AVG(Weekly_Sales) AS s_avg
  FROM walmart_sales
  GROUP BY Store, yr
),
global_yr AS (
  SELECT YEAR(Date) AS yr,
    AVG(Weekly_Sales) AS g_avg
  FROM walmart_sales
  GROUP BY YEAR(Date)
)
SELECT sy.Store,
  COUNT(*) AS years_above_avg
FROM store_yr sy
JOIN global_yr gy ON sy.yr = gy.yr
WHERE sy.s_avg > gy.g_avg
GROUP BY sy.Store
HAVING years_above_avg = (SELECT COUNT(DISTINCT YEAR(Date)) FROM walmart_sales)
ORDER BY sy.Store;

-- Q33: Weeks where any store dropped >20% vs previous week
WITH wow AS (
  SELECT Store, Date, Weekly_Sales,
    LAG(Weekly_Sales) OVER (PARTITION BY Store ORDER BY Date) AS prev_sales
  FROM walmart_sales
)
SELECT Store, Date,
  ROUND(Weekly_Sales, 2) AS this_week,
  ROUND(prev_sales, 2)   AS last_week,
  ROUND(100.0 * (Weekly_Sales - prev_sales) / prev_sales, 2) AS pct_change
FROM wow
WHERE prev_sales IS NOT NULL
  AND (Weekly_Sales - prev_sales) / prev_sales < -0.20
ORDER BY pct_change ASC;

-- Q34: FINAL — Complete store performance summary dashboard
SELECT
  Store,
  ROUND(SUM(Weekly_Sales), 2)  AS total_sales,
  ROUND(AVG(Weekly_Sales), 2)  AS avg_weekly_sales,
  ROUND(MAX(Weekly_Sales), 2)  AS best_week_sales,
  ROUND(MIN(Weekly_Sales), 2)  AS worst_week_sales,
  RANK() OVER (ORDER BY SUM(Weekly_Sales) DESC) AS revenue_rank,
  ROUND(100.0 *
    (AVG(CASE WHEN Holiday_Flag = 1 THEN Weekly_Sales END) -
     AVG(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales END)) /
    NULLIF(AVG(CASE WHEN Holiday_Flag = 0 THEN Weekly_Sales END), 0)
  , 2) AS holiday_lift_pct
FROM walmart_sales
GROUP BY Store
ORDER BY revenue_rank;
