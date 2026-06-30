SELECT
    c.segment,
    ROUND(SUM(pay.payment_amount), 2) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.segment
ORDER BY total_revenue DESC
LIMIT 1;

SELECT
    c.region,
    ROUND(SUM(pay.payment_amount), 2) AS successful_payment_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.region
ORDER BY successful_payment_amount DESC
LIMIT 1;

SELECT
    p.category,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS gross_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.category
ORDER BY gross_profit DESC
LIMIT 1;

SELECT
    delivery_city,
    COUNT(*) AS cancelled_order_count
FROM orders
WHERE order_status = 'Cancelled'
GROUP BY delivery_city
ORDER BY cancelled_order_count DESC, delivery_city
LIMIT 1;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN payment_status = 'Failed' THEN 1 ELSE 0 END) AS failed_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN payment_status = 'Failed' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS failure_rate_percentage
FROM payments
GROUP BY payment_method
ORDER BY failure_rate_percentage DESC, payment_method
LIMIT 1;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(pay.payment_amount), 2) AS total_successful_spend,
    MAX(o.order_date) AS last_order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.customer_id, customer_name
HAVING SUM(pay.payment_amount) >= 1000
   AND MAX(o.order_date) < '2025-05-01'
ORDER BY total_successful_spend DESC;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS quantity_sold,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS total_profit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) >= 4
   AND SUM(oi.quantity * (oi.unit_price - p.cost_price)) < 100
ORDER BY quantity_sold DESC, total_profit ASC;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS quantity_sold,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS total_profit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) <= 4
   AND SUM(oi.quantity * (oi.unit_price - p.cost_price)) >= 200
ORDER BY total_profit DESC, quantity_sold ASC;

SELECT
    c.segment,
    ROUND(AVG(order_value), 2) AS average_order_value
FROM (
    SELECT
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN payments pay ON o.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY o.order_id, o.customer_id
) order_totals
JOIN customers c ON order_totals.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY average_order_value DESC
LIMIT 1;

SELECT 'Focus retention efforts on the highest revenue segment because it contributes the most successful-payment revenue.' AS actionable_insight
UNION ALL
SELECT 'Investigate the region with the highest revenue for upsell opportunities and capacity planning.'
UNION ALL
SELECT 'Review the payment method with the highest failure rate to reduce lost conversions.'
UNION ALL
SELECT 'Promote high-profit, low-volume products with targeted campaigns to increase quantity sold.'
UNION ALL
SELECT 'Re-engage high-value customers who have not ordered since before 2025-05-01 with win-back offers.';
