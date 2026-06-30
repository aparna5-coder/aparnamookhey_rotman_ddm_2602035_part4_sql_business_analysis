SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT ROUND(SUM(payment_amount), 2) AS total_successful_payment_amount
FROM payments
WHERE payment_status = 'Successful';

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.category
ORDER BY revenue DESC;

SELECT
    c.region,
    ROUND(SUM(pay.payment_amount), 2) AS revenue
FROM payments pay
JOIN orders o ON pay.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.region
ORDER BY revenue DESC;

SELECT
    c.segment,
    ROUND(SUM(pay.payment_amount), 2) AS revenue
FROM payments pay
JOIN orders o ON pay.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.segment
ORDER BY revenue DESC;

SELECT ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
);

SELECT
    o.delivery_city,
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) ov
JOIN orders o ON ov.order_id = o.order_id
GROUP BY o.delivery_city
ORDER BY average_order_value DESC;

SELECT
    payment_method,
    COUNT(*) AS order_count
FROM payments
GROUP BY payment_method
ORDER BY order_count DESC, payment_method;

SELECT
    p.category,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS gross_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.category
ORDER BY gross_profit DESC;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC, p.product_name
LIMIT 5;

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON oi.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY p.category
HAVING SUM(oi.quantity * oi.unit_price) > 1000
ORDER BY revenue DESC;
