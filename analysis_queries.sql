-- Retail Sales & Profitability Analysis
-- Run after creating a database and importing retail_sales_data.csv.
-- Table name assumed: retail_sales

-- 1. Overall business KPIs
SELECT
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(100 * SUM(Profit) / NULLIF(SUM(Sales), 0), 2) AS profit_margin_pct
FROM retail_sales;

-- 2. Monthly revenue and profit trend
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS order_month,
    ROUND(SUM(Sales), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit
FROM retail_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY order_month;

-- 3. Sales and profitability by category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit,
    ROUND(100 * SUM(Profit) / NULLIF(SUM(Sales), 0), 2) AS profit_margin_pct
FROM retail_sales
GROUP BY Category
ORDER BY revenue DESC;

-- 4. Regional performance
SELECT
    Region,
    COUNT(DISTINCT Order_ID) AS orders,
    ROUND(SUM(Sales), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit
FROM retail_sales
GROUP BY Region
ORDER BY revenue DESC;

-- 5. Top 10 products by revenue
SELECT
    Product_Name,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(Sales), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit
FROM retail_sales
GROUP BY Product_Name
ORDER BY revenue DESC
LIMIT 10;

-- 6. Discount impact
SELECT
    CASE
        WHEN Discount = 0 THEN 'No discount'
        WHEN Discount <= 0.05 THEN '1-5%'
        WHEN Discount <= 0.10 THEN '6-10%'
        WHEN Discount <= 0.15 THEN '11-15%'
        ELSE 'Above 15%'
    END AS discount_band,
    COUNT(*) AS orders,
    ROUND(AVG(Profit), 2) AS average_profit_per_order,
    ROUND(SUM(Sales), 2) AS revenue
FROM retail_sales
GROUP BY discount_band
ORDER BY MIN(Discount);

-- 7. Payment method mix
SELECT
    Payment_Method,
    COUNT(*) AS orders,
    ROUND(SUM(Sales), 2) AS revenue
FROM retail_sales
GROUP BY Payment_Method
ORDER BY orders DESC;

-- 8. Customer segment performance
SELECT
    Customer_Segment,
    COUNT(*) AS orders,
    ROUND(SUM(Sales), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit
FROM retail_sales
GROUP BY Customer_Segment
ORDER BY revenue DESC;
