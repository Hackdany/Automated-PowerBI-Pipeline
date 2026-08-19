-- ==============================================================================
-- ENTERPRISE DATA CLEANING & STANDARDIZATION SCRIPT
-- Purpose: Automate the extraction, transformation, and cleaning of legacy 
--          enterprise data for ingestion into Power BI.
-- Reduces manual weekly Excel compilation time by standardizing formatting, 
-- eliminating duplicates, and handling missing values programmatically.
-- ==============================================================================

WITH RawData AS (
    SELECT 
        TransactionID,
        CustomerID,
        EmployeeID,
        OrderDate,
        ShipDate,
        -- Standardize text casing and trim whitespace
        LTRIM(RTRIM(UPPER(SalesRegion))) AS SalesRegion,
        LTRIM(RTRIM(ProductCategory)) AS ProductCategory,
        Quantity,
        UnitPrice,
        DiscountAmount,
        -- Handle NULLs in status columns
        ISNULL(OrderStatus, 'PENDING') AS OrderStatus
    FROM 
        Staging.SalesData
),

DeduplicatedData AS (
    SELECT 
        *,
        -- Use Window Function to identify the most recent record per TransactionID
        ROW_NUMBER() OVER(PARTITION BY TransactionID ORDER BY OrderDate DESC) as RowNum
    FROM 
        RawData
),

CleanedData AS (
    SELECT 
        TransactionID,
        CustomerID,
        EmployeeID,
        -- Ensure dates are valid and calculate processing time
        CAST(OrderDate AS DATE) AS OrderDate,
        CAST(ShipDate AS DATE) AS ShipDate,
        DATEDIFF(day, OrderDate, ShipDate) AS DaysToShip,
        SalesRegion,
        ProductCategory,
        -- Ensure numeric accuracy and prevent negative quantities/prices
        CASE WHEN Quantity < 0 THEN 0 ELSE Quantity END AS Quantity,
        CASE WHEN UnitPrice < 0 THEN 0.00 ELSE UnitPrice END AS UnitPrice,
        ISNULL(DiscountAmount, 0) AS DiscountAmount
    FROM 
        DeduplicatedData
    WHERE 
        RowNum = 1 -- Keep only the latest unique record
        AND OrderDate <= GETDATE() -- Exclude future anomalous dates
)

-- Final Select for Power BI DirectQuery or Import
SELECT 
    TransactionID,
    CustomerID,
    EmployeeID,
    OrderDate,
    ShipDate,
    DaysToShip,
    SalesRegion,
    ProductCategory,
    Quantity,
    UnitPrice,
    DiscountAmount,
    -- Calculate Gross and Net Sales programmatically
    (Quantity * UnitPrice) AS GrossSalesAmount,
    ((Quantity * UnitPrice) - DiscountAmount) AS NetSalesAmount
FROM 
    CleanedData;
