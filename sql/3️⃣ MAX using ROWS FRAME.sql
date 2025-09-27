-- ===========================================================
-- Step 4c: MAX using ROWS frame
-- Find the maximum monthly sales for each product over time
-- ===========================================================

SELECT
    ms.product_id,
    ms.name,
    ms.month_start,
    ms.month_total,

    -- Calculate the running maximum of monthly sales per product
    -- ROWS frame counts actual rows from the first month to the current month
    MAX(ms.month_total) OVER (
        PARTITION BY ms.product_id                  -- compute separately for each product
        ORDER BY ms.month_start                     -- order months chronologically
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW  -- include all previous months + current
    ) AS max_rows

FROM (
    -- Subquery: aggregate monthly sales per product
    SELECT 
        p.product_id,
        p.name,
        DATE_FORMAT(t.sale_date, '%Y-%m-01') AS month_start,  -- first day of month
        SUM(t.amount) AS month_total                             -- total sales for that month
    FROM transactions t
    JOIN products p ON p.product_id = t.product_id
    GROUP BY p.product_id, p.name, month_start         -- aggregate by product and month
) AS ms

ORDER BY ms.product_id, ms.month_start                        -- final output ordered by product and month
LIMIT 25;