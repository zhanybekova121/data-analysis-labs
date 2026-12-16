# 10. Dashboard: страницы и визуалы

Отчёт собран в Power BI Desktop (`Variant4_v1.pbix`) на 3 обязательных страницах плюс служебная страница для Drill Through. Для каждого визуала указан вопрос из раздела 8 задания (полные ответы в файле `11_business_answers.md`).

## Страница 1. Executive Dashboard

![Executive Dashboard](images/10_page1_executive.jpg)

| Визуал | Поля | Вопрос |
|---|---|---|
| Card (5 значений) | `Total Receipts`, `Average Receipt`, `Units Sold`, `Insurance Sales`, `Total Sales` | Q6 (Insurance Sales), общий контроль |
| Line chart | X: `Calendar[month_name]`, Legend: `Calendar[year]`, Y: `Total Sales` | Q1 |
| Clustered bar chart | Y: `Categories[category_name]`, X: `Total Sales` | Q2 |
| Donut chart | Legend: `Sales[customer_type]`, Values: `Sale Lines` | Q3 |
| 4 среза (выпадающие списки) | `Calendar[year]`, `Categories[category_name]`, `Pharmacies[city]`, `Products[requires_prescription]` | фильтрация всех вопросов |

Срез по времени и три среза по справочникам (категория, город, рецептурность) — это требуемые 4 среза.

## Страница 2. Detailed Analysis

![Detailed Analysis](images/10_page2_detailed.jpg)

| Визуал | Настройка | Вопрос |
|---|---|---|
| Matrix с Drill Down | Rows: `category_name` → `product_name`; Values: `Total Sales`, `Units Sold`, `Average Selling Price` | Q2, Q4 |
| Conditional formatting | Background color (gradient) по `Total Sales` в Matrix | Q2 |
| Bar chart топ-10 товаров | Y: `product_name`, X: `Total Sales`, фильтр Top N = 10 по `Total Sales` | Q4 |

Drill Down открывает категорию и показывает её товары; gradient подсвечивает сильные и слабые категории без чтения чисел.

## Страница 3. Business Insights

![Business Insights](images/10_page3_insights.jpg)

| Визуал | Настройка | Вопрос |
|---|---|---|
| Срез по году | `Calendar[year]`, стиль Tile, выбран 2026 | Q5 |
| Clustered column chart | X: `month_name`, Values: `Total Sales`, `Total Sales LY` | Q5 |
| Table | `category_name`, `Average Selling Price`, `Price Level`; правила цвета: Низкий — красный, Средний — жёлтый, Высокий — синий | Q7 |
| Text box | 5 выводов и рекомендация; цифры за весь период 2025–2026 (срез года влияет только на график Q5) | Q8 |

`Total Sales LY` пустая для 2025 (данных за 2024 нет), поэтому сравнение показывается при выбранном 2026.

Категории с нетипичным уровнем `Price Level` (все остальные «Средний»): Category 5 — «Низкий» (44.36), Category 3 — «Высокий» (50.26), Category 6 — «Высокий» (54.17).

## Страница 4. Product Details (Drill Through)

![Product Details](images/10_page4_product_details.jpg)

Страница для перехода из Matrix по правой кнопке мыши: Drill through → Product Details. В поле Drill through добавлено `Products[product_name]`. На странице три Card (`Total Sales`, `Units Sold`, `Average Selling Price`), Line chart продаж по месяцам и таблица продаж по аптекам. При переходе все визуалы показывают данные только выбранного товара.

## Форматирование

- Для мер `Average Selling Price` и `Average Receipt` задано 2 знака после запятой, для `Total Sales` и `Insurance Sales` — валюта с 2 знаками.
- Срезы приведены к стилю Dropdown и выровнены по сетке.

## Visual titles

Each visual title starts with the question it answers: Q1 (monthly Total Sales), Q2 (categories), Q3 (customer_type), Q4 (Top 10 products), Q5 (Total Sales vs last year), Q6 (KPI: Insurance Sales and Total Sales), Q7 (Average Selling Price and Price Level). The screenshots above show these titles.

## Slicer interactions on page 3

The year slicer (2026) filters only the Q5 chart (Total Sales vs Total Sales LY). In Edit interactions it is set to None for the Q7 table, so the table of Average Selling Price and Price Level by category shows the whole period (2025 + 2026) and matches the answer to Q7: Category 5 = 44.36 (lowest), Category 6 = 54.17 (highest), total 47.47.
