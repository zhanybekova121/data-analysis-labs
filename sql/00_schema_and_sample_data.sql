-- Схема и тестовые данные интернет-магазина.
-- Нужны, чтобы запускать и проверять запросы из файлов 04-07.
-- Внешние ключи намеренно не заданы: в данных есть "осиротевшие" записи
-- (заказ без клиента, товар без категории, платёж без заказа),
-- на которых видна разница между INNER / LEFT / RIGHT / FULL OUTER JOIN.

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
	customer_id   INTEGER PRIMARY KEY,
	customer_name VARCHAR(100),
	city          VARCHAR(50),
	email         VARCHAR(100)
);

CREATE TABLE categories (
	category_id   INTEGER PRIMARY KEY,
	category_name VARCHAR(100)
);

CREATE TABLE products (
	product_id     INTEGER PRIMARY KEY,
	product_name   VARCHAR(100),
	category_id    INTEGER,
	price          NUMERIC(10, 2),
	stock_quantity INTEGER
);

CREATE TABLE orders (
	order_id    INTEGER PRIMARY KEY,
	customer_id INTEGER,
	order_date  DATE,
	status      VARCHAR(20),
	discount    NUMERIC(5, 2)
);

CREATE TABLE order_items (
	order_item_id INTEGER PRIMARY KEY,
	order_id      INTEGER,
	product_id    INTEGER,
	quantity      INTEGER,
	unit_price    NUMERIC(10, 2)
);

CREATE TABLE payments (
	payment_id     INTEGER PRIMARY KEY,
	order_id       INTEGER,
	payment_date   DATE,
	payment_method VARCHAR(20),
	payment_status VARCHAR(20),
	amount         NUMERIC(10, 2)
);

INSERT INTO customers VALUES
	(1, 'Aibek Usupov',    'Bishkek', 'aibek@mail.com'),
	(2, 'Begimai Asanova', 'Bishkek', 'begimai@mail.com'),
	(3, 'Chyngyz Ismailov','Osh',     'chyngyz@mail.com'),
	(4, 'Dinara Kasymova', 'Karakol', 'dinara@mail.com'),
	(5, 'Eldar Toktorov',  'Bishkek', 'eldar@mail.com'),
	(6, 'Fatima Alieva',   'Osh',     'fatima@mail.com'),   -- без заказов
	(7, 'Gulnara Sadykova','Karakol', 'gulnara@mail.com'),  -- без заказов
	(8, 'Hasan Orozov',    'Bishkek', 'hasan@mail.com');

INSERT INTO categories VALUES
	(1, 'Electronics'),
	(2, 'Clothing'),
	(3, 'Books'),
	(4, 'Home'),
	(5, 'Toys');                                            -- пустая категория

INSERT INTO products VALUES
	(1,  'Laptop',        1, 55000.00,  5),
	(2,  'Smartphone',    1, 32000.00, 12),
	(3,  'Headphones',    1,  2500.00, 18),
	(4,  'Jacket',        2,  4500.00, 15),
	(5,  'T-shirt',       2,   800.00, 60),
	(6,  'Novel',         3,   600.00, 40),
	(7,  'Textbook',      3,  1800.00, 10),
	(8,  'Lamp',          4,  1500.00, 19),
	(9,  'Vacuum',        4,  7000.00,  8),               -- ни разу не продавался
	(10, 'Gift card',  NULL,  1000.00, 100),              -- без категории
	(11, 'Desk',          4,  9000.00, 25),               -- ни разу не продавался
	(12, 'Backpack',      2,  3200.00,  7);

INSERT INTO orders VALUES
	(1,  1, '2024-11-20', 'completed',  0),
	(2,  1, '2025-01-15', 'completed',  5),
	(3,  2, '2025-02-10', 'completed', 10),
	(4,  2, '2025-03-05', 'shipped',    0),
	(5,  3, '2025-03-18', 'completed',  0),                -- клиент из Osh
	(6,  4, '2025-04-02', 'processing', 5),
	(7,  4, '2025-05-21', 'completed', 15),
	(8,  5, '2025-06-11', 'cancelled',  0),
	(9,  5, '2025-07-01', 'completed', 10),
	(10, 8, '2025-08-14', 'completed',  0),
	(11, 8, '2025-09-09', 'shipped',    5),
	(12, 1, '2025-10-03', 'completed',  0),
	(13, 99,'2025-10-20', 'completed',  0),                -- заказ без клиента
	(14, 2, '2025-11-05', 'processing', 0);                -- заказ без платежа

INSERT INTO order_items VALUES
	(1,  1,  3, 1,  2500.00),
	(2,  2,  1, 1, 55000.00),
	(3,  2,  5, 3,   800.00),
	(4,  3,  2, 1, 32000.00),
	(5,  4,  6, 2,   600.00),
	(6,  5,  4, 1,  4500.00),
	(7,  6,  8, 2,  1500.00),
	(8,  7,  7, 1,  1800.00),
	(9,  7, 12, 2,  3200.00),
	(10, 8,  5, 1,   800.00),
	(11, 9,  2, 1, 32000.00),
	(12, 9,  3, 4,  2500.00),
	(13, 10, 1, 1, 55000.00),
	(14, 11, 4, 2,  4500.00),
	(15, 12, 8, 1,  1500.00),
	(16, 12, 6, 3,   600.00),
	(17, 13, 10,1,  1000.00),
	(18, 14, 12,1,  3200.00),
	(19, 3,  999,1,   500.00);                              -- позиция с несуществующим товаром

INSERT INTO payments VALUES
	(1,  1,    '2024-11-21', 'card',   'Paid',     2500.00),
	(2,  2,    '2025-01-16', 'card',   'Paid',    58400.00),
	(3,  3,    '2025-02-11', 'online', 'Paid',    28800.00),
	(4,  4,    '2025-03-06', 'cash',   'Paid',     1200.00),
	(5,  5,    '2025-03-19', 'card',   'Paid',     4500.00),
	(6,  6,    '2025-04-03', 'online', 'Pending',  3000.00),
	(7,  7,    '2025-05-22', 'card',   'Paid',     6600.00),
	(8,  8,    '2025-06-12', 'online', 'Failed',    800.00),
	(9,  9,    '2025-07-02', 'online', 'Paid',    38700.00),
	(10, 10,   '2025-08-15', 'card',   'Paid',    55000.00),
	(11, 11,   '2025-09-10', 'cash',   'Paid',     9000.00),
	(12, 12,   '2025-10-04', 'card',   'Paid',     3300.00),
	(13, NULL, '2025-10-25', 'card',   'Paid',     1500.00);   -- платёж без заказа
