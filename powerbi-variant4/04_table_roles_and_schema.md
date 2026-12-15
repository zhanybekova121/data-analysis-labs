# Вариант 04. Data Modeling: роли таблиц и схема

## Роли таблиц

| Таблица | Роль | Одна строка это | PK | FK |
|---|---|---|---|---|
| `Pharmacies` | Dimension | одна аптека | `pharmacy_id` | – |
| `Categories` | Dimension | одна категория товаров | `category_id` | – |
| `Products` | Dimension | один товар | `product_id` | `category_id` |
| `Calendar` | Dimension | один календарный день | `date` | – |
| `Sales` | Fact | один чек (продажа) | `sale_id` | `pharmacy_id`, `sale_date` (связь с `Calendar[date]`) |
| `Sale_Items` | Fact | одна строка чека (товар в чеке) | `sale_item_id` | `sale_id`, `product_id` |
| `Prescriptions` | Fact | один рецепт | `prescription_id` | `sale_id` |
| `Inventory` | Fact | одна запись об остатке товара в аптеке | `inventory_id` | `pharmacy_id`, `product_id` |

`Sales` хранит заголовок чека (аптека, дата, тип клиента), а суммы и количество лежат в `Sale_Items`. Обе таблицы описывают событие продажи, поэтому обе отнесены к Fact.

## Схема

Получилась **снежинка** (звезда с одной цепочкой справочников): справочник `Categories` связан не с таблицей событий, а с другим справочником `Products`, который уже связан с `Sale_Items` и `Inventory`. Остальные справочники (`Pharmacies`, `Calendar`, `Products`) подключены к таблицам событий напрямую.

Цепочка: `Categories` → `Products` → `Sale_Items` / `Inventory`.

## Дополнительные настройки модели

- `Calendar` помечена как таблица дат (Mark as date table, столбец `date`).
- Для `Calendar[month_name]` включена сортировка по `Calendar[month_number]` (Sort by column), чтобы месяцы шли в календарном порядке, а не по алфавиту.
- Все связи активные, Cross filter direction везде Single, связей Many to many нет.
