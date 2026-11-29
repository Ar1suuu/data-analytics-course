-- Практическая работа № 2. SQL: выборка и фильтрация данных
--sqlite3 -header -column shop.db < answers.sql
-- Задание 1: Операторы сравнения
SELECT name, price, stock_quantity
FROM products
WHERE price > 2000
  AND price != 2500;

-- Задание 2: Логический оператор AND
SELECT name, city, email
FROM customers
WHERE city = 'Bishkek'
  AND email LIKE '%gmail.com';

-- Задание 3: Логический оператор OR
SELECT order_id, status, total_amount
FROM orders
WHERE status = 'completed'
   OR status = 'cancelled';

-- Задание 4: Оператор BETWEEN
SELECT name, price
FROM products
WHERE price BETWEEN 1000 AND 10000;

-- Задание 5: Оператор IN
SELECT name, city
FROM customers
WHERE city IN ('Bishkek', 'Osh', 'Naryn');

-- Задание 6: Оператор NOT IN
SELECT order_id, status, total_amount
FROM orders
WHERE status NOT IN ('completed', 'cancelled');

-- Задание 7: Оператор LIKE
SELECT name, price
FROM products
WHERE name LIKE '%SQL%'
   OR name LIKE '%Book%';

-- Задание 8: Оператор DISTINCT
SELECT DISTINCT city
FROM customers
ORDER BY city;

-- Задание 9: ORDER BY и LIMIT
SELECT name, price, stock_quantity
FROM products
ORDER BY price DESC
LIMIT 5;

-- Задание 10: Комплексное задание
SELECT order_id, total_amount, status
FROM orders
WHERE (total_amount >= 5000 AND total_amount <= 20000
       AND status IN ('completed', 'pending'))
   OR (total_amount < 4000
       AND status = 'processing')
ORDER BY total_amount DESC;
