

-- =============================================
-- Project: Sales Data Analysis
-- File: Data Cleaning
-- Database: SalesAnalysisDB
-- =============================================

USE SalesAnalysisDB;
GO

-- 1. Create a cleaned table with the same structure
SELECT *
INTO dbo.SalesData_Cleaned
FROM dbo.SalesData
WHERE 1 = 0;
GO

-- 2. Insert distinct records, excluding exact duplicates
WITH DistinctRecords AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Order_ID, Product_ID, Order_Date, Ship_Date,
                Ship_Mode, Customer_ID, Customer_Name, Segment,
                Country_Region, City, State_Province, Postal_Code,
                Region, Category, Sub_Category, Product_Name,
                Sales, Quantity, Discount, Profit
            ORDER BY Row_ID
        ) AS rn
    FROM dbo.SalesData
)
INSERT INTO dbo.SalesData_Cleaned
SELECT
    Row_ID, Order_ID, Order_Date, Ship_Date, Ship_Mode,
    Customer_ID, Customer_Name, Segment, Country_Region,
    City, State_Province, Postal_Code, Region, Product_ID,
    Category, Sub_Category, Product_Name, Sales, Quantity,
    Discount, Profit
FROM DistinctRecords
WHERE rn = 1;
GO

-- 3. Verify cleaned record count
SELECT COUNT(*) AS Cleaned_Records
FROM dbo.SalesData_Cleaned;
GO

-- 4. Verify unique Row_ID values
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs
FROM dbo.SalesData_Cleaned;
GO


SELECT COUNT(*) AS Total_Records
FROM dbo.SalesData_Cleaned;

TRUNCATE TABLE dbo.SalesData_Cleaned;

USE SalesAnalysisDB;
GO

WITH DistinctRecords AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Order_ID, Product_ID, Order_Date, Ship_Date,
                Ship_Mode, Customer_ID, Customer_Name, Segment,
                Country_Region, City, State_Province, Postal_Code,
                Region, Category, Sub_Category, Product_Name,
                Sales, Quantity, Discount, Profit
            ORDER BY Row_ID
        ) AS rn
    FROM dbo.SalesData
)
INSERT INTO dbo.SalesData_Cleaned
SELECT
    Row_ID, Order_ID, Order_Date, Ship_Date, Ship_Mode,
    Customer_ID, Customer_Name, Segment, Country_Region,
    City, State_Province, Postal_Code, Region, Product_ID,
    Category, Sub_Category, Product_Name, Sales, Quantity,
    Discount, Profit
FROM DistinctRecords
WHERE rn = 1;


SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs
FROM dbo.SalesData_Cleaned;