-- =============================================
-- Step 2: Aggregate functions with frame comparison
-- Running totals per customer using SUM() OVER()
-- =============================================

SELECT 
    c.customer_id,
    t.sale_date,
    t.amount,
    
    -- Running total using ROWS frame:
    -- ROWS counts actual rows in the window
    -- UNBOUNDED PRECEDING to CURRENT ROW means: sum all previous transactions
    -- for this customer up to the current transaction
    SUM(t.amount) OVER (
        PARTITION BY c.customer_id         -- reset sum for each customer
        ORDER BY t.sale_date               -- order by sale date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_rows,
    
    -- Running total using RANGE frame:
    -- RANGE considers all rows with the same ORDER BY value (same sale_date) as the "current value"
    -- Can behave differently if multiple transactions share the same date
    SUM(t.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY UNIX_TIMESTAMP(t.sale_date)
        RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_range

FROM transactions t
JOIN customers c ON c.customer_id = t.customer_id   -- join to get customer info

ORDER BY c.customer_id, t.sale_date, t.amount;      -- order output by customer and date
