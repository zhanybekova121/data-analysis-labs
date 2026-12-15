# Вариант 04. Таблица связей

Скриншот Model view: `images/04_model_view.png` (справочники сверху, таблицы событий снизу).

![Model view](images/04_model_view.png)

В колонке «От» стоит сторона «один» (первичный ключ), в колонке «К» сторона «много» (внешний ключ). В окне Manage relationships Power BI показывает те же связи в виде «From (много) → To (один)», то есть Many to one: это одна и та же связь, записанная в другую сторону.

| От (таблица[ключ]) | К (таблица[ключ]) | Cardinality | Cross filter | Зачем |
|---|---|---|---|---|
| `Categories[category_id]` | `Products[category_id]` | One-to-Many | Single | Одна категория содержит много товаров. |
| `Pharmacies[pharmacy_id]` | `Sales[pharmacy_id]` | One-to-Many | Single | В одной аптеке много чеков. Фильтр по аптеке отбирает её чеки. |
| `Sales[sale_id]` | `Sale_Items[sale_id]` | One-to-Many | Single | В одном чеке много строк. Фильтр от чека доходит до строк с суммами. |
| `Products[product_id]` | `Sale_Items[product_id]` | One-to-Many | Single | Один товар встречается во многих строках чеков. |
| `Sales[sale_id]` | `Prescriptions[sale_id]` | One-to-Many | Single | Рецепты относятся к чекам. Рецепт есть не у каждого чека (700 рецептов на 2000 чеков). |
| `Pharmacies[pharmacy_id]` | `Inventory[pharmacy_id]` | One-to-Many | Single | В одной аптеке много записей об остатках. |
| `Products[product_id]` | `Inventory[product_id]` | One-to-Many | Single | Один товар имеет записи об остатках в разных аптеках. |
| `Calendar[date]` | `Sales[sale_date]` | One-to-Many | Single | Один день, много чеков. Нужна для анализа по времени (YTD, прошлый год). |

## Замечание про Prescriptions

В данных у каждого чека сейчас не больше одного рецепта (значения `Prescriptions[sale_id]` не повторяются), поэтому Power BI сам создал связь One to one с направлением Both. Мы заменили её на Many to one (в записи выше One-to-Many от `Sales`) с направлением Single: чек первичен, фильтр должен идти от чека к рецептам, а двунаправленный фильтр без необходимости создаёт неоднозначные пути между таблицами.
