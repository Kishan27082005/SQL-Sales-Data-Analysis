

-- =============================================
-- Project: Sales Data Analysis
-- File: Business Analysis
-- Database: SalesAnalysisDB
-- =============================================

USE SalesAnalysisDB;
GO

-- 1. Top 10 Most Profitable Products

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name
ORDER BY Total_Profit DESC;

-- 2. Top 10 Loss-Making Products

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.SalesData_Cleaned
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;

-- 3. Regional Performance Analysis

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin_Percentage
FROM dbo.SalesData_Cleaned
GROUP BY Region
ORDER BY Total_Profit DESC;

-- 4. Top 10 Most Profitable Customers

SELECT TOP 10
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.SalesData_Cleaned
GROUP BY Customer_Name
ORDER BY Total_Profit DESC;

-- 5. Segment Performance Analysis

SELECT
    Segment,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin_Percentage
FROM dbo.SalesData_Cleaned
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 6. Monthly Sales and Profit Trends

    SELECT
        YEAR(Order_Date) AS Sales_Year,
        MONTH(Order_Date) AS Sales_Month,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        COUNT(DISTINCT Order_ID) AS Total_Orders
    FROM dbo.SalesData_Cleaned
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
    ORDER BY
        Sales_Year,
        Sales_Month;

        -- 7. Discount Impact Analysis

SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.20 THEN 'Low Discount'
        WHEN Discount <= 0.50 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS Discount_Category,

    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,

    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin_Percentage

FROM dbo.SalesData_Cleaned

GROUP BY
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.20 THEN 'Low Discount'
        WHEN Discount <= 0.50 THEN 'Medium Discount'
        ELSE 'High Discount'
    END

ORDER BY Total_Records DESC;