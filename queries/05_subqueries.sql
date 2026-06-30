SELECT
    customer_id,
    customer_name,
    total_spend
FROM (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        ROUND(SUM(pay.payment_amount), 2) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN payments pay ON o.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY c.customer_id, customer_name
)
WHERE total_spend > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(pay.payment_amount) AS customer_total
        FROM orders o
        JOIN payments pay ON o.order_id = pay.order_id
        WHERE pay.payment_status = 'Successful'
        GROUP BY o.customer_id
    )
)
ORDER BY total_spend DESC;

SELECT
    product_id,
    product_name,
    unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

SELECT
    order_id,
    order_total
FROM (
    SELECT
        order_id,
        ROUND(SUM(quantity * unit_price), 2) AS order_total
    FROM order_items
    GROUP BY order_id
)
WHERE order_total > (
    SELECT AVG(order_total)
    FROM (
        SELECT SUM(quantity * unit_price) AS order_total
        FROM order_items
        GROUP BY order_id
    )
)
ORDER BY order_total DESC;

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id IN (
    SELECT DISTINCT customer_id
    FROM orders
    WHERE order_status = 'Completed'
)
ORDER BY customer_id;

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id
    FROM orders
)
ORDER BY customer_id;

SELECT
    category,
    revenue
FROM (
    SELECT
        p.category,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN payments pay ON oi.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY p.category
)
WHERE revenue > (
    SELECT AVG(revenue)
    FROM (
        SELECT SUM(oi.quantity * oi.unit_price) AS revenue
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        JOIN payments pay ON oi.order_id = pay.order_id
        WHERE pay.payment_status = 'Successful'
        GROUP BY p.category
    )
)
ORDER BY revenue DESC;

SELECT
    product_id,
    product_name,
    revenue
FROM (
    SELECT
        p.product_id,
        p.product_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN payments pay ON oi.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY p.product_id, p.product_name
)
WHERE revenue > (
    SELECT AVG(revenue)
    FROM (
        SELECT SUM(oi.quantity * oi.unit_price) AS revenue
        FROM order_items oi
        JOIN payments pay ON oi.order_id = pay.order_id
        WHERE pay.payment_status = 'Successful'
        GROUP BY oi.product_id
    )
)
ORDER BY revenue DESC;

SELECT
    order_id,
    product_count
FROM (
    SELECT
        order_id,
        COUNT(DISTINCT product_id) AS product_count
    FROM order_items
    GROUP BY order_id
)
WHERE product_count > 1
ORDER BY order_id;

SELECT
    customer_id,
    customer_name,
    categories_purchased
FROM (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        COUNT(DISTINCT p.category) AS categories_purchased
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN payments pay ON o.order_id = pay.order_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY c.customer_id, customer_name
)
WHERE categories_purchased > 1
ORDER BY categories_purchased DESC, customer_name;

SELECT
    city,
    revenue
FROM (
    SELECT
        c.city,
        ROUND(SUM(pay.payment_amount), 2) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN payments pay ON o.order_id = pay.order_id
    WHERE pay.payment_status = 'Successful'
    GROUP BY c.city
)
WHERE revenue > (
    SELECT AVG(revenue)
    FROM (
        SELECT SUM(pay.payment_amount) AS revenue
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN payments pay ON o.order_id = pay.order_id
        WHERE pay.payment_status = 'Successful'
        GROUP BY c.city
    )
)
ORDER BY revenue DESC;
