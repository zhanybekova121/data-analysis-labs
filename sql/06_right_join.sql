-- Практическое задание: RIGHT JOIN

----------- Задание 1. Все заказы и данные клиентов -----------
SELECT
	c.customer_name,
	c.city,
	o.order_id,
	o.order_date,
	o.status,
	o.discount
FROM customers AS c
RIGHT JOIN orders AS o
	ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;


----------- Задание 2. Все платежи и данные заказов -----------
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
RIGHT JOIN payments AS p
	ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;


----------- Задание 3. Все товары и информация об их категориях -----------
SELECT
	p.product_id,
	p.product_name,
	c.category_name,
	p.price,
	p.stock_quantity
FROM categories AS c
RIGHT JOIN products AS p
	ON c.category_id = p.category_id
WHERE p.price > 1000
ORDER BY p.price DESC;


----------- Задание 4. Все категории и количество товаров -----------
SELECT
	c.category_name,
	COUNT(p.product_id) AS total_products
FROM products AS p
RIGHT JOIN categories AS c
	ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;


----------- Задание 5. Все товары и информация о продажах -----------
SELECT
	p.product_name,
	p.price,
	COALESCE(SUM(oi.quantity), 0) AS total_quantity,
	COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM order_items AS oi
RIGHT JOIN products AS p
	ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_sales DESC;


----------- Задание 6. Все клиенты и количество завершённых заказов -----------
-- Условие status = 'completed' стоит в ON, а не в WHERE: иначе клиенты
-- без завершённых заказов были бы отфильтрованы и пропали из результата.
SELECT
	c.customer_name,
	c.city,
	COUNT(o.order_id) AS completed_orders
FROM orders AS o
RIGHT JOIN customers AS c
	ON o.customer_id = c.customer_id
	AND o.status = 'completed'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY completed_orders DESC;


----------- Задание 7. Все платежи и информация о клиентах -----------
SELECT
	c.customer_name,
	c.city,
	o.order_id,
	p.payment_id,
	p.payment_method,
	p.payment_status,
	p.amount
FROM customers AS c
RIGHT JOIN orders AS o
	ON c.customer_id = o.customer_id
RIGHT JOIN payments AS p
	ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;

-- Альтернатива через LEFT JOIN (тот же результат): таблицы меняются местами.
-- SELECT
-- 	c.customer_name, c.city, o.order_id,
-- 	p.payment_id, p.payment_method, p.payment_status, p.amount
-- FROM payments AS p
-- LEFT JOIN orders AS o
-- 	ON p.order_id = o.order_id
-- LEFT JOIN customers AS c
-- 	ON o.customer_id = c.customer_id
-- WHERE p.payment_status = 'Paid'
-- ORDER BY p.amount DESC;


----------- Контрольные вопросы -----------
-- 1. Какую таблицу сохраняет RIGHT JOIN?
--    Правую, то есть ту, что указана после слова JOIN. Все её строки попадут
--    в результат, даже если в левой таблице нет совпадений.
--
-- 2. Чем RIGHT JOIN отличается от LEFT JOIN?
--    Только тем, какая таблица сохраняется полностью: у LEFT JOIN - левая,
--    у RIGHT JOIN - правая.
--
-- 3. Где появится NULL, если соответствия не найдены?
--    В столбцах левой таблицы: для строк правой таблицы без пары все поля
--    левой таблицы будут NULL.
--
-- 4. Как найти категории без товаров через RIGHT JOIN?
--    SELECT c.category_name
--    FROM products AS p
--    RIGHT JOIN categories AS c ON p.category_id = c.category_id
--    WHERE p.product_id IS NULL;
--
-- 5. Можно ли переписать RIGHT JOIN через LEFT JOIN?
--    Да: достаточно поменять таблицы местами. A RIGHT JOIN B эквивалентно
--    B LEFT JOIN A. Поэтому на практике чаще пишут LEFT JOIN.
--
-- 6. Почему COUNT(products.product_id) лучше, чем COUNT(*), когда нужно
--    посчитать товары?
--    COUNT(*) считает все строки, в том числе строку категории без товаров
--    (с NULL вместо товара), и выдаст 1 вместо 0. COUNT(products.product_id)
--    не учитывает NULL, поэтому для пустой категории вернёт 0.
--
-- 7. Можно ли соединять три и более таблиц через RIGHT JOIN?
--    Да, JOIN-ы выполняются последовательно (см. задание 7). Сохраняется
--    правая таблица каждого очередного соединения.
