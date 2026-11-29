-- СРС: CASE WHEN
-- База данных: shop (PostgreSQL)

-- Задание 1. Товары по ценовым категориям
SELECT
    CASE
        WHEN price < 2000 THEN 'Low'
        WHEN price BETWEEN 2000 AND 5000 THEN 'Medium'
        ELSE 'High'
    END AS price_category,
    COUNT(*) AS product_count
FROM products
GROUP BY price_category
ORDER BY MIN(price);

-- Задание 2. Заказы по размеру скидки
SELECT
    CASE
        WHEN discount = 0 THEN 'No discount'
        WHEN discount > 0 AND discount <= 10 THEN 'Low discount'
        ELSE 'High discount'
    END AS discount_category,
    COUNT(*) AS order_count,
    ROUND(AVG(discount), 2) AS avg_discount,
    MAX(discount) AS max_discount
FROM orders
GROUP BY discount_category
ORDER BY MIN(discount);

-- Задание 3. Статусы заказов
SELECT
    CASE
        WHEN status IN ('completed', 'shipped') THEN 'Successful'
        WHEN status = 'processing' THEN 'In Progress'
        WHEN status = 'cancelled' THEN 'Cancelled'
    END AS order_group,
    COUNT(*) AS order_count,
    ROUND(AVG(discount), 2) AS avg_discount
FROM orders
GROUP BY order_group
ORDER BY order_count DESC;

-- Задание 4. Товары по ценовым сегментам
SELECT
    CASE
        WHEN price < 1500 THEN 'Budget'
        WHEN price BETWEEN 1500 AND 7000 THEN 'Standard'
        ELSE 'Premium'
    END AS price_segment,
    COUNT(*) AS product_count,
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM products
GROUP BY price_segment
ORDER BY MIN(price);

-- Задание 5. Выручка по ценовым категориям
SELECT
    CASE
        WHEN p.price < 2000 THEN 'Budget'
        WHEN p.price BETWEEN 2000 AND 6000 THEN 'Medium'
        ELSE 'Premium'
    END AS price_category,
    SUM(oi.quantity) AS total_units,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(AVG(oi.unit_price), 2) AS avg_sale_price
FROM order_items AS oi
INNER JOIN products AS p ON p.product_id = oi.product_id
GROUP BY price_category
ORDER BY total_revenue DESC;

-- Задание 6. Заказы по скидке и статусу
SELECT
    CASE
        WHEN discount = 0 THEN 'No discount'
        ELSE 'With discount'
    END AS discount_category,
    status,
    COUNT(*) AS order_count,
    ROUND(AVG(discount), 2) AS avg_discount
FROM orders
GROUP BY discount_category, status
ORDER BY discount_category, status;

-- Задание 7. Продажи по категориям товаров
SELECT
    c.category_name,
    CASE
        WHEN p.price < 2000 THEN 'Budget'
        WHEN p.price BETWEEN 2000 AND 7000 THEN 'Standard'
        ELSE 'Premium'
    END AS price_segment,
    SUM(oi.quantity) AS total_units,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(AVG(oi.unit_price), 2) AS avg_sale_price
FROM order_items AS oi
INNER JOIN products AS p ON p.product_id = oi.product_id
INNER JOIN categories AS c ON c.category_id = p.category_id
GROUP BY c.category_name, price_segment
ORDER BY total_revenue DESC;
