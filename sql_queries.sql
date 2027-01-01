-- EatSure Cloud Kitchen Brand and Prep Time Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_kitchen_brand
SELECT kitchen_brand, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value, ROUND(AVG(order_value_inr),2) AS avg_value FROM records GROUP BY kitchen_brand ORDER BY total_value DESC;

-- 02_flag_rate_by_kitchen_brand
SELECT kitchen_brand, ROUND(AVG(delivered_within_45min)*100,2) AS flag_rate_pct FROM records GROUP BY kitchen_brand ORDER BY flag_rate_pct DESC;

-- 03_total_by_order_slot
SELECT order_slot, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value FROM records GROUP BY order_slot ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value, ROUND(AVG(delivered_within_45min)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_kitchen_brand
SELECT kitchen_brand, ROUND(SUM(order_value_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(order_value_inr) DESC) AS value_rank FROM records GROUP BY kitchen_brand;

-- 06_secondary_bands
SELECT CASE WHEN prep_minutes < 24.6 THEN 'Low' WHEN prep_minutes < 34.8 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(delivered_within_45min)*100,2) AS flag_rate_pct, ROUND(AVG(order_value_inr),2) AS avg_value FROM records GROUP BY band;

