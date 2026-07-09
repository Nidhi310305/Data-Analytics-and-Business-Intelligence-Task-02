----Display Table values-----
SELECT * FROM orders LIMIT 3;
SELECT * FROM Customers LIMIT 3;

--INNER JOIN----------------------

SELECT 
    o."Order ID",
    o."Order Date",
    c."Customer Name",
    c.Region,
    c.Segment,
    o.Category,
    o."Total Sales",
    o.Profit
FROM orders o
INNER JOIN customers c
ON o."Customer ID" = c."Customer ID"
LIMIT 10;

--------Query 2-Total Sales by Region-------------------------

SELECT 
    c.Region,
    ROUND(SUM(o."Total Sales"), 2) AS Total_Sales
FROM orders o
INNER JOIN customers c
ON o."Customer ID" = c."Customer ID"
GROUP BY c.Region
ORDER BY Total_Sales DESC;

-- Query 3: Profit Margin by Category----------

SELECT 
    o.Category,
    ROUND(SUM(o.Profit)/SUM(o."Total Sales")*100, 2) AS Profit_Margin_Percent
FROM orders o
GROUP BY o.Category
ORDER BY Profit_Margin_Percent DESC;

-- Query 4: Top 5 Customers by Revenue-----

SELECT 
    c."Customer Name",
    ROUND(SUM(o."Total Sales"), 2) AS Total_Revenue
FROM orders o
INNER JOIN customers c
ON o."Customer ID" = c."Customer ID"
GROUP BY c."Customer Name"
ORDER BY Total_Revenue DESC
LIMIT 5;

-- Left Join: All customers including those with no orders

SELECT 
    c."Customer Name",
    c.Region,
    c.Segment,
    COUNT(o."Order ID") AS Total_Orders,
    ROUND(SUM(o."Total Sales"), 2) AS Total_Revenue
FROM customers c
LEFT JOIN orders o
ON c."Customer ID" = o."Customer ID"
GROUP BY c."Customer Name"
ORDER BY Total_Revenue DESC
LIMIT 10;
Query 5: Monthly Sales Trend-----
SELECT 
    substr(o."Order Date", 4, 2) AS Month,
    ROUND(SUM(o."Total Sales"), 2) AS Monthly_Sales
FROM orders o
GROUP BY Month
ORDER BY CAST(Month AS INTEGER);

