USE masala_ai_demo;

-- SUM implicitly converts the VARCHAR amounts to numbers.
-- GROUP BY uses the original city labels, including blanks.
SELECT
    City,
    SUM(Total_Amount) AS total_revenue,
    SUM(Profit) AS total_profit
FROM stg_masala_orders
GROUP BY City
ORDER BY total_revenue DESC, City;

-- Profit is VARCHAR, so this ranks the stored text lexicographically.
SELECT
    Order_ID,
    City,
    Profit
FROM stg_masala_orders
ORDER BY Profit DESC, Order_ID
LIMIT 5;
