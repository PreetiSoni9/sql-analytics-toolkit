-- KPI: Daily Customer Acquisition
-- Objective: Track acquisition for the last 30 days
-- SQL dialect: Databricks SQL

SELECT
    CAST(registration_date AS DATE) AS acquisition_date,
    COUNT(DISTINCT customer_id) AS new_customers
FROM customers
WHERE registration_date >= CURRENT_DATE() - INTERVAL 29 DAYS
  AND registration_date < CURRENT_DATE() + INTERVAL 1 DAY
GROUP BY CAST(registration_date AS DATE)
ORDER BY acquisition_date;

