-- Демонстрационные строки для заданий по JOIN.
-- Выполнять в отдельной учебной базе shop_joins,
-- чтобы не менять основную базу shop.

-- Клиент без заказов
INSERT INTO customers (customer_id, customer_name, city, email, registration_date)
VALUES (11, 'Olga Ivanova', 'Bishkek', 'olga@example.com', '2026-01-15')
ON CONFLICT (customer_id) DO NOTHING;

-- Категория без товаров
INSERT INTO categories (category_id, category_name, description)
VALUES (6, 'Garden', 'Garden and outdoor products')
ON CONFLICT (category_id) DO NOTHING;

-- Заказ без платежа
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, status, discount)
VALUES (21, 1, 5, '2026-07-01', 1, 'processing', 0)
ON CONFLICT (order_id) DO NOTHING;

-- Синхронизация счётчиков identity после вставки явных ID
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'),
              (SELECT MAX(customer_id) FROM customers));
SELECT setval(pg_get_serial_sequence('categories', 'category_id'),
              (SELECT MAX(category_id) FROM categories));
SELECT setval(pg_get_serial_sequence('orders', 'order_id'),
              (SELECT MAX(order_id) FROM orders));
