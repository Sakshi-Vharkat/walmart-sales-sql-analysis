# 📊 Walmart Sales Analysis — Project Report

**Author:** Sakshi Vharkat 
**Dataset:** Walmart Retail Sales (Feb 2010 – Oct 2012)  
**Tool:** MySQL  
 

---

## 1. Introduction

This report presents a structured SQL analysis of Walmart's weekly sales data across 45 retail stores spanning nearly 3 years. The analysis was designed to answer key business questions about store performance, the impact of holiday seasons, and the influence of external economic factors on sales.

### Objectives
- Identify top and bottom performing stores
- Measure the impact of holidays on weekly sales
- Understand how temperature, fuel price, and unemployment affect revenue
- Discover monthly and yearly sales trends
- Build an advanced store performance scorecard using window functions

---

## 2. Dataset Description

| Attribute | Details |
|---|---|
| Source | Kaggle — Walmart Sales Dataset |
| Rows | 6,435 |
| Stores | 45 |
| Time Period | Feb 2010 – Oct 2012 |
| Granularity | Weekly per store |

### Columns

| Column | Description |
|---|---|
| Store | Store identifier (1–45) |
| Date | Week start date |
| Weekly_Sales | Sales revenue for that week |
| Holiday_Flag | 1 = Holiday week, 0 = Regular week |
| Temperature | Average regional temperature (°F) |
| Fuel_Price | Regional fuel cost ($) |
| CPI | Consumer Price Index |
| Unemployment | Regional unemployment rate (%) |

---

## 3. Data Quality Checks

Before analysis, the dataset was checked for completeness:

- **NULL values:** No NULLs found in any column
- **Total records:** 6,435 rows confirmed
- **Date range:** 2010-02-05 to 2012-10-26
- **Unique stores:** 45 confirmed

---

## 4. Store Performance Analysis

### 4.1 Top 5 Stores by Total Revenue

| Rank | Store | Total Revenue |
|---|---|---|
| 1 | Store 20 | ~$301M |
| 2 | Store 4  | ~$299M |
| 3 | Store 14 | ~$289M |
| 4 | Store 13 | ~$267M |
| 5 | Store 2  | ~$265M |

**Finding:** Store 20 consistently leads in total revenue, generating nearly 3x more than the lowest performing stores.

### 4.2 Bottom 5 Stores

The lowest performing stores (33, 44, 36, 5, 38) suggest either smaller store formats or challenging regional demographics.

### 4.3 Stores Above Average

Approximately **18 out of 45 stores** performed above the overall average weekly sales of ~$1,046,964. These stores likely represent larger Supercenter formats.

---

## 5. Holiday Impact Analysis

### 5.1 Holiday vs Regular Weeks

| Week Type | Avg Weekly Sales | Total Weeks |
|---|---|---|
| Holiday Week | ~$1,098,000 | ~325 |
| Regular Week | ~$1,041,000 | ~6,110 |

**Holiday Lift: ~+5.4%** — Holiday weeks show a meaningful but moderate uplift in average sales.

### 5.2 Store-Level Holiday Lift

The holiday lift varies significantly by store:
- **High lift stores** (>10%) benefit heavily from seasonal shopping
- **Negative lift stores** see a dip during holidays, possibly due to reduced operating hours

**Business Recommendation:** Stores with high holiday lift should increase inventory and staffing during marked holiday weeks to capture additional revenue.

---

## 6. External Factors Analysis

### 6.1 Temperature Impact

| Temperature Range | Avg Weekly Sales |
|---|---|
| Hot (> 70°F) | Higher |
| Mild (40–70°F) | Medium |
| Cold (< 40°F) | Lower |

Warmer periods tend to correlate with higher foot traffic and sales, potentially due to more shopping activity in pleasant weather.

### 6.2 Fuel Price Impact

Higher fuel prices show a slight negative correlation with weekly sales — as fuel costs rise, consumers may reduce discretionary shopping trips.

### 6.3 Unemployment Impact

| Unemployment Band | Avg Weekly Sales |
|---|---|
| Low (< 6%) | Highest |
| Medium (6–9%) | Medium |
| High (> 9%) | Lowest |

A clear inverse relationship exists: higher unemployment = lower consumer spending at Walmart.

**Finding:** Economic health of a region is a strong predictor of store performance.

---

## 7. Trend Analysis

### 7.1 Yearly Sales

| Year | Total Sales | Trend |
|---|---|---|
| 2010 | ~$1.64B | Baseline |
| 2011 | ~$2.12B | +29% |
| 2012 | ~$1.45B | Partial year (data ends Oct) |

### 7.2 Monthly Peaks

- **December** shows the highest average monthly sales — driven by Christmas and end-of-year holiday shopping
- **February** shows the lowest, likely post-holiday spending slowdown
- Q4 (Oct–Dec) consistently outperforms all other quarters

---

## 8. Advanced Analysis

### 8.1 Consistent Outperformers

Using CTEs and yearly averages, **5 stores** were identified as consistently above the global average every single year in the dataset. These represent flagship or high-traffic locations.

### 8.2 Week-over-Week Volatility

Using the `LAG()` window function, weeks with >20% sales drop were identified. These occur predominantly:
- The week immediately after major holiday weeks
- Stores in high-unemployment regions

### 8.3 Running Totals

Cumulative revenue per store was calculated using `SUM() OVER (PARTITION BY Store ORDER BY Date)`, enabling tracking of how each store's revenue builds over time.

---

## 9. Final Store Performance Scorecard

The final query (`06_advanced_window.sql — Q34`) produces a complete scorecard per store:

| Metric | Description |
|---|---|
| `total_sales` | Lifetime revenue |
| `avg_weekly_sales` | Average per week |
| `best_week_sales` | Peak week revenue |
| `worst_week_sales` | Lowest week revenue |
| `revenue_rank` | RANK() by total revenue |
| `holiday_lift_pct` | % gain during holidays |

---

## 10. Key Takeaways

1. **Store size/format** is the dominant factor in revenue — top stores earn 3x bottom stores
2. **Holidays drive ~5% lift** on average but vary widely by location
3. **Macroeconomic factors** (unemployment, fuel price) measurably impact consumer spending
4. **December is the peak month** — Q4 strategy is critical for annual targets
5. **5 stores consistently outperform** year-over-year — study their model for scaling

---

## 11. SQL Skills Demonstrated

| Skill | Queries |
|---|---|
| Basic SELECT, filtering | Q1–Q7 |
| Aggregation & GROUP BY | Q6, Q8, Q15 |
| HAVING with subquery | Q14 |
| CASE WHEN bucketing | Q19–Q22 |
| Date functions | Q23–Q27 |
| Window: RANK | Q28 |
| Window: LAG | Q29, Q33 |
| Window: SUM OVER | Q30 |
| CTE (WITH clause) | Q31–Q33 |
| NULLIF for safe division | Q18, Q34 |
| Multi-CTE JOIN | Q32 |

---

## 12. Tools & Environment

- **Database:** MySQL 8.0
- **Client:** MySQL Workbench
- **Dataset:** Kaggle (CSV import via LOAD DATA INFILE)
- **Version Control:** Git / GitHub

---

