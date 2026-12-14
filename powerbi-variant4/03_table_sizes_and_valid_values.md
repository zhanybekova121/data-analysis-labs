# Вариант 04. Размер таблиц, ключи и допустимые значения

## Строки и столбцы

Разница между числом строк в CSV и контрольным числом показывает лишние строки (дубликаты) в `Products` и `Sale_Items`.

| Таблица | Столбцов | Строк в CSV | Контрольное число после очистки |
|---|---|---|---|
| `Pharmacies` | 4 | 20 | 20 |
| `Categories` | 2 | 8 | 8 |
| `Products` | 6 | 205 | 200 |
| `Sales_2025` | 4 | 959 | 2000 после Append с `Sales_2026` |
| `Sales_2026` | 4 | 1041 | |
| `Sale_Items` | 6 | 4220 | 4200 |
| `Prescriptions` | 4 | 700 | 700 |
| `Inventory` | 5 | 700 | 700 |
| `Calendar` | 8 | 730 | 730 |

## Ключи

Все PK и FK перечислены в `02_data_dictionary.md`.

- Проверка PK: distinct = unique = числу строк (например `sale_id` в `Sales_2025`: 959 distinct, 959 unique).
- Проверка FK: Merge Queries с типом Left Anti должен вернуть 0 строк.

## Допустимые значения

| Столбец | Допустимо | Как проверяли |
|---|---|---|
| `Sale_Items[quantity]` | целое от 1 до 5 (5 distinct) | Column profile → Column statistics, Min/Max |
| `Sale_Items[unit_price]`, `[line_total]` | больше 0; `line_total` = quantity × unit_price | Column statistics; выборочный пересчёт (4 × 26.32 = 105.28) |
| `Sales[sale_date]` | 2025–2026, как в `Calendar` | после преобразования в Date: Column statistics, Min/Max |
| `Sales[customer_type]` | Insurance, Loyalty, Regular | Column profile → Value distribution (сейчас 12 написаний, см. протокол) |
| `Pharmacies[region]` | East, West, North, South | Value distribution |
| `Products[requires_prescription]` | True, False | Value distribution |
