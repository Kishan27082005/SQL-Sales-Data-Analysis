
-- =============================================
-- Project: Sales Data Analysis
-- File: Data Quality Checks
-- Database: SalesAnalysisDB
-- =============================================

USE SalesAnalysisDB;
GO

-- 1. Check total records
SELECT COUNT(*) AS Total_Records
FROM dbo.SalesData;

-- 2. Check unique Row_ID values
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs
FROM dbo.SalesData;

-- 3. Check missing Profit values
SELECT
    COUNT(*) AS Total_Records,
    COUNT(Profit) AS Non_Null_Profit,
    COUNT(*) - COUNT(Profit) AS Missing_Profit
FROM dbo.SalesData;