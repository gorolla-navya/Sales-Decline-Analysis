-- Overall sales metrics
SELECT
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) / NULLIF(COUNT(DISTINCT order_id), 0) AS AOV
FROM orders;

-- Revenue by region
SELECT
    region,
    SUM(revenue) AS total_revenue
FROM orders
GROUP BY region
ORDER BY total_revenue DESC;

-- Revenue by product and category
SELECT
    p.product_name,
    p.category,
    SUM(o.revenue) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC;