-- ===========================================================
-- Step 4b: MIN using RANGE frame
-- Find the minimum monthly sales for each product over a 3-month range
-- ===========================================================

SELECT
    ms.product_id,
    ms.name,
    ms.month_start,
    ms.month_total,

    -- Calculate minimum monthly sales per product over a numeric 3-month range
    -- RANGE considers all months within the numeric value range of the ORDER BY expression
    MIN(ms.month_total) OVER (
        PARTITION BY ms.product_id                                  -- compute separately per product
        ORDER BY (YEAR(ms.month_start)*12 + MONTH(ms.month_start))  -- convert year-month to linear numeric value
        RANGE BETWEEN 2 PRECEDING AND CURRENT ROW                  -- include current month and 2 months prior
    ) AS min_range

FROM (
    -- Subquery: aggregate monthly sales per product
    SELECT 
        p.product_id,
        p.name,
        DATE_FORMAT(t.sale_date, '%Y-%m-01') AS month_start,  -- first day of month
        SUM(t.amount) AS month_total                             -- monthly total sales
    FROM transactions t
    JOIN products p ON p.product_id = t.product_id
    GROUP BY p.product_id, p.name, month_start         -- aggregate by product and month
) AS ms

ORDER BY ms.product_id, ms.month_start
LIMIT 25;