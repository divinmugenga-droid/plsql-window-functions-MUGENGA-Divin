-- ===========================================================
-- Step 4g: Distribution - NTILE() to segment customers into quartiles
-- Use Case: Customer segmentation based on total revenue
-- ===========================================================

-- Step 1: Calculate total revenue per customer
WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.name,
        SUM(t.amount) AS total_revenue    -- total revenue from all transactions
    FROM customers c
    JOIN transactions t ON t.customer_id = c.customer_id
    GROUP BY c.customer_id, c.name       -- aggregate by customer
)

-- Step 2: Divide customers into quartiles based on revenue
SELECT
    customer_id,
    name,
    total_revenue,

    -- NTILE(4) divides ordered customers into 4 approximately equal groups (quartiles)
    NTILE(4) OVER (ORDER BY total_revenue DESC) AS revenue_quartile

FROM customer_totals
ORDER BY total_revenue DESC;            -- highest revenue first
