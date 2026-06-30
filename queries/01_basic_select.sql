SELECT *
FROM customers;

SELECT
    customer_id,
    first_name || ' ' || last_name AS full_name
FROM customers;

SELECT
    product_name,
    unit_price AS selling_price,
    cost_price,
    unit_price - cost_price AS profit_per_unit
FROM products;

SELECT DISTINCT city
FROM customers
ORDER BY city;

SELECT DISTINCT category
FROM products
ORDER BY category;

SELECT
    product_id,
    product_name,
    category,
    unit_price
FROM products
ORDER BY unit_price DESC, product_name;

SELECT
    customer_id,
    first_name,
    last_name,
    signup_date
FROM customers
ORDER BY signup_date ASC, customer_id;

SELECT
    order_id AS order_number,
    customer_id AS customer_number,
    order_date AS placed_on,
    order_status AS status,
    delivery_city AS ship_to_city
FROM orders
ORDER BY order_date, order_id;
