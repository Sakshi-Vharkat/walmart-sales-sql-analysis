-- ============================================================
-- Walmart Sales Analysis — Table Setup & Import Guide
-- Author: Your Name
-- Dataset: https://www.kaggle.com/datasets/yasserh/walmart-sales-dataset
-- ============================================================

-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS walmart_db;
USE walmart_db;

-- Step 2: Create table
CREATE TABLE IF NOT EXISTS walmart_sales (
  Store        INT            NOT NULL,
  Date         DATE           NOT NULL,
  Weekly_Sales DECIMAL(12,2)  NOT NULL,
  Holiday_Flag TINYINT(1)     NOT NULL DEFAULT 0,
  Temperature  DECIMAL(6,2),
  Fuel_Price   DECIMAL(5,3),
  CPI          DECIMAL(10,6),
  Unemployment DECIMAL(5,3)
);

-- Step 3: Import CSV (update the path to your file location)
-- Option A: Using LOAD DATA INFILE
LOAD DATA INFILE '/path/to/Walmart_Sales.csv'
INTO TABLE walmart_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Store, @date_val, Weekly_Sales, Holiday_Flag, Temperature, Fuel_Price, CPI, Unemployment)
SET Date = STR_TO_DATE(@date_val, '%d-%m-%Y');

-- Option B: If dates are in YYYY-MM-DD format
-- SET Date = STR_TO_DATE(@date_val, '%Y-%m-%d');

-- Step 4: Verify import
SELECT COUNT(*) AS total_rows FROM walmart_sales;     -- Should be ~6435
SELECT * FROM walmart_sales LIMIT 5;
