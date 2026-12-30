-- 1. Category Performance Analysis:
-- Purpose: Compare sales, profit and profit margin across product categories.

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;


-- 2. Furniture Subcategory Profitability:
-- Purpose: Identify which Furniture subcategories are profitable or loss-making.

SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM superstore
WHERE category = 'Furniture'
GROUP BY sub_category
ORDER BY total_profit DESC;


-- 3. Furniture Discount Analysis
-- Purpose: Analyse how different discount levels affect Furniture sales and profitability.

SELECT
    discount,
    COUNT(*) AS transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE category = 'Furniture'
GROUP BY discount
ORDER BY discount;


-- 4. Regional Performance Analysis
-- Purpose: Compare sales, profit and profit margins across regions.

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;


-- 5. Customer Segment Analysis
-- Purpose: Compare sales and profitability across customer segments.

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;


-- 6. Monthly Sales Trends
-- Purpose: Analyse monthly sales and profit to identify trends.

SELECT
    DATE_TRUNC('month', order_date)::date AS sales_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;


-- 7. Month-over-Month Sales Growth
-- Purpose: Measure monthly sales growth or decline compared with the previous month.

SELECT
    sales_month,
    ROUND(total_sales, 2) AS current_month_sales,
    ROUND(
        LAG(total_sales) OVER (ORDER BY sales_month), 2
    ) AS previous_month_sales,
    ROUND(
        (
            total_sales - LAG(total_sales) OVER (ORDER BY sales_month)
        ) / NULLIF(
            LAG(total_sales) OVER (ORDER BY sales_month), 0
        ) * 100,
        2
    ) AS growth_percentage
FROM (
    SELECT
        DATE_TRUNC('month', order_date)::date AS sales_month,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY DATE_TRUNC('month', order_date)
) AS monthly_sales
ORDER BY sales_month;


-- 8. Shipping Performance Analysis
-- Purpose: Compare average order-to-ship duration across shipping modes.

SELECT
    ship_mode,
    ROUND(AVG(ship_duration), 2) AS average_shipping_days
FROM superstore
GROUP BY ship_mode
ORDER BY average_shipping_days;


-- 9. Top 10 Most Profitable Products
-- Purpose: Identify the ten products generating the highest total profit.

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- 10. Top 10 Loss-Making Products
-- Purpose: Identify products with the lowest total profit.

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit ASC
LIMIT 10;


-- 11. Subcategory Profitability by Region
-- Purpose: Compare subcategory profits across different regions.

SELECT
    region,
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY region, sub_category
ORDER BY region, total_profit DESC;