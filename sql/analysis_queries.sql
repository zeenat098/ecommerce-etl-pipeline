-- =============================================
-- E-commerce ETL Pipeline — Business Queries
-- =============================================

-- Q1: Total revenue across all orders
SELECT
    ROUND(SUM(line_total)::numeric, 2) AS total_revenue
FROM order_summary;

-- Q2: Revenue by product category
SELECT
    category,
    ROUND(SUM(line_total)::numeric, 2) AS revenue,
    COUNT(DISTINCT order_id)           AS num_orders
FROM order_summary
GROUP BY category
ORDER BY revenue DESC;

-- Q3: Top 5 best-selling products by quantity
SELECT
    product_title,
    category,
    SUM(quantity)                      AS total_units_sold,
    ROUND(SUM(line_total)::numeric, 2) AS total_revenue
FROM order_summary
GROUP BY product_title, category
ORDER BY total_units_sold DESC
LIMIT 5;

-- Q4: Top 5 highest spending customers
SELECT
    customer_name,
    city,
    COUNT(DISTINCT order_id)           AS num_orders,
    ROUND(SUM(line_total)::numeric, 2) AS total_spent
FROM order_summary
GROUP BY customer_name, city
ORDER BY total_spent DESC
LIMIT 5;

-- Q5: Average order value
SELECT
    ROUND(AVG(order_total)::numeric, 2) AS avg_order_value
FROM (
    SELECT
        order_id,
        SUM(line_total) AS order_total
    FROM order_summary
    GROUP BY order_id
) order_totals;

-- Q6: Revenue by city
SELECT
    city,
    COUNT(DISTINCT user_id)            AS num_customers,
    ROUND(SUM(line_total)::numeric, 2) AS revenue
FROM order_summary
GROUP BY city
ORDER BY revenue DESC;

-- Q7: Orders and revenue by month
SELECT
    TO_CHAR(order_date, 'YYYY-MM')     AS month,
    COUNT(DISTINCT order_id)           AS num_orders,
    ROUND(SUM(line_total)::numeric, 2) AS monthly_revenue
FROM order_summary
GROUP BY month
ORDER BY month;

-- Q8: Most valuable product per category
SELECT DISTINCT ON (category)
    category,
    product_title,
    ROUND(SUM(line_total)::numeric, 2) AS revenue
FROM order_summary
GROUP BY category, product_title
ORDER BY category, revenue DESC;

-- Q9: Customers who ordered more than once
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(line_total)::numeric, 2) AS total_spent
FROM order_summary
GROUP BY customer_name
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY num_orders DESC;

-- Q10: Price vs quantity correlation — are cheaper items bought in bulk?
SELECT
    CASE
        WHEN price < 20  THEN 'under $20'
        WHEN price < 50  THEN '$20–$50'
        WHEN price < 100 THEN '$50–$100'
        ELSE 'over $100'
    END                         AS price_band,
    ROUND(AVG(quantity), 2)     AS avg_quantity_per_line,
    COUNT(*)                    AS num_order_lines
FROM order_summary
GROUP BY price_band
ORDER BY avg_quantity_per_line DESC;