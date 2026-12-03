-- Практическое задание: RIGHT JOIN
-- База данных: shop_joins (PostgreSQL)

-- Задание 1. Все заказы и данные клиентов
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status,
    o.discount
FROM customers AS c
RIGHT JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

-- Задание 2. Все успешные платежи и данные заказов
SELECT
    p.payment_id,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    p.amount,
    o.order_id,
    o.order_date,
    o.status
FROM orders AS o
RIGHT JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;

-- Задание 3. Все товары дороже 1000 и их категории
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price,
    p.stock_quantity
FROM categories AS c
RIGHT JOIN products AS p ON p.category_id = c.category_id
WHERE p.price > 1000
ORDER BY p.price DESC;

-- Задание 4. Все категории и количество товаров
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM products AS p
RIGHT JOIN categories AS c ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;

-- Задание 5. Все товары и информация о продажах
SELECT
    p.product_name,
    p.price,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM order_items AS oi
RIGHT JOIN products AS p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_sales DESC;

-- Задание 6. Все клиенты и количество завершённых заказов
SELECT
    c.customer_name,
    c.city,
    COUNT(CASE WHEN o.status = 'completed' THEN 1 END) AS completed_orders
FROM orders AS o
RIGHT JOIN customers AS c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY completed_orders;

-- Задание 7. Все успешные платежи и данные клиентов
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    p.payment_id,
    p.payment_method,
    p.payment_status,
    p.amount
FROM customers AS c
RIGHT JOIN orders AS o ON o.customer_id = c.customer_id
RIGHT JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;
