-- Практическое задание: LEFT JOIN

----------- Задание 1. Полный список клиентов и их заказов -----------
SELECT
	c.customer_name,
	c.city,
	o.order_id,
	o.order_date,
	o.status
FROM customers AS c
LEFT JOIN orders AS o
	ON c.customer_id = o.customer_id
ORDER BY c.customer_name ASC, o.order_date DESC;


----------- Задание 2. Поиск клиентов без заказов -----------
SELECT
	c.customer_id,
	c.customer_name,
	c.city,
	c.email
FROM customers AS c
LEFT JOIN orders AS o
	ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_name;


----------- Задание 3. Все категории и количество товаров -----------
SELECT
	c.category_name,
	COUNT(p.product_id) AS total_products
FROM categories AS c
LEFT JOIN products AS p
	ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;


----------- Задание 4. Все заказы и их платежи -----------
SELECT
	o.order_id,
	o.order_date,
	o.status,
	p.payment_id,
	p.payment_method,
	p.payment_status,
	p.amount
FROM orders AS o
LEFT JOIN payments AS p
	ON o.order_id = p.order_id
ORDER BY o.order_date DESC;


----------- Задание 5. Поиск товаров без заказов -----------
SELECT
	p.product_id,
	p.product_name,
	p.category_id,
	p.price
FROM products AS p
LEFT JOIN order_items AS oi
	ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.price DESC;


----------- Задание 6. Анализ активности всех клиентов -----------
SELECT
	c.customer_name,
	c.city,
	COUNT(o.order_id) AS total_orders,
	ROUND(AVG(o.discount), 2) AS average_discount
FROM customers AS c
LEFT JOIN orders AS o
	ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_orders DESC;


----------- Задание 7. Анализ всех товаров и их продаж -----------
SELECT
	p.product_name,
	p.price,
	COALESCE(SUM(oi.quantity), 0) AS total_quantity,
	COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM products AS p
LEFT JOIN order_items AS oi
	ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_sales DESC;
