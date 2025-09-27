-- ===========================================================
-- Step 4f: Navigation - LEAD() to calculate next-month growth
-- Use Case: Period-to-period analysis of product sales
-- ===========================================================

-- Step 1: Aggregate monthly totals per product
WITH monthly_totals AS (
    SELECT 
        p.product_id,
        p.name,
        DATE_FORMAT(t.sale_date, '%Y-%m-01') AS month_start,  -- first day of month
        SUM(t.amount) AS month_total                              -- total sales in that month
    FROM transactions t
    JOIN products p ON p.product_id = t.product_id
    GROUP BY p.product_id, p.name, month_start         -- aggregate by product and month
),

-- Step 2: Use LEAD() to get next month's total per product
leaded AS (
    SELECT
        mt.*,
        LEAD(mt.month_total, 1) OVER (
            PARTITION BY mt.product_id                 -- compute separately per product
            ORDER BY mt.month_start                     -- order months chronologically
        ) AS next_month_total
    FROM monthly_totals mt
)

-- Step 3: Calculate next-month growth %
SELECT
    product_id,
    name,
    month_start,
    month_total,
    next_month_total,
    CASE 
        WHEN next_month_total = 0 OR next_month_total IS NULL THEN NULL  -- avoid division by zero
        ELSE ROUND((next_month_total - month_total) / month_total * 100, 2)
    END AS growth_pct_next       -- growth percentage to the next month
FROM leaded
ORDER BY product_id, month_start  -- order final output by product and month
LIMIT 25;