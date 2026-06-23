
   Task 6: Sales Trend Analysis Using Aggregations
   Tool: PostgreSQL
   Submitted by: R Santhiya

   Query 1: Monthly Revenue Analysis

SELECT 
    EXTRACT(YEAR FROM order_date) AS Year,
    EXTRACT(MONTH FROM order_date) AS Month,
    SUM(total_amount) AS Total_Revenue,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM orders
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY Year, Month;

 Query 2: Top 3 Months by Revenue

SELECT 
    EXTRACT(YEAR FROM order_date) AS Year,
    EXTRACT(MONTH FROM order_date) AS Month,
    SUM(total_amount) AS Total_Revenue
FROM orders
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY Total_Revenue DESC
LIMIT 3;

   Query 3: Revenue by Order Status

SELECT 
    status,
    COUNT(DISTINCT order_id) AS Order_Count,
    SUM(total_amount) AS Total_Revenue,
    AVG(total_amount) AS Avg_Revenue
FROM orders
GROUP BY status
ORDER BY Total_Revenue DESC;

  Query 4: Monthly Order Volume

SELECT 
    EXTRACT(YEAR FROM order_date) AS Year,
    EXTRACT(MONTH FROM order_date) AS Month,
    COUNT(DISTINCT order_id) AS Order_Volume,
    SUM(quantity) AS Total_Quantity,
    SUM(total_amount) AS Total_Revenue
FROM orders
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY Year, Month;

    Query 5: Customer wise Revenue Analysis

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    c.country,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(o.total_amount) AS Total_Revenue,
    AVG(o.total_amount) AS Avg_Order_Value
FROM customers c
INNER JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id,
    c.customer_name,
    c.city,
    c.country
ORDER BY Total_Revenue DESC;