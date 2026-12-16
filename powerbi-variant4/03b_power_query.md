# 03b. Power Query: трансформации и Applied Steps

Все шаги ниже взяты из запросов в `Variant4_v1.pbix` (Home → Transform data → Advanced Editor). Исходные CSV не менялись: все исправления сделаны в Power Query. Проблемы, которые исправляются, описаны в `01_problem_log.md`.

## Запросы и что с ними сделано

| Запрос | Загружается в модель | Applied Steps (по порядку) | Что и зачем |
|---|---|---|---|
| `Calendar` | да | Source → Promoted Headers → Changed Type | Заголовки из первой строки; `date` → Date, числа → Whole Number, `is_weekend` → True/False |
| `Categories` | да | Source → Changed Type → Promoted Headers → Changed Type1 | Заголовки из первой строки; оба столбца текст. Первый Changed Type добавил Power BI автоматически, он ни на что не влияет |
| `Pharmacies` | да | Source → Changed Type → Promoted Headers → Changed Type1 → **Replaced Value** | Пустой `city` → `Unknown` (3 из 20 аптек), правило проекта для текстовых пропусков |
| `Inventory` | да | Source → Promoted Headers → Changed Type → **Replaced Errors** | Ключи текст, `stock_quantity` и `reorder_level` → Whole Number; 8 значений `N/A` в `stock_quantity` после смены типа стали Error, Replace Errors заменяет их на null |
| `Prescriptions` | да | Source → Promoted Headers → Changed Type | `prescription_date` → Date, остальное текст |
| `Products` | да | Source → Promoted Headers → **unit_price: Russian locale** → **unit_cost: English locale** → **Trim product_name** → **Removed Duplicates** → **Added Conditional Column** (`Price Class`) → **Added Custom** (`Margin %`) → Changed Type → **Merged Queries** → Expanded Categories → Removed Columns | см. ниже |
| `Sale_Items` | да | Source → Promoted Headers → Changed Type → **Removed Duplicates1** → **Merged Queries** → Expanded Products → Removed Columns | см. ниже |
| `Sales_2025`, `Sales_2026` | нет (курсив) | Source → Changed Type → Promoted Headers → Changed Type1 | Загрузка файлов, всё как текст. Нужны только для Append |
| `Sales` | да | Source (**Append**) → **Changed Type with Locale** → **Trimmed Text** → **Capitalized Each Word** | см. ниже |
| `Sale Totals` | нет (курсив) | Source → **Grouped Rows** | Вспомогательный запрос Group By |
| `Products Label` | нет (курсив) | копия `Products` + **Merged Columns** | Вспомогательная копия для Merge Columns |

## Объяснение трансформаций

**Append (`Sales`).** `Table.Combine({Sales_2025, Sales_2026})` склеивает два файла с одинаковыми столбцами в одну таблицу: 959 + 1 041 = 2 000 строк. Исходные запросы исключены из загрузки (Enable load выключен), поэтому в модели одна таблица `Sales`.

**Тип даты по русской локали (`Sales[sale_date]`).** Даты записаны как текст `04.01.2025` (дд.мм.гггг). Change Type → Using Locale → Russian превращает их в настоящий Date без путаницы день/месяц.

**`customer_type`.** Было 12 написаний одних и тех же трёх значений. Trim убирает пробелы по краям, Capitalize Each Word приводит регистр (`INSURANCE`, `insurance` → `Insurance`). Результат: Regular, Loyalty, Insurance.

**Десятичный разделитель (`Products`).** `unit_price` записан с запятой (60,85) → Using Locale → Russian. `unit_cost` записан с точкой (46.21) → Using Locale → English (United States). Если применить одну локаль к обоим, одно из чисел превратится в Error или в неверное значение.

**`N/A` в `Inventory[stock_quantity]`.** В 8 строках из 700 вместо числа записано `N/A`. Правило проекта: нечисловое значение не должно оставаться Error, поэтому после Changed Type добавлен шаг Replace Errors → `null`. Эти остатки пустые, `MAX`, `Highest Stock` и `Stock Gap` их пропускают.

**Trim `product_name`.** Лишние пробелы у 12 названий.

**Removed Duplicates.** Выполнено только после проверки, что дубликаты полные (Keep Duplicates по всем столбцам):
- `Products`: по `product_id`, 205 → **200** строк;
- `Sale_Items`: по `sale_item_id`, 4 220 → **4 200** строк.

**Conditional Column `Price Class` (`Products`).** `unit_price` < 30 → Low, < 63 → Medium, иначе High. Границы выбраны по распределению цен (от 2.18 до 99.52): получается примерно по трети товаров на группу — Low 71, Medium 61, High 68.

**Custom Column `Margin %` (`Products`).** `([unit_price] - [unit_cost]) / [unit_price]`, затем тип Percentage. Значения от 20% до 50%, в среднем около 35%.

**Group By (`Sale Totals`).** Группировка `Sale_Items` по `sale_id`, сумма `line_total` в столбце `Sale Total`. Это итог по чеку; запрос вспомогательный и в модель не загружается.

**Merge Queries.** Тип соединения везде Left Outer: остаются все строки левой таблицы, к ним добавляются подходящие из правой.
- `Sale_Items` + `Products` по `product_id`;
- `Products` + `Categories` по `category_id`.

После Merge число строк не изменилось (`Sale_Items` 4 200, `Products` 200), то есть осиротевших ключей нет. Развёрнутые столбцы затем удалены (Removed Columns): названия товара и категории в модели берутся через связи, а в `Sale_Items` и `Products` не дублируются. Так модель остаётся звездой с одним источником данных о категории.

**Merge Columns (`Products Label`).** Столбцы `category_id` и `product_name` объединены в один (разделитель пустой). Работа выполнена в копии запроса, потому что Merge Columns удаляет исходные столбцы, а `category_id` нужен для связи.

## Контрольные числа после очистки

| Таблица | Строк |
|---|---|
| `Pharmacies` | 20 |
| `Categories` | 8 |
| `Products` | 200 |
| `Sales` | 2 000 |
| `Sale_Items` | 4 200 |
| `Prescriptions` | 700 |
| `Inventory` | 700 |
| `Calendar` | 730 |

## Как показывать на защите

1. Power BI: Home → Transform data.
2. Слева выбрать запрос, справа в Query Settings открыть Applied Steps.
3. Нажимать на шаги по очереди: строка формул (fx) и таблица показывают, что изменил именно этот шаг.
4. Курсивные запросы — те, что не загружаются в модель.
