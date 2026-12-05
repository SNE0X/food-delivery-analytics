# Food Delivery Profitability & Restaurant Operations Analytics | SQL & Power BI

## Project Overview

This project analyses **50,000 food delivery orders** to evaluate platform profitability, restaurant and menu performance, delivery operations, and customer retention.

PostgreSQL is used for relational storage and analytical view creation (`orders_clean` and `vw_foodpanda_analytics`), SQL is used to answer 14 core business questions, and Power BI Desktop is used to build an interactive four-page executive dashboard.

The project demonstrates an end-to-end data analytics workflow—from raw data cleaning and PostgreSQL schema design to SQL business analysis, DAX metric modeling, and interactive Power BI reporting.

## Business Problem

Food delivery platforms generate high gross order volume, yet net platform profit can be compressed by promotional discounts, delivery logistics costs, and order cancellations.

This analysis focuses on:

- Gross revenue vs. net order value and platform net profitability
- Restaurant and menu-level revenue and profit margin performance
- Delivery speed, on-time delivery rates, and city-level logistics bottlenecks
- Order cancellation hotspots and restaurant rating gaps
- Customer retention, app platform adoption, and promo code profitability

## Project Objectives

- Build and populate a structured PostgreSQL table (`orders_clean`) and analytical view (`vw_foodpanda_analytics`) for 50,000 orders.
- Write SQL queries to answer 14 operational, financial, and customer-focused business questions.
- Model DAX measures (`_Measures`) and consistent formatting in Power BI Desktop.
- Design a cohesive four-page Power BI dashboard with synced cross-page slicers (`Cuisine`, `City`, and `Order Date`).
- Translate query and dashboard findings into clear business insights and actionable recommendations.

## Tools & Technologies

- PostgreSQL & pgAdmin
- SQL
- Power BI Desktop & Power Query
- DAX
- Microsoft Excel
- Git & GitHub

## Database Structure

The project uses a 63-column PostgreSQL table (`orders_clean`) paired with an analytical view (`vw_foodpanda_analytics`) that derives `Order_Hour` and standardized late-delivery flags (`Is_Late_Delivery`). Key entity attributes include:

- **Orders & Financials:** `Order_ID`, `Order_Date`, `Order_Time`, `Order_Status`, `Gross_Revenue_USD`, `Net_Order_Value_USD`, `Discount_USD`, `Total_Cost_USD`, `Gross_Profit_USD`, `Foodpanda_Net_Rev_USD`, `Profit_Margin_Pct`
- **Restaurants & Menu:** `Restaurant_ID`, `Restaurant_Brand`, `Restaurant_Cuisine`, `Restaurant_IsChain`, `Restaurant_Rating`, `Product_Name`, `Product_Category`, `Quantity`
- **Delivery & Operations:** `Delivery_City`, `Delivery_Area`, `Delivery_Time_Min`, `On_Time`, `Rider_ID`, `Rider_Name`, `Rider_Rating`
- **Customers & Promotions:** `Customer_ID`, `Customer_Type`, `Panda_Pro_Member`, `App_Platform`, `Promo_Code`, `Payment_Method`, `Customer_Rating`

## SQL Analysis

SQL queries (`Q1`–`Q14`) were written in PostgreSQL to evaluate platform financials, partner operations, and customer behaviour.

### Analysis Areas

**1. Revenue & Profitability Analysis**
- Total unique order volume (`50,000` orders)
- Gross revenue (`₹ 1.38M`), net order value, and platform net profit (`₹87.12K`)
- Gross and net Average Order Value (`₹27.53`)
- Discount leakage (`₹103.69K` lost across promotional orders)
- High-revenue, below-average profit restaurants

**2. Restaurant & Menu Performance**
- Top 10 restaurants by gross revenue and platform profit
- Cuisine sales volume, items sold, and net revenue ranking
- Top 10 highest-profit menu items
- Lowest-rated restaurants (`>= 5` customer reviews) vs. platform listing ratings

**3. Delivery & Operations Analysis**
- Overall average delivery time (`45.95` minutes across completed orders)
- City-level delivery duration and late-delivery rates (`38.16%` overall on-time rate)
- High-cancellation restaurants (`10.17%` overall platform cancellation rate)
- Peak ordering days of the week and hours of the day

**4. Customer Behaviour & Retention**
- Top 10 most frequent customers by order count, total spend, and AOV
- Repeat vs. new customer order share (`80.02%` repeat order rate across `794` customers)

### SQL Concepts Used

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- `GROUP BY` and `HAVING`
- Aggregate Functions (`COUNT`, `DISTINCT`, `SUM`, `AVG`, `MAX`, `ROUND`)
- Conditional Logic (`CASE WHEN`)
- Date & Time Extraction (`EXTRACT(HOUR FROM ...)`)
- Views (`CREATE OR REPLACE VIEW`)
- Common Table Expressions (`WITH` / CTEs)
- Scalar Subqueries for benchmark comparisons

## Power BI Dashboard

An interactive four-page dashboard (`food_delivery_powerbi.pbix`) was built in Power BI Desktop using a unified Foodpanda visual theme (`#D70F64` rose, `#1E293B` slate, `#F4F6F9` canvas) and synced slicers (`Cuisine`, `City`, `Order Date`).

### 1. Business Overview
- **KPI Cards:** Total Orders (`50K`), Gross Revenue (`₹ 1.38M`), Net Revenue (`₹87.12K`), Total Discount Lost (`₹103.69K`), Cancellation Rate % (`10.17%`), Avg Delivery Time (`45.95` min)
- **Visuals:** Gross Revenue by Delivery City, Gross & Net Revenue by Month (combo chart), Total Orders by Order Status (donut chart), Gross Revenue by Cuisine

### 2. Restaurant & Menu Performance
- **KPI Cards:** Average Order Value (`₹27.53`), Active Restaurants (`170`), Net Revenue (`₹87.12K`), Avg Restaurant Rating (`4.01`)
- **Visuals:** Menu performance table (`Product Name`, `Total Orders`, `Gross Revenue`, `Net Revenue` with custom negative currency formatting), Top 10 Restaurant Brands by Revenue, Gross Revenue: Chain vs. Independent (donut chart)

### 3. Delivery & Operations
- **KPI Cards:** Avg Delivery Time (`45.95` min), Avg Rider Rating (`3.76`), On-Time Delivery Rate % (`38.16%`), Cancellation Rate % (`10.17%`)
- **Visuals:** Avg Delivery Time (Min) by City, Total Orders by Order Hour (area chart), Rider Performance Table (`Rider Name`, `Total Orders`, `On-Time Delivery Rate %`, `Rider Rating`)

### 4. Customer Behavior & Retention
- **KPI Cards:** Average Order Value (`₹27.53`), Repeat Customer Rate % (`80.02%`), Total Customers (`794`), Average Customer Rating (`3.74`)
- **Visuals:** Customers by App Platform (`Android`, `iOS`, `Web`), Discount Lost vs. Net Revenue by Promo Code, Orders & Net Revenue by Customer Type (`Returning`, `Loyal`, `New`)

## Power BI Features

- Dedicated `_Measures` table with custom DAX calculations
- Custom currency (`₹#,##0.00;-₹#,##0.00;₹0.00`) and percentage formatting
- Synced cross-page slicers (`Cuisine`, `City`, `Order Date`)
- Combo charts separating distinct units (order counts vs. revenue)
- Top-N visual filtering and conditional formatting

## Project Workflow

1. Cleaned and prepared the 50,000-row food delivery order dataset.
2. Created the PostgreSQL table (`orders_clean`) and loaded the cleaned records.
3. Built the analytical view (`vw_foodpanda_analytics`) with derived `Order_Hour` and `Is_Late_Delivery` flags.
4. Wrote and validated 14 SQL business queries (`Q1`–`Q14`).
5. Connected Power BI Desktop to the PostgreSQL database.
6. Created centralized DAX measures in `_Measures` and standardized number formats.
7. Designed four themed report pages with synced slicers and cross-filtering.
8. Documented all business questions, insights, and recommendations for stakeholders.

## Key Business Insights

- **Strong Top-Line vs. Thin Net Margin:** While the platform generated `₹ 1.38M` in gross revenue across `50,000` orders, fulfillment expenses and `₹103.69K` in promotional discounts compressed net platform revenue to `₹87.12K`.
- **Repeat Orders Drive Volume:** Returning and loyal customers account for `80.02%` of total orders across `794` unique customers (`₹27.53` AOV), with Android leading app platform adoption (`48.61%`).
- **Operational Bottlenecks:** Overall on-time delivery stands at `38.16%` with an average delivery time of `45.95` minutes and a `10.17%` cancellation rate, indicating opportunities to improve dispatch and kitchen turnaround.
- **Promo Code Margin Impact:** Heavy acquisition promos like `NEWUSER30` drive high gross volume but generate significant discount costs compared to targeted offers like `WEEKEND10` or `SAVE15`.

## Business Recommendations

- **Tighten Promo Guardrails:** Shift from broad high-discount promo codes to minimum-basket thresholds and targeted retention campaigns to protect net profit margin.
- **Address High-Revenue, Low-Profit Partners:** Review commission structures, packaging costs, and discount co-funding for high-volume restaurants generating below-average platform profit.
- **Improve Dispatch & Peak Staffing:** Align rider shift capacity with peak lunch, dinner, and weekend order hours and focus logistics improvements on cities with higher late-delivery rates.
- **Reduce Restaurant Cancellations:** Monitor restaurants with elevated cancellation rates and enforce stricter prep-time SLAs to protect customer ratings (`3.74` avg).

## Dashboard Screenshots



### 1. Business Overview
![Business Overview](Screenshots/business-overview.png)

### 2. Restaurant & Menu Performance
![Restaurant & Menu Performance](Screenshots/restaurant-menu-performance.png)

### 3. Delivery & Operations
![Delivery & Operations](Screenshots/delivery-operations.png)

### 4. Customer Behavior & Retention
![Customer Behavior & Retention](Screenshots/customer-behavior-retention.png)

## Project Folder Structure

```text
food-delivery-analytics-project/
│
├── Documentation/
│   ├── business_questions.md
│   └── insights_and_recommendations.md
├── POWER BI/
│   └── food_delivery_powerbi.pbix
├── Screenshots/
│   ├── Business Overview.png
│   ├── Restaurant & Menu Performance.png
│   ├── Delivery & Operations.png
│   └── Customer Behavior & Retention.png
├── SQL/
│   └── foodpanda_analysis.sql
│
├── README.md
└── food_delivery_analytics.pdf
```

## Conclusion

This project demonstrates end-to-end proficiency in PostgreSQL, SQL querying, data modeling, DAX, and Power BI dashboard design. It illustrates how raw operational and financial delivery records can be transformed into executive-ready insights that balance order growth with platform profitability.