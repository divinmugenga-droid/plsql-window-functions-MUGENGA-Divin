-- ==============================
-- Step 1: Ranking top customers
-- ==============================

SELECT 
    c.customer_id, 
    c.name, 
    c.region,
    
    -- Calculate total revenue per customer
    SUM(t.amount) AS total_revenue,
    
    -- ROW_NUMBER(): assigns a unique sequential number to each customer per region,
    -- even if there are ties in total_revenue
    ROW_NUMBER() OVER (PARTITION BY c.region ORDER BY SUM(t.amount) DESC) AS row_num,
    
    -- RANK(): assigns ranks based on total_revenue; ties get the same rank,
    -- but the next rank will skip numbers (e.g., 1, 2, 2, 4)
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS rank_,
    
    -- DENSE_RANK(): similar to RANK() but does NOT skip ranks after ties (e.g., 1, 2, 2, 3)
    DENSE_RANK() OVER (ORDER BY SUM(t.amount) DESC) AS dense_rank,
    
    -- PERCENT_RANK(): relative rank between 0 and 1
    -- Formula: (rank - 1) / (total_rows - 1)
    PERCENT_RANK() OVER (ORDER BY SUM(t.amount) DESC) AS percent_rank

FROM transactions t
JOIN customers c ON c.customer_id = t.customer_id  -- join to get customer info

GROUP BY c.customer_id, c.name, c.region           -- aggregate per customer

ORDER BY total_revenue DESC                        -- highest revenue first

LIMIT 5;                                           -- show top 5 customers
