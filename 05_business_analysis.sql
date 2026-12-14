USE masala_ai_demo;

-- Which spices are most profitable?
SELECT
    Spice_Name,
    SUM(Quantity_KG) AS total_kg,
    SUM(Total_Amount) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(100 * SUM(Profit) / NULLIF(SUM(Total_Amount), 0), 2) AS profit_margin_pct
FROM clean_masala_orders
GROUP BY Spice_Name
ORDER BY total_profit DESC, Spice_Name;

-- Which cities generate the highest revenue?
SELECT
    COALESCE(City, 'Unknown City') AS City,
    COUNT(*) AS order_count,
    SUM(Total_Amount) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM clean_masala_orders
GROUP BY COALESCE(City, 'Unknown City')
ORDER BY total_revenue DESC, City;

-- How do salespersons compare?
SELECT
    Salesperson,
    COUNT(*) AS order_count,
    SUM(Total_Amount) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(AVG(Total_Amount), 2) AS avg_order_value
FROM clean_masala_orders
GROUP BY Salesperson
ORDER BY total_revenue DESC, Salesperson;

-- What monthly trends exist in sales?
SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS sales_month,
    COUNT(*) AS order_count,
    SUM(Total_Amount) AS total_revenue,
    SUM(Profit) AS total_profit
FROM clean_masala_orders
WHERE `Date` IS NOT NULL
GROUP BY sales_month
ORDER BY sales_month;
