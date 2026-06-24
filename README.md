# Sales & Profit Performance Dashboard | Power BI

An end-to-end business intelligence project analyzing sales, profit, and regional
performance across **two integrated data sources** — a CSV transactional dataset and
a SQL Server targets database — surfaced through an interactive Power BI dashboard.

![Dashboard](dashboard.png)

---

## Project Overview

This dashboard answers core business questions for a retail sales scenario:

- How are sales and profit trending over time?
- Which regions and product categories drive the most revenue?
- How is each region performing against its sales target?
- Where are margins thin or negative?

It was built to demonstrate the full Power BI workflow: connecting and integrating
multiple data sources, transforming data, designing a dimensional model, writing DAX
measures, and building an interactive, performance-optimized report.

---

## Data Sources (Data Integration)

| Source | Type | Contents |
|--------|------|----------|
| `sales_data.csv` | CSV file | 9,000 order-line records (2023–2025): sales, profit, region, category, dates |
| `SalesTargets` | SQL Server table | Regional sales targets by year and category |

The two sources are combined into a single model, demonstrating real
**multi-source data integration**.

---

## Data Model (Star / Galaxy Schema)

![Star Schema](star_schema.png)

The model follows a **star schema** design with two fact tables sharing common
dimensions (a "galaxy" schema):

- **Fact tables:** `Sales` (CSV) and `SalesTargets` (SQL)
- **Dimension tables:** `DimDate`, `DimRegion`, `DimCategory`

Both fact tables connect *through* the shared dimensions rather than directly to
each other, keeping the model clean and enabling consistent cross-source filtering.
`DimDate` is marked as the official date table to support time-intelligence
calculations.

---

## Key DAX Measures

| Measure | Purpose |
|---------|---------|
| `Total Sales` / `Total Profit` | Base aggregations |
| `Profit Margin %` | Profit ÷ Sales |
| `Sales PY` | Prior-year sales (SAMEPERIODLASTYEAR) |
| `YoY Growth %` | Year-over-year growth |
| `Running Total Sales` | Cumulative sales over time |
| `Total Target` | Aggregated sales targets (SQL source) |
| `Target Variance %` | Actual vs. target performance |

---

## Dashboard Features

- **KPI cards:** Total Sales, Total Profit, Profit Margin %, YoY Growth %
- **Sales-over-time** line chart with cumulative running total
- **Sales by Region** bar chart with **drill-down** (Region → State → Category)
- **Actual vs. Target** comparison by region (uses the SQL source)
- **Interactive slicer** by year that cross-filters the whole report

---

## Performance Optimization

Report refresh time was measured before and after optimization using Power BI's
**Performance Analyzer**:

- Disabled Auto Date/Time
- Removed a high-cardinality column (`Product Name`)
- Used measures instead of calculated columns

**Result: total visual refresh time reduced from ~5.6s to ~2.3s (~59% faster).**

---

## Tools & Technologies

`Power BI Desktop` · `DAX` · `Power Query (M)` · `SQL Server` · `Star Schema Modeling`

---

## Files in This Repo

| File | Description |
|------|-------------|
| `Sales_Profit_Dashboard.pbix` | The Power BI report |
| `sales_data.csv` | Transactional source data |
| `targets.sql` | SQL script to create and populate the targets table |
| `dashboard.png` | Dashboard screenshot |
| `star_schema.png` | Data model screenshot |
