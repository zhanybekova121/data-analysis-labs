-- Практическое задание: FULL OUTER JOIN

----------- Задание 1. Полное сравнение клиентов и заказов -----------
SELECT
	c.customer_id,
	c.customer_name,
	c.city,
	o.order_id,
	o.order_date,
	o.status
FROM customers AS c
FULL OUTER JOIN orders AS o
	ON c.customer_id = o.customer_id
ORDER BY c.customer_name, o.order_date;


----------- Задание 2. Полное сравнение категорий и товаров -----------
SELECT
	c.category_id,
	c.category_name,
	p.product_id,
	p.product_name,
	p.price
FROM categories AS c
FULL OUTER JOIN products AS p
	ON c.category_id = p.category_id
ORDER BY c.category_name;


----------- Задание 3. Сравнение заказов и платежей -----------
SELECT
	o.order_id,
	o.order_date,
	o.status,
	p.payment_id,
	p.payment_date,
	p.payment_status,
	p.amount
FROM orders AS o
FULL OUTER JOIN payments AS p
	ON o.order_id = p.order_id
ORDER BY o.order_date;


----------- Задание 4. Поиск записей без соответствий -----------
SELECT
	c.customer_id,
	c.customer_name,
	o.order_id,
	o.order_date
FROM customers AS c
FULL OUTER JOIN orders AS o
	ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
	OR c.customer_id IS NULL;


----------- Задание 5. Полное сравнение товаров и продаж -----------
SELECT
	p.product_id,
	p.product_name,
	oi.order_item_id,
	oi.order_id,
	oi.quantity,
	oi.unit_price
FROM products AS p
FULL OUTER JOIN order_items AS oi
	ON p.product_id = oi.product_id
ORDER BY p.product_name;


----------- Задание 6. Статистика товаров по категориям -----------
SELECT
	c.category_name,
	COUNT(p.product_id) AS total_products
FROM categories AS c
FULL OUTER JOIN products AS p
	ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;


----------- Задание 7. Проверка активности клиентов -----------
SELECT
	c.customer_name,
	o.order_id,
	o.status,
	CASE
		WHEN o.order_id IS NULL THEN 'No orders'
		ELSE 'Has orders'
	END AS customer_activity
FROM customers AS c
FULL OUTER JOIN orders AS o
	ON c.customer_id = o.customer_id
ORDER BY c.customer_name, o.order_id;


----------- Контрольные вопросы -----------
-- 1. Чем FULL OUTER JOIN отличается от LEFT JOIN?
--    LEFT JOIN сохраняет все строки только левой таблицы, FULL OUTER JOIN -
--    обеих. Строки правой таблицы без пары в LEFT JOIN теряются.
--
-- 2. Чем FULL OUTER JOIN отличается от RIGHT JOIN?
--    RIGHT JOIN сохраняет только правую таблицу, FULL OUTER JOIN - обе.
--
-- 3. Какие строки сохраняются, если соответствий нет ни с одной стороны?
--    Все. Строка левой таблицы без пары идёт с NULL в столбцах правой, строка
--    правой без пары - с NULL в столбцах левой.
--
-- 4. Почему в результате могут появиться NULL одновременно в разных столбцах?
--    Потому что "пустой" может оказаться любая из сторон: у клиента без
--    заказов NULL в столбцах orders, у заказа без клиента - NULL в столбцах
--    customers. В одном результате встречаются обе ситуации.
--
-- 5. Как найти записи, которые есть только в одной таблице?
--    FULL OUTER JOIN + WHERE левый_ключ IS NULL OR правый_ключ IS NULL
--    (см. задание 4).
--
-- 6. Можно ли использовать FULL OUTER JOIN для проверки качества данных?
--    Да. Он сразу показывает "осиротевшие" записи с обеих сторон: клиентов
--    без заказов, заказы без клиента, товары без категории, платежи без заказа.
