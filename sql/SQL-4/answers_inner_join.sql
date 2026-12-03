-- Практические задания: INNER JOIN
-- База данных: shop_joins (PostgreSQL)

-- Задание 1. Завершённые заказы клиентов, кроме Osh, начиная с 2025 года
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status,
    o.discount
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
  AND o.order_date >= DATE '2025-01-01'
  AND c.city <> 'Osh'
ORDER BY o.order_date DESC
LIMIT 5;

-- Задание 2. Успешные платежи клиентов (кроме cash) на сумму больше 1000
SELECT
    c.customer_name,
    o.order_id,
    p.payment_method,
    p.payment_status,
    p.amount,
    p.payment_date
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
INNER JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
  AND p.amount > 1000
  AND p.payment_method <> 'cash'
ORDER BY p.payment_date DESC;

-- Задание 3. Товары с категориями дороже 1000 и остатком меньше 20
SELECT
    p.product_name,
    c.category_name,
    p.price,
    p.stock_quantity
FROM products AS p
INNER JOIN categories AS c ON c.category_id = p.category_id
WHERE p.price > 1000
  AND p.stock_quantity < 20
ORDER BY p.price DESC;

-- Задание 4. Состав заказов начиная с 2025 года, количество больше 1
SELECT
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price
FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
INNER JOIN products AS p ON p.product_id = oi.product_id
WHERE o.order_date >= DATE '2025-01-01'
  AND oi.quantity > 1
ORDER BY o.order_id;

-- Задание 5. Клиенты с успешными платежами больше 5000 по завершённым заказам
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.status,
    p.payment_method,
    p.amount
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
INNER JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
  AND p.amount > 5000
  AND o.status = 'completed'
ORDER BY p.amount DESC;
