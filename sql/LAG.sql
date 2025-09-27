-- ===========================================================
-- Step 4e: Navigation - LAG() to calculate month-to-month growth
-- Use Case: Period-to-period analysis of product sales
-- ===========================================================

-- Step 1: Aggregate monthly totals per product
WITH monthly_totals AS (
    SELECT 
        p.product_id,
        p.name,
        DATE_FORMAT(t.sale_date, '%Y-%m-01') AS month_start,  -- get first day of month
        SUM(t.amount) AS month_total                              -- total sales in that month
    FROM transactions t
    JOIN products p ON p.product_id = t.product_id
    GROUP BY p.product_id, p.name, month_start         -- aggregate by product and month
),

-- Step 2: Use LAG() to get previous month's total per product
lagged AS (
    SELECT
        mt.*,
        LAG(mt.month_total, 1) OVER (
            PARTITION BY mt.product_id                 -- compute separately per product
            ORDER BY mt.month_start                     -- order months chronologically
        ) AS prev_month_total
    FROM monthly_totals mt
)

-- Step 3: Calculate month-over-month growth %
SELECT
    product_id,
    name,
    month_start,
    month_total,
    prev_month_total,
    CASE 
        WHEN prev_month_total = 0 OR prev_month_total IS NULL THEN NULL  -- avoid division by zero
        ELSE ROUND((month_total - prev_month_total) / prev_month_total * 100, 2)
    END AS growth_pct         -- growth percentage from previous month
FROM lagged
ORDER BY product_id, month_start
LIMIT 25;