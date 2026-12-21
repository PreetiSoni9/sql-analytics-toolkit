-- KPI: Daily Customer Acquisition
-- Objective: Measure daily new customer registrations
-- Assumption: customers contains registration details

SELECT
    CAST(registration_date AS DATE) AS acquisition_date,
    COUNT(DISTINCT customer_id) AS new_customers
FROM customers
GROUP BY CAST(registration_date AS DATE)
ORDER BY acquisition_date;

