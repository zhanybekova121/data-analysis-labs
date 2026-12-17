# Вариант 04. Протокол проблем

Проблемы найдены в Power Query (View → Column quality, Column distribution, Column profile, Show whitespace). Исправления выполняются на этапе Power Query, исходные CSV не меняются.

| Таблица | Столбец | Что не так | Как обнаружили | Как исправим |
|---|---|---|---|---|
| `Sales_2025`, `Sales_2026` | `sale_date` | Дата записана как текст в формате дд.мм.гггг (например 04.01.2025) | Значок ABC у столбца, значения вида 04.01.2025 | Change Type → Date через Using Locale (Russian) |
| `Sales_2025`, `Sales_2026` | `customer_type` | Разный регистр (INSURANCE, insurance) и лишние пробелы: 12 написаний вместо 3 | Column distribution: 12 distinct; Show whitespace; Value distribution в Column profile | Trim, затем Capitalize Each Word |
| `Products` | `unit_price` | Десятичная запятая (60,85), а не точка | Значения вида 60,85 в предпросмотре | Change Type → Decimal Number через Using Locale (Russian) |
| `Products` | `unit_cost` | Десятичная точка (46.21): формат отличается от `unit_price` в той же таблице | Сравнение значений двух столбцов | Change Type → Decimal Number через Using Locale (English) |
| `Products` | `product_name` | Лишние пробелы в начале или конце у 12 значений | Show whitespace, сравнение длины текста до и после Trim | Trim |
| `Products` | все столбцы | 5 полных дубликатов: 205 строк, но 200 уникальных `product_id` | Column distribution; Keep Duplicates по всем столбцам | Remove Duplicates (после проверки, что строки совпадают полностью) |
| `Sale_Items` | все столбцы | 20 полных дубликатов: 4220 строк, но 4200 различных `sale_item_id` (4200 distinct, 4180 unique) | Column distribution; Keep Duplicates по всем столбцам | Remove Duplicates (после проверки полного совпадения) |
| `Pharmacies` | `city` | Пропуски: 3 пустых значения из 20 (15%) | Column quality: Empty 15% | Replace Values: пусто → Unknown (правило проекта для текста) |
| `Inventory` | `stock_quantity` | Нечисловое значение `N/A` в числовом поле: 8 строк из 700 (после перевода в Whole Number они становятся Error) | Column quality: Error 1% после Changed Type; поиск `N/A` в CSV | Replace Errors → null (правило проекта: нечисловое не должно быть Error, оставляем пустым) |

Других нечисловых значений в числовых столбцах (кроме `N/A` в `Inventory[stock_quantity]`), слов вроде «days» в значениях и осиротевших внешних ключей в этих файлах не найдено. Проверка: Column profile и Merge Queries с типом Left Anti.
