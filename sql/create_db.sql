-- Учебная база данных для практической работы № 2

BEGIN TRANSACTION;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    city        TEXT NOT NULL,
    email       TEXT NOT NULL
);

CREATE TABLE products (
    product_id     INTEGER PRIMARY KEY,
    name           TEXT NOT NULL,
    price          INTEGER NOT NULL,
    stock_quantity INTEGER NOT NULL
);

CREATE TABLE orders (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER NOT NULL,
    order_date   TEXT NOT NULL,
    status       TEXT NOT NULL,
    total_amount INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

INSERT INTO customers VALUES (1, 'Aibek Asanov', 'Bishkek', 'aibek.asanov@gmail.com');
INSERT INTO customers VALUES (2, 'Meerim Toktogulova', 'Bishkek', 'meerim.toktogulova@gmail.com');
INSERT INTO customers VALUES (3, 'Nurlan Abdyldaev', 'Osh', 'nurlan.abdyldaev@mail.ru');
INSERT INTO customers VALUES (4, 'Aigerim Sadykova', 'Bishkek', 'aigerim.sadykova@yahoo.com');
INSERT INTO customers VALUES (5, 'Bakyt Zhaparov', 'Naryn', 'bakyt.zhaparov@gmail.com');
INSERT INTO customers VALUES (6, 'Cholpon Osmonova', 'Karakol', 'cholpon.osmonova@gmail.com');
INSERT INTO customers VALUES (7, 'Daniyar Bekov', 'Osh', 'daniyar.bekov@gmail.com');
INSERT INTO customers VALUES (8, 'Elina Kadyrova', 'Bishkek', 'elina.kadyrova@gmail.com');
INSERT INTO customers VALUES (9, 'Farid Mamytov', 'Jalal-Abad', 'farid.mamytov@mail.ru');
INSERT INTO customers VALUES (10, 'Gulnara Isaeva', 'Naryn', 'gulnara.isaeva@mail.ru');
INSERT INTO customers VALUES (11, 'Azamat Kydyrov', 'Bishkek', 'azamat.kydyrov@inbox.com');
INSERT INTO customers VALUES (12, 'Saltanat Abdieva', 'Talas', 'saltanat.abdieva@gmail.com');

INSERT INTO products VALUES (1, 'SQL Fundamentals Book', 2500, 12);
INSERT INTO products VALUES (2, 'Advanced SQL Queries', 3200, 8);
INSERT INTO products VALUES (3, 'Python Crash Course Book', 1800, 20);
INSERT INTO products VALUES (4, 'Data Science Handbook', 4500, 5);
INSERT INTO products VALUES (5, 'Learn SQL in 30 Days', 2200, 15);
INSERT INTO products VALUES (6, 'Notebook Pro 14', 65000, 3);
INSERT INTO products VALUES (7, 'Wireless Mouse', 1200, 40);
INSERT INTO products VALUES (8, 'Mechanical Keyboard', 3500, 18);
INSERT INTO products VALUES (9, 'USB-C Hub', 2500, 25);
INSERT INTO products VALUES (10, 'Monitor 27 inch', 18000, 7);
INSERT INTO products VALUES (11, 'Web Development Book', 2900, 10);
INSERT INTO products VALUES (12, 'External SSD 1TB', 8900, 9);
INSERT INTO products VALUES (13, 'Laptop Stand', 950, 30);
INSERT INTO products VALUES (14, 'Noise Cancelling Headphones', 12000, 6);
INSERT INTO products VALUES (15, 'SQL Practice Workbook', 1500, 22);

INSERT INTO orders VALUES (1, 1, '2024-01-05', 'completed', 12500);
INSERT INTO orders VALUES (2, 2, '2024-01-08', 'pending', 3200);
INSERT INTO orders VALUES (3, 3, '2024-01-12', 'cancelled', 4500);
INSERT INTO orders VALUES (4, 4, '2024-01-15', 'processing', 3500);
INSERT INTO orders VALUES (5, 5, '2024-01-18', 'completed', 18000);
INSERT INTO orders VALUES (6, 6, '2024-01-21', 'shipped', 2200);
INSERT INTO orders VALUES (7, 7, '2024-01-25', 'completed', 8900);
INSERT INTO orders VALUES (8, 8, '2024-02-02', 'cancelled', 1200);
INSERT INTO orders VALUES (9, 9, '2024-02-06', 'pending', 65000);
INSERT INTO orders VALUES (10, 10, '2024-02-10', 'processing', 2900);
INSERT INTO orders VALUES (11, 11, '2024-02-14', 'completed', 2500);
INSERT INTO orders VALUES (12, 12, '2024-02-18', 'shipped', 1500);
INSERT INTO orders VALUES (13, 1, '2024-02-22', 'completed', 5000);
INSERT INTO orders VALUES (14, 2, '2024-02-26', 'pending', 20000);
INSERT INTO orders VALUES (15, 3, '2024-03-01', 'processing', 3999);
INSERT INTO orders VALUES (16, 4, '2024-03-05', 'completed', 4000);
INSERT INTO orders VALUES (17, 5, '2024-03-09', 'cancelled', 950);
INSERT INTO orders VALUES (18, 6, '2024-03-13', 'pending', 7500);

COMMIT;
