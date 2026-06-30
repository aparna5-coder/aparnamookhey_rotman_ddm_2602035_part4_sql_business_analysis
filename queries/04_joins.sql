SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    c.first_name || ' ' || c.last_name AS customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date, o.order_id;

SELECT
    o.order_id,
    o.order_status,
    p.payment_method,
    p.payment_status,
    p.payment_amount
FROM orders o
JOIN payments p ON o.order_id = p.order_id
ORDER BY o.order_id;

SELECT
    oi.order_item_id,
    oi.order_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
ORDER BY oi.order_item_id;

SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    c.first_name || ' ' || c.last_name AS customer_name,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    pay.payment_method,
    pay.payment_status,
    pay.payment_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN payments pay ON o.order_id = pay.order_id
ORDER BY o.order_id, oi.order_item_id;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(pay.payment_amount), 2) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.customer_id, customer_name
ORDER BY revenue DESC;

SELECT
    c.city,
    ROUND(SUM(pay.payment_amount), 2) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.city
ORDER BY revenue DESC;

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
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    c.segment
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    pay.payment_method,
    pay.payment_status
FROM orders o
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Failed'
ORDER BY o.order_id;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
HAVING COUNT(*) > 0
   AND SUM(CASE WHEN o.order_status <> 'Completed' THEN 1 ELSE 0 END) = 0
ORDER BY c.customer_id;

SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(pay.payment_amount), 2) AS total_successful_payment_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Successful'
GROUP BY c.customer_id, customer_name
ORDER BY total_successful_payment_amount DESC, customer_name
LIMIT 5;
