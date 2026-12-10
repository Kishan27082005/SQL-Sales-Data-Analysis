

-- =============================================
-- Project: Sales Data Analysis
-- File: Advanced SQL Concepts
-- Database: SalesAnalysisDB
-- =============================================

USE SalesAnalysisDB;
GO

-- 1. Classify records based on Profit

SELECT
    Order_ID,
    Product_Name,
    Sales,
    Profit,
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit = 0 THEN 'Break-even'
        ELSE 'Unknown'
    END AS Profit_Status
FROM dbo.SalesData_Cleaned;

--Count records by Profit Status

SELECT
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit = 0 THEN 'Break-even'
        ELSE 'Unknown'
    END AS Profit_Status,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.SalesData_Cleaned
GROUP BY
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit = 0 THEN 'Break-even'
        ELSE 'Unknown'
    END
ORDER BY Total_Records DESC;


--Find products with above-average sales

SELECT
    Product_Name,
    SUM(Sales) AS Total_Product_Sales
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name
HAVING SUM(Sales) >
(
    SELECT AVG(Product_Total_Sales)
    FROM
    (
        SELECT SUM(Sales) AS Product_Total_Sales
        FROM dbo.SalesData_Cleaned
        GROUP BY Product_Name
    ) AS Product_Summary
)
ORDER BY Total_Product_Sales DESC;

--Next concept: CTE (Common Table Expression)
-- 4. Category Performance Using CTE

WITH CategorySummary AS
(
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        COUNT(DISTINCT Order_ID) AS Total_Orders
    FROM dbo.SalesData_Cleaned
    GROUP BY Category
)

SELECT *
FROM CategorySummary
ORDER BY Total_Sales DESC;



-- 5. ROW_NUMBER() - Rank Products by Sales

SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    ROW_NUMBER() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Row_Num
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name;

-- 7. DENSE_RANK() - Rank Products by Sales

SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Dense_Sales_Rank
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name;

-- 8. Rank Products Separately by Category

SELECT
    Category,
    Product_Name,
    SUM(Sales) AS Total_Sales,
    RANK() OVER (
        PARTITION BY Category
        ORDER BY SUM(Sales) DESC
    ) AS Category_Rank
FROM dbo.SalesData_Cleaned
GROUP BY
    Category,
    Product_Name
ORDER BY
    Category,
    Category_Rank;

-- 9. Classify Products by Sales Performance

SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    CASE
        WHEN SUM(Sales) > 10000 THEN 'High'
        WHEN SUM(Sales) >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS Sales_Performance
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC;
