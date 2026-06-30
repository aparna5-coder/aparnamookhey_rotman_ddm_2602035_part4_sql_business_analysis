SELECT
    customer_id,
    first_name,
    last_name,
    region
FROM customers
WHERE region = 'North';

SELECT
    product_id,
    product_name,
    unit_price
FROM products
WHERE unit_price > 200
ORDER BY unit_price DESC;

SELECT
    order_id,
    customer_id,
    order_date,
    order_status
FROM orders
WHERE order_date BETWEEN '2025-03-01' AND '2025-04-30'
ORDER BY order_date;

SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT
    order_id,
    customer_id,
    order_date,
    order_status
FROM orders
WHERE order_status IN ('Cancelled', 'Returned')
ORDER BY order_date;

SELECT
    payment_id,
    order_id,
    payment_method,
    payment_status,
    payment_amount
FROM payments
WHERE payment_status = 'Failed';

SELECT
    product_id,
    product_name,
    unit_price,
    cost_price
FROM products
WHERE unit_price < cost_price;

SELECT
    o.order_id,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_value,
    CASE
        WHEN SUM(oi.quantity * oi.unit_price) >= 1000 THEN 'High Value'
        WHEN SUM(oi.quantity * oi.unit_price) >= 300 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_value_category
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY order_value DESC;

SELECT
    customer_id,
    first_name || ' ' || last_name AS customer_name,
    segment,
    CASE
        WHEN segment = 'Corporate' THEN 'Business Client'
        WHEN segment = 'Small Business' THEN 'Growing Business'
        WHEN segment = 'Home Office' THEN 'Independent Professional'
        ELSE 'Retail Customer'
    END AS segment_label
FROM customers
ORDER BY customer_id;

SELECT
    order_id,
    customer_id,
    order_date,
    order_status
FROM orders
WHERE strftime('%Y-%m', order_date) = '2025-06'
ORDER BY order_date;
