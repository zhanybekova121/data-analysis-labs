# Вариант 04. Data Dictionary

Описаны все столбцы 8 таблиц. `Sales_2025` и `Sales_2026` имеют одинаковые столбцы и описаны один раз как `Sales`. Типы указаны после очистки.

| Таблица | Поле | Описание | Тип после очистки | Ключ | Пример значения |
|---|---|---|---|---|---|
| `Pharmacies` | `pharmacy_id` | Идентификатор аптеки | Text | PK | PH-0001 |
| `Pharmacies` | `pharmacy_name` | Название аптеки | Text | | Pharmacy 1 |
| `Pharmacies` | `city` | Город, где находится аптека | Text | | Almaty |
| `Pharmacies` | `region` | Регион аптеки (East, West, North, South) | Text | | East |
| `Categories` | `category_id` | Идентификатор категории товаров | Text | PK | CAT-0001 |
| `Categories` | `category_name` | Название категории | Text | | Category 1 |
| `Products` | `product_id` | Идентификатор товара | Text | PK | PRD-0001 |
| `Products` | `product_name` | Название товара | Text | | Product 1 |
| `Products` | `category_id` | Категория товара | Text | FK → `Categories` | CAT-0003 |
| `Products` | `unit_price` | Продажная цена единицы товара | Decimal Number | | 60.85 |
| `Products` | `unit_cost` | Себестоимость единицы товара | Decimal Number | | 46.21 |
| `Products` | `requires_prescription` | Нужен ли рецепт для продажи | True/False | | False |
| `Sales` | `sale_id` | Идентификатор чека | Text | PK | SALE-0002 |
| `Sales` | `pharmacy_id` | Аптека, в которой произведена продажа | Text | FK → `Pharmacies` | PH-0010 |
| `Sales` | `sale_date` | Дата продажи (основная дата проекта) | Date | | 2025-01-04 |
| `Sales` | `customer_type` | Тип покупателя: Insurance, Loyalty, Regular | Text | | Loyalty |
| `Sale_Items` | `sale_item_id` | Идентификатор позиции чека | Text | PK | SI-0001 |
| `Sale_Items` | `sale_id` | Чек, к которому относится позиция | Text | FK → `Sales` | SALE-0923 |
| `Sale_Items` | `product_id` | Проданный товар | Text | FK → `Products` | PRD-0078 |
| `Sale_Items` | `quantity` | Количество единиц в позиции (1–5) | Whole Number | | 4 |
| `Sale_Items` | `unit_price` | Цена единицы в момент продажи | Decimal Number | | 26.32 |
| `Sale_Items` | `line_total` | Сумма позиции: quantity × unit_price | Decimal Number | | 105.28 |
| `Prescriptions` | `prescription_id` | Идентификатор рецепта | Text | PK | PR-0001 |
| `Prescriptions` | `sale_id` | Чек, по которому продано по рецепту (не больше одного рецепта на чек) | Text | FK → `Sales` | SALE-0682 |
| `Prescriptions` | `doctor_name` | Врач, выписавший рецепт | Text | | Doctor 1 |
| `Prescriptions` | `prescription_date` | Дата рецепта | Date | | 2025-12-06 |
| `Inventory` | `inventory_id` | Идентификатор записи остатка | Text | PK | INV-0001 |
| `Inventory` | `pharmacy_id` | Аптека, где лежит товар | Text | FK → `Pharmacies` | PH-0008 |
| `Inventory` | `product_id` | Товар на складе | Text | FK → `Products` | PRD-0173 |
| `Inventory` | `stock_quantity` | Текущий остаток товара в аптеке | Whole Number | | 153 |
| `Inventory` | `reorder_level` | Порог дозаказа: ниже нужно заказывать | Whole Number | | 47 |
| `Calendar` | `date` | Дата календаря (2025–2026, ключ для связи с `Sales[sale_date]`) | Date | PK | 2025-01-01 |
| `Calendar` | `year` | Год | Whole Number | | 2025 |
| `Calendar` | `quarter` | Квартал | Text | | Q1 |
| `Calendar` | `month_number` | Номер месяца (для сортировки названий) | Whole Number | | 1 |
| `Calendar` | `month_name` | Название месяца | Text | | Jan |
| `Calendar` | `week_number` | Номер недели года | Whole Number | | 1 |
| `Calendar` | `day_name` | День недели | Text | | Wed |
| `Calendar` | `is_weekend` | Признак выходного дня | True/False | | False |
