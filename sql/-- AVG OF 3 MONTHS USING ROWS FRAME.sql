-- ===========================================================
-- Step 3: Calculate 3-Month Moving Average of Sales per Customer
-- Using ROWS frame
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
-- Ensures that even months with no sales appear
customer_months AS (
    SELECT c.customer_id, c.name, m.month_start
    FROM customers_cte c
    CROSS JOIN months m
),

-- Step 4: Left join transactions to get monthly totals
-- COALESCE ensures that months without sales get a total of 0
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

-- Step 5: Calculate 3-month moving average using ROWS
-- ROWS counts actual rows: the current month and previous 2 months
SELECT
    customer_id,
    name,
    month_start,
    month_total,
    AVG(month_total) OVER (
        PARTITION BY customer_id             -- compute separately per customer
        ORDER BY month_start                 -- order months chronologically
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW  -- include current + 2 previous months
    ) AS moving_avg_3_months
FROM monthly_totals
ORDER BY customer_id, month_start;          -- final output ordered by customer and month
