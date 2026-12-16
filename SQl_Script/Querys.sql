USE olist;

SELECT DATE_FORMAT(o.purchased_at, '%Y-%m') AS order_month,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.price), 2) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month;

SELECT COALESCE(t.category_english, p.category_name, 'unknown') AS category,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.price), 2) AS revenue,
       ROUND(100 * SUM(oi.price) / SUM(SUM(oi.price)) OVER (), 2) AS revenue_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation t ON p.category_name = t.category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

WITH customer_orders AS (
    SELECT c.customer_unique_id,
           COUNT(o.order_id) AS order_count
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS total_customers,
       SUM(order_count > 1) AS repeat_customers,
       ROUND(100 * SUM(order_count > 1) / COUNT(*), 2) AS repeat_pct
FROM customer_orders;

SELECT CASE
           WHEN DATE(o.delivered_at) > DATE(o.estimated_delivery) THEN 'Late'
           ELSE 'On time'
       END AS delivery_status,
       COUNT(*) AS total_reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score,
       ROUND(100 * SUM(r.review_score <= 2) / COUNT(*), 2) AS low_score_pct
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.delivered_at IS NOT NULL
GROUP BY delivery_status;
