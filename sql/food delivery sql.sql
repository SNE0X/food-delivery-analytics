CREATE TABLE orders_clean (
    "Order_ID" TEXT PRIMARY KEY,
    "Order_Date" DATE,
    "Order_Time" TIME,
    "Order_Month" TEXT,
    "Order_DayOfWeek" TEXT,
    "Order_Status" TEXT,
    "Customer_ID" TEXT,
    "Customer_Name" TEXT,
    "Customer_Phone" BIGINT,
    "Customer_Type" TEXT,
    "Delivery_Country" TEXT,
    "Delivery_City" TEXT,
    "Delivery_Area" TEXT,
    "Delivery_Address" TEXT,
    "Delivery_Latitude" NUMERIC(12,4),
    "Delivery_Longitude" NUMERIC(12,4),
    "Restaurant_ID" TEXT,
    "Restaurant_Brand" TEXT,
    "Restaurant_Category" TEXT,
    "Restaurant_Cuisine" TEXT,
    "Restaurant_Founded" INTEGER,
    "Restaurant_Country" TEXT,
    "Restaurant_City" TEXT,
    "Restaurant_Area" TEXT,
    "Restaurant_Address" TEXT,
    "Restaurant_Latitude" NUMERIC(12,4),
    "Restaurant_Longitude" NUMERIC(12,4),
    "Restaurant_Rating" NUMERIC(12,4),
    "Restaurant_OnFoodpanda_Since" INTEGER,
    "Restaurant_IsChain" TEXT,
    "Product_Name" TEXT,
    "Product_Category" TEXT,
    "Quantity" INTEGER,
    "Unit_Price_USD" NUMERIC(12,4),
    "Unit_Cost_USD" NUMERIC(12,4),
    "Order_Subtotal_USD" NUMERIC(12,4),
    "Delivery_Fee_USD" NUMERIC(12,4),
    "Discount_USD" NUMERIC(12,4),
    "Promo_Code" TEXT,
    "Net_Order_Value_USD" NUMERIC(12,4),
    "Food_Cost_USD" NUMERIC(12,4),
    "Restaurant_Commission_USD" NUMERIC(12,4),
    "Packaging_Cost_USD" NUMERIC(12,4),
    "Rider_Salary_Cost_USD" NUMERIC(12,4),
    "Marketing_Cost_USD" NUMERIC(12,4),
    "Platform_Fee_USD" NUMERIC(12,4),
    "Gross_Revenue_USD" NUMERIC(12,4),
    "Total_Cost_USD" NUMERIC(12,4),
    "Gross_Profit_USD" NUMERIC(12,4),
    "Foodpanda_Net_Rev_USD" NUMERIC(12,4),
    "Profit_Margin_Pct" NUMERIC(12,4),
    "Payment_Method" TEXT,
    "Payment_Status" TEXT,
    "Rider_ID" TEXT,
    "Rider_Name" TEXT,
    "Delivery_Time_Min" INTEGER,
    "On_Time" TEXT,
    "Rider_Rating" NUMERIC(12,4),
    "Customer_Rating" NUMERIC(12,4),
    "Panda_Pro_Member" TEXT,
    "App_Platform" TEXT,
    "Is_Late_Night_Order" TEXT,
    "Is_Weekend" TEXT
);


SELECT COUNT(*) AS total_rows FROM orders_clean;


CREATE OR REPLACE VIEW vw_foodpanda_analytics AS
SELECT
    *,
    EXTRACT(HOUR FROM "Order_Time")::INT AS "Order_Hour",
    CASE
        WHEN "Order_Status" = 'Cancelled' OR "Delivery_Time_Min" = 0 THEN NULL
        WHEN "On_Time" = 'No' OR "Order_Status" = 'Late Delivered' OR "Delivery_Time_Min" > 40 THEN 1
        ELSE 0
    END AS "Is_Late_Delivery"
FROM orders_clean;

-- Q1: Total orders
SELECT COUNT(DISTINCT "Order_ID") AS total_orders FROM orders_clean;

-- Q2: Total revenue
SELECT
    ROUND(SUM("Gross_Revenue_USD"), 2)     AS total_gross_revenue_usd,
    ROUND(SUM("Net_Order_Value_USD"), 2)   AS total_net_order_value_usd,
    ROUND(SUM("Foodpanda_Net_Rev_USD"), 2) AS total_platform_net_rev_usd
FROM orders_clean;

-- Q3: Average order value
SELECT
    ROUND(AVG("Gross_Revenue_USD"), 2)   AS avg_gross_aov_usd,
    ROUND(AVG("Net_Order_Value_USD"), 2) AS avg_net_aov_usd
FROM orders_clean;

-- Q4: Top 10 restaurants by revenue
SELECT
    "Restaurant_ID",
    "Restaurant_Brand",
    "Restaurant_Cuisine",
    "Restaurant_City",
    COUNT("Order_ID")                    AS total_orders,
    ROUND(SUM("Gross_Revenue_USD"), 2)   AS gross_revenue_usd,
    ROUND(SUM("Foodpanda_Net_Rev_USD"), 2) AS platform_profit_usd
FROM orders_clean
GROUP BY "Restaurant_ID", "Restaurant_Brand", "Restaurant_Cuisine", "Restaurant_City"
ORDER BY gross_revenue_usd DESC
LIMIT 10;

-- Q5: Highest-sales cuisines
SELECT
    "Restaurant_Cuisine",
    COUNT("Order_ID")                    AS total_orders,
    SUM("Quantity")                      AS total_items_sold,
    ROUND(SUM("Gross_Revenue_USD"), 2)   AS gross_revenue_usd,
    ROUND(SUM("Foodpanda_Net_Rev_USD"), 2) AS platform_profit_usd
FROM orders_clean
GROUP BY "Restaurant_Cuisine"
ORDER BY gross_revenue_usd DESC;

-- Q6: Highest-profit menu items
SELECT
    "Product_Name",
    "Product_Category",
    COUNT("Order_ID")                    AS total_orders,
    SUM("Quantity")                      AS total_qty_sold,
    ROUND(SUM("Gross_Revenue_USD"), 2)   AS gross_revenue_usd,
    ROUND(SUM("Gross_Profit_USD"), 2)    AS gross_profit_usd,
    ROUND(SUM("Foodpanda_Net_Rev_USD"), 2) AS platform_profit_usd
FROM orders_clean
GROUP BY "Product_Name", "Product_Category"
ORDER BY gross_profit_usd DESC
LIMIT 10;

-- Q7: Highest cancellation rate restaurants (>= 15 orders)
SELECT
    "Restaurant_ID",
    "Restaurant_Brand",
    "Restaurant_City",
    COUNT("Order_ID") AS total_orders,
    SUM(CASE WHEN "Order_Status" = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE WHEN "Order_Status" = 'Cancelled' THEN 1 ELSE 0 END) / COUNT("Order_ID"),
        2
    ) AS cancellation_rate_pct
FROM orders_clean
GROUP BY "Restaurant_ID", "Restaurant_Brand", "Restaurant_City"
HAVING COUNT("Order_ID") >= 15
ORDER BY cancellation_rate_pct DESC, cancelled_orders DESC
LIMIT 10;

-- Q8: Average delivery time (non-cancelled)
SELECT ROUND(AVG("Delivery_Time_Min"), 2) AS avg_delivery_time_mins
FROM orders_clean
WHERE "Order_Status" <> 'Cancelled' AND "Delivery_Time_Min" > 0;

-- Q9: Cities with longest delivery times
SELECT
    "Delivery_City",
    COUNT("Order_ID") AS completed_orders,
    ROUND(AVG("Delivery_Time_Min"), 2) AS avg_delivery_time_mins,
    ROUND(
        100.0 * SUM(CASE WHEN "On_Time" = 'No' THEN 1 ELSE 0 END) / COUNT("Order_ID"),
        2
    ) AS late_delivery_rate_pct
FROM orders_clean
WHERE "Order_Status" <> 'Cancelled'
GROUP BY "Delivery_City"
ORDER BY avg_delivery_time_mins DESC;

-- Q10: Lowest-rated restaurants (>= 5 ratings)
SELECT
    "Restaurant_ID",
    "Restaurant_Brand",
    "Restaurant_Cuisine",
    COUNT("Order_ID") AS total_orders,
    ROUND(AVG("Customer_Rating"), 2)   AS avg_customer_rating,
    ROUND(MAX("Restaurant_Rating"), 2) AS platform_listing_rating
FROM orders_clean
WHERE "Customer_Rating" IS NOT NULL
GROUP BY "Restaurant_ID", "Restaurant_Brand", "Restaurant_Cuisine"
HAVING COUNT("Customer_Rating") >= 5
ORDER BY avg_customer_rating ASC
LIMIT 10;

-- Q11: Revenue lost due to discounts
SELECT
    COUNT(CASE WHEN "Discount_USD" > 0 THEN 1 END) AS discounted_orders,
    ROUND(SUM("Discount_USD"), 2)                  AS total_discount_lost_usd,
    ROUND(AVG(CASE WHEN "Discount_USD" > 0 THEN "Discount_USD" END), 2) AS avg_discount_per_promo_order_usd,
    ROUND(100.0 * SUM("Discount_USD") / SUM("Gross_Revenue_USD"), 2)    AS discount_pct_of_gross_rev
FROM orders_clean;

-- Q12: Most frequent customers
SELECT
    "Customer_ID",
    "Customer_Name",
    COUNT("Order_ID")                  AS total_orders,
    ROUND(SUM("Gross_Revenue_USD"), 2) AS total_spend_usd,
    ROUND(AVG("Gross_Revenue_USD"), 2) AS avg_order_value_usd
FROM orders_clean
GROUP BY "Customer_ID", "Customer_Name"
ORDER BY total_orders DESC, total_spend_usd DESC
LIMIT 10;

-- Q13: Days and hours with highest order volume
SELECT
    "Order_DayOfWeek",
    EXTRACT(HOUR FROM "Order_Time")::INT AS order_hour,
    COUNT("Order_ID")                    AS total_orders,
    ROUND(SUM("Gross_Revenue_USD"), 2)   AS gross_revenue_usd
FROM orders_clean
GROUP BY "Order_DayOfWeek", EXTRACT(HOUR FROM "Order_Time")
ORDER BY total_orders DESC
LIMIT 15;

-- Q14: High sales but low platform profit restaurants
WITH Restaurant_Perf AS (
    SELECT
        "Restaurant_ID",
        "Restaurant_Brand",
        "Restaurant_Cuisine",
        COUNT("Order_ID")                      AS total_orders,
        ROUND(SUM("Gross_Revenue_USD"), 2)     AS gross_revenue_usd,
        ROUND(SUM("Discount_USD"), 2)          AS total_discounts_usd,
        ROUND(SUM("Foodpanda_Net_Rev_USD"), 2) AS platform_profit_usd,
        ROUND(AVG("Profit_Margin_Pct"), 2)     AS avg_profit_margin_pct
    FROM orders_clean
    GROUP BY "Restaurant_ID", "Restaurant_Brand", "Restaurant_Cuisine"
)
SELECT *
FROM Restaurant_Perf
WHERE gross_revenue_usd > (SELECT AVG(gross_revenue_usd) FROM Restaurant_Perf)
  AND platform_profit_usd < (SELECT AVG(platform_profit_usd) FROM Restaurant_Perf)
ORDER BY gross_revenue_usd DESC;

