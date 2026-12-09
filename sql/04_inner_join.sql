-- Практические задания: INNER JOIN

----------- Задание 1. Анализ заказов клиентов -----------
SELECT
	c.customer_name,
	c.city,
	o.order_id,
	o.order_date,
	o.status,
	o.discount
FROM customers AS c
INNER JOIN orders AS o
	ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
	AND o.order_date >= '2025-01-01'
	AND c.city <> 'Osh'
ORDER BY o.order_date DESC
LIMIT 5;


----------- Задание 2. Анализ платежей клиентов -----------
SELECT
	c.customer_name,
	o.order_id,
	p.payment_method,
	p.payment_status,
	p.amount,
	p.payment_date
FROM customers AS c
INNER JOIN orders AS o
	ON c.customer_id = o.customer_id
INNER JOIN payments AS p
	ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
	AND p.amount > 1000
	AND p.payment_method <> 'cash'
ORDER BY p.payment_date DESC;


----------- Задание 3. Анализ товаров и категорий -----------
SELECT
	p.product_name,
	c.category_name,
	p.price,
	p.stock_quantity
FROM products AS p
INNER JOIN categories AS c
	ON p.category_id = c.category_id
WHERE p.price > 1000
	AND p.stock_quantity < 20
ORDER BY p.price DESC;


----------- Задание 4. Анализ состава заказов -----------
SELECT
	o.order_id,
	o.order_date,
	p.product_name,
	oi.quantity,
	oi.unit_price
FROM orders AS o
INNER JOIN order_items AS oi
	ON o.order_id = oi.order_id
INNER JOIN products AS p
	ON oi.product_id = p.product_id
WHERE o.order_date >= '2025-01-01'
	AND oi.quantity > 1
ORDER BY o.order_id;


----------- Задание 5. Анализ заказов клиентов с платежами -----------
SELECT
	c.customer_name,
	c.city,
	o.order_id,
	o.status,
	p.payment_method,
	p.amount
FROM customers AS c
INNER JOIN orders AS o
	ON c.customer_id = o.customer_id
INNER JOIN payments AS p
	ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
	AND p.amount > 5000
	AND o.status = 'completed'
ORDER BY p.amount DESC;


----------- Контрольные вопросы -----------
-- 1. Для чего нужен INNER JOIN?
--    Он объединяет строки двух таблиц и оставляет только те, для которых
--    нашлось совпадение по условию ON. Строки без пары в результат не попадают.
--
-- 2. Какую роль выполняет ON?
--    ON задаёт правило, по которому строки одной таблицы сопоставляются со
--    строками другой (обычно первичный ключ = внешний ключ).
--
-- 3. Почему для соединения клиентов и заказов мы используем customer_id?
--    customer_id - первичный ключ в customers и внешний ключ в orders. Это
--    уникальный идентификатор, по нему заказ однозначно привязан к клиенту
--    (имя или город могут повторяться у разных клиентов).
--
-- 4. Что произойдёт, если у клиента нет ни одного заказа?
--    При INNER JOIN такой клиент не попадёт в результат, потому что для него
--    нет совпадающей строки в orders. Чтобы его сохранить, нужен LEFT JOIN.
--
-- 5. Можно ли соединить три или больше таблиц?
--    Да. JOIN-ы подключаются друг за другом, каждый со своим ON
--    (см. задания 2, 4 и 5: customers -> orders -> payments).
--
-- 6. Чем ON отличается от WHERE?
--    ON определяет, как соединяются строки; WHERE фильтрует уже получившийся
--    результат. Для INNER JOIN условие в ON и в WHERE даёт одинаковый итог,
--    но для внешних (LEFT/RIGHT/FULL) JOIN разница принципиальна: условие в
--    WHERE может убрать строки с NULL и превратить внешний JOIN во внутренний.
