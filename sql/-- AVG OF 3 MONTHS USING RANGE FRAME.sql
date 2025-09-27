-- ===========================================================
-- Step 3b: Calculate 3-Month Moving Average of Sales per Customer
-- Using RANGE frame
-- ===========================================================

-- Step 1: Generate a series of months (calendar)
WITH RECURSIVE months AS (
    -- Start from the earliest sale month
    SELECT MIN(DATE_FORMAT(sale_date, '%Y-%m-01')) AS month_start
    FROM transactions
    UNION ALL
    -- Add one month recursively until the last sale month
    SELECT DATE_ADD(month_start, INTERVAL 1 MONTH)
    FROM months
    WHERE month_start < (SELECT MAX(DATE_FORMAT(sale_date, '%Y-%m-01')) FROM transactions)
),

-- Step 2: Get all customers
customers_cte AS (
    SELECT customer_id, name
    FROM customers
),

-- Step 3: Generate all month-customer combinations
-- Ensures months without sales are included
customer_months AS (
    SELECT c.customer_id, c.name, m.month_start
    FROM customers_cte c
    CROSS JOIN months m
),

-- Step 4: Left join transactions to get monthly totals
monthly_totals AS (
    SELECT 
        cm.customer_id,
        cm.name,
        cm.month_start,
        COALESCE(SUM(t.amount), 0) AS month_total
    FROM customer_months cm
    LEFT JOIN transactions t
        ON t.customer_id = cm.customer_id
        AND DATE_FORMAT(t.sale_date, '%Y-%m-01') = cm.month_start
    GROUP BY cm.customer_id, cm.name, cm.month_start
)

-- Step 5: Calculate 3-month moving average using RANGE
-- RANGE considers values in the ORDER BY expression
-- Here we convert year and month into a numeric value: YEAR*12 + MONTH
-- "2 PRECEDING AND CURRENT ROW" means sum all months in the range of 2 months before the current month
SELECT
    customer_id,
    name,
    month_start,
    month_total,
    AVG(month_total) OVER (
        PARTITION BY customer_id                    -- compute per customer
        ORDER BY YEAR(month_start)*12 + MONTH(month_start)   -- numeric month order
        RANGE BETWEEN 2 PRECEDING AND CURRENT ROW   -- include 2 months before + current
    ) AS avg_range
FROM monthly_totals
ORDER BY customer_id, month_start
LIMIT 25;               -- final output ordered by customer and month
