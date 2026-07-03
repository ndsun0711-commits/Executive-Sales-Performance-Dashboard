# Executive Sales Performance Dashboard

An end-to-end Business Intelligence project built with **Excel**, **MySQL**, and **Power BI** to analyze four years of retail sales data (2023–2026). The dashboard helps executives monitor business performance, identify profitability drivers, and support strategic decision-making.

---

## Dashboard Preview

![Executive Dashboard](Images/dashboard.png)

---

## Table of Contents

- [Project Overview](#project-overview)
- [Dataset](#dataset)
- [Tech Stack](#tech-stack)
- [Project Workflow](#project-workflow)
- [Data Cleaning](#data-cleaning)
- [SQL Analysis](#sql-analysis)
- [Dashboard Features](#dashboard-features)
- [Key Business Questions](#key-business-questions)
- [Key Insights](#key-insights)
- [Business Recommendations](#business-recommendations)

---

## Project Overview

This project analyzes four years of retail sales transactions (2023–2026) to evaluate overall business performance across regions, customer segments, and product categories.

The primary objective is to identify key revenue drivers, measure profitability, and uncover trends that support data-driven business decisions.

Using Excel for data preparation, MySQL for data analysis, and Power BI for visualization, the project delivers an interactive executive dashboard that enables management to monitor KPIs and identify business opportunities.

## Dataset

This project uses a retail sales dataset containing transactional order records from 2023 to 2026.

The dataset includes information such as:

- Order Date
- Customer Segment
- Region
- Product Category
- Sales
- Profit
- Discount
- Quantity

The data was cleaned and transformed before being imported into MySQL for analysis and Power BI for visualization.

### Dataset Summary

| Item | Description |
|------|-------------|
| Industry | Retail |
| Time Period | 2023–2026 |
| Data Type | Transactional Sales Data |
| Main Metrics | Sales, Profit, Profit Margin |
| Main Dimensions | Region, Category, Segment, Time |

## Tech Stack

| Tool | Purpose |
|------|---------|
| Microsoft Excel | Data cleaning, formatting, and preparation |
| MySQL | Data querying, KPI calculation, and business analysis |
| Power BI | Interactive dashboard design and data visualization |
| DAX | KPI measures and calculated metrics |

The project follows a complete business intelligence workflow:

- Data Cleaning using Excel
- Data Analysis using MySQL
- KPI Calculation using DAX
- Dashboard Development using Power BI

## Project Workflow

1. Collect raw retail sales data (Excel)
2. Clean and prepare the dataset
3. Import cleaned data into MySQL
4. Perform SQL analysis to answer business questions
5. Build DAX measures and KPIs in Power BI
6. Design an interactive executive dashboard
7. Generate business insights and recommendations

## Data Cleaning

Before analysis, the dataset was cleaned and prepared in Microsoft Excel to improve data quality and ensure accurate reporting.

Cleaning steps included:

- Removed duplicate records
- Checked for missing values
- Standardized column names
- Corrected data types (dates, numeric fields)
- Verified sales, profit, and discount values
- Saved the cleaned dataset for SQL analysis

## SQL Analysis

SQL was used to answer key business questions and calculate the metrics used in the dashboard.

The analysis focused on:

- Regional sales performance
- Regional profit margin
- Product category performance
- Customer segment analysis
- Monthly sales trends
- Discount impact on profitability

### Example Query 1 – Total Sales by Region

```sql
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
```

**Purpose**

This query compares total sales across regions to identify the highest-performing markets.

**Dashboard Visualization**

![Total Sales by Region](Images/sales_region.png)

**Insight**

West generated the highest sales.

### Example Query 2 – Profit Margin by Region

```sql
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales),4) AS profit_margin
FROM orders
GROUP BY region
ORDER BY profit_margin DESC;
```

**Purpose**

This query calculates regional profit margins to evaluate profitability rather than revenue alone.

**Dashboard Visualization**

![Profit Margin by Region](Images/profit_margin_region.png)

**Insight**

West achieved the highest profit margin (15.0%).

### Example Query 3 – Total Sales by Region and Category

```sql
SELECT
    region,
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region, category
ORDER BY region;
```

**Purpose**

This query analyzes product category sales within each region to identify category strengths and regional differences.

**Dashboard Overview**

![Total Sales by Region and Category](Images/sales_region_category.png)

**Insight**

Sales performance differs across both regions and product categories. While the West achieved the highest overall revenue, Technology was the strongest-performing category in most regions. These differences indicate that product demand is not uniform across markets, highlighting opportunities for region-specific inventory planning and marketing strategies.

## Dashboard Features

The Power BI dashboard provides an interactive overview of executive sales performance through six KPI cards, multiple analytical visualizations, and dynamic slicers.

### KPI Cards

- Total Sales
- Total Profit
- Profit Margin
- Total Orders
- Total Customers
- Average Discount

### Visualizations

- Total Sales by Region
- Profit Margin by Region
- Total Sales by Region and Category
- Profit by Product Category
- Monthly Sales Trend

### Interactive Filters

Users can filter the dashboard by:

- Region
- Customer Segment
- Year

## Key Business Questions

1. Which region generates the highest sales?
2. Which region has the strongest profit margin?
3. Which product categories drive sales and profit?
4. How has monthly sales performance changed over time?
5. What business actions should management consider?

## Key Insights

- West generated the highest total sales and the strongest profit margin.
- Technology was the most profitable product category.
- Furniture generated relatively low profit compared with other product categories.
- Monthly sales showed an overall upward trend from 2023 to 2026.

## Business Recommendations

- Study the West region’s sales and pricing strategy to identify practices that can be applied to other regions.
- Continue investing in Technology and Office Supplies because they generate stronger profitability.
- Review Furniture pricing, discounting, and cost structure to improve profitability.
- Monitor monthly sales trends to identify seasonal patterns and support planning decisions.