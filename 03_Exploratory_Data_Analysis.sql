-- =============================================
-- Project: Sales Data Analysis
-- File: Exploratory Data Analysis
-- Database: SalesAnalysisDB
-- =============================================

USE SalesAnalysisDB;
GO

-- 1. Overall Business Performance

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    AVG(Discount) AS Average_Discount
FROM dbo.SalesData_Cleaned;