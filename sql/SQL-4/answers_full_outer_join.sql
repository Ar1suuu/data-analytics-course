-- Практическое задание: FULL OUTER JOIN
-- База данных: shop_joins (PostgreSQL)

-- Задание 1. Полное сравнение клиентов и заказов
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
FULL OUTER JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_name, o.order_date;

-- Задание 2. Полное сравнение категорий и товаров
SELECT
    c.category_id,
    c.category_name,
    p.product_id,
    p.product_name,
    p.price
FROM categories AS c
FULL OUTER JOIN products AS p ON p.category_id = c.category_id
ORDER BY c.category_name;

-- Задание 3. Сравнение заказов и платежей
SELECT
    o.order_id,
    o.order_date,
    o.status,
    p.payment_id,
    p.payment_date,
    p.payment_status,
    p.amount
FROM orders AS o
FULL OUTER JOIN payments AS p ON p.order_id = o.order_id
ORDER BY o.order_date;

-- Задание 4. Клиенты без заказов и заказы без клиентов
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date
FROM customers AS c
FULL OUTER JOIN orders AS o ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL
   OR o.order_id IS NULL
ORDER BY c.customer_id, o.order_id;

-- Задание 5. Полное сравнение товаров и позиций заказов
SELECT
    p.product_id,
    p.product_name,
    oi.order_item_id,
    oi.order_id,
    oi.quantity,
    oi.unit_price
FROM products AS p
FULL OUTER JOIN order_items AS oi ON oi.product_id = p.product_id
ORDER BY p.product_name;

-- Задание 6. Статистика товаров по категориям
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories AS c
FULL OUTER JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products;

-- Задание 7. Активность клиентов
SELECT
    c.customer_name,
    o.order_id,
    o.status,
    CASE
        WHEN o.order_id IS NULL THEN 'No orders'
        ELSE 'Has orders'
    END AS customer_activity
FROM customers AS c
FULL OUTER JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_name, o.order_id;
