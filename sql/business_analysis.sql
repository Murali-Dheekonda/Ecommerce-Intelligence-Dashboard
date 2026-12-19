-- 1. Monthly GMV, Delivered Orders & Average Order Value (AOV)
WITH order_totals AS (
    SELECT 
        o.order_id,
        strftime('%Y-%m', o.order_purchase_timestamp) AS order_month,
        SUM(oi.total_item_value) AS order_gmv
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id, order_month
)
SELECT 
    order_month,
    COUNT(order_id) AS delivered_orders,
    ROUND(SUM(order_gmv), 2) AS total_gmv,
    ROUND(AVG(order_gmv), 2) AS avg_order_value
FROM order_totals
GROUP BY order_month
ORDER BY order_month;

-- 2. Top 10 Product Categories by Revenue & Average Review Score
SELECT 
    p.product_category_name_english AS category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.total_item_value), 2) AS total_revenue,
    ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

-- 3. Customer Repeat Purchase Rate (using customer_unique_id)
SELECT 
    COUNT(*) AS total_unique_customers,
    SUM(CASE WHEN frequency > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN frequency > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_rate_pct
FROM customer_rfm;

-- 4. Impact of Late Delivery on Customer Review Scores
SELECT 
    CASE WHEN o.is_late = 1 THEN 'Late Delivery' ELSE 'On-Time Delivery' END AS delivery_status,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(AVG(o.delivery_days), 1) AS avg_delivery_days,
    ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered' AND o.is_late IS NOT NULL
GROUP BY delivery_status;