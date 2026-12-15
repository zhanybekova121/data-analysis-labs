# 07. DAX: 12 мер

Все меры лежат в таблице `Sale_Items` (Home table). Основная таблица фактов — `Sale_Items`, основная мера — `Total Sales`. Идентификаторы (`*_id`) остаются текстом и не суммируются.

Скриншот проверки (все меры в одной таблице без фильтров): ![проверка мер](images/07_measures_check.jpg)

| № | Мера | Формула | Результат | Формат |
|---|---|---|---|---|
| 1 | Total Sales | `SUM(Sale_Items[line_total])` | 605 089,06 | Currency |
| 2 | Sale Lines | `COUNTROWS(Sale_Items)` | 4 200 | Whole number |
| 3 | Total Receipts | `DISTINCTCOUNT(Sale_Items[sale_id])` | 2 000 | Whole number |
| 4 | Units Sold | `SUM(Sale_Items[quantity])` | 12 758 | Whole number |
| 5 | Average Selling Price | `AVERAGE(Sale_Items[unit_price])` | 47,47 | Currency |
| 6 | Highest Stock | `MAX(Inventory[stock_quantity])` | 300 | Whole number |
| 7 | Sales Check | `SUMX(Sale_Items, Sale_Items[quantity] * Sale_Items[unit_price])` | 605 089,06 | Currency |
| 8 | Average Receipt | `DIVIDE([Total Sales], [Total Receipts])` | 302,54 | Currency |
| 9 | Insurance Sales | `CALCULATE([Total Sales], Sales[customer_type] = "Insurance")` | 116 522,94 | Currency |
| 10 | Price Level | `SWITCH(TRUE(), [Average Selling Price] < 46, "Низкий", [Average Selling Price] < 50, "Средний", "Высокий")` | «Средний» (47,47) | Text |
| 11 | Total Sales YTD | `TOTALYTD([Total Sales], 'Calendar'[date])` | нарастающий итог | Currency |
| 12 | Total Sales LY | `CALCULATE([Total Sales], SAMEPERIODLASTYEAR('Calendar'[date]))` | выручка прошлого года | Currency |

Контрольные числа совпали: Total Sales ≈ 605 089, Sale Lines = 4200, Total Receipts = 2000, Sales Check = Total Sales.

## Назначение каждой меры

1. **Total Sales** — общая выручка: сумма `line_total` по всем строкам чеков. Основной показатель отчёта, от него считаются меры 7–12.
2. **Sale Lines** — число строк чеков (позиций). Одна строка — один товар в чеке, поэтому строк больше, чем чеков.
3. **Total Receipts** — число разных чеков. Считаем `DISTINCTCOUNT` по `sale_id`, потому что в одном чеке несколько строк, и `COUNTROWS` дал бы 4200 вместо 2000.
4. **Units Sold** — сколько единиц товара продано (сумма `quantity`).
5. **Average Selling Price** — средняя цена продажи одной единицы (простое среднее `unit_price`). Не взвешено по количеству: взвешенная цена 47,43, простая 47,47.
6. **Highest Stock** — наибольший остаток товара среди записей `Inventory`. В `stock_quantity` есть 8 значений `N/A`; `MAX` их пропускает.
7. **Sales Check** — контроль: считаем выручку заново построчно (количество × цена) через `SUMX`. `SUMX` вычисляет выражение для каждой строки и суммирует. Результат совпал с Total Sales, значит `line_total` посчитан без расхождений.
8. **Average Receipt** — средняя сумма одного чека. `DIVIDE` вместо `/`, чтобы при нуле чеков (пустой фильтр) получить пустое значение, а не ошибку.
9. **Insurance Sales** — выручка только по покупателям со страховкой. `CALCULATE` меняет фильтр: берёт `Total Sales` и накладывает условие `customer_type = "Insurance"`. Фильтр по `Sales` доходит до `Sale_Items` по связи Sales (1) → Sale_Items (*).
10. **Price Level** — класс уровня цены: «Низкий», «Средний», «Высокий». `SWITCH(TRUE(), ...)` проверяет условия по порядку и берёт первое выполненное. Обоснование порогов — в `09_dax_written_answers.md`.
11. **Total Sales YTD** — нарастающий итог выручки с начала года (январь–текущий месяц). `TOTALYTD` требует таблицу календаря, помеченную как Date table.
12. **Total Sales LY** — выручка за тот же период прошлого года. `SAMEPERIODLASTYEAR` сдвигает даты на год назад. Для 2025 года мера пустая: данных за 2024 нет.
