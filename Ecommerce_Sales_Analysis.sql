USE ecommerce_db;
SELECT ROUND(SUM(TotalSales), 2) AS Total_Revenue
FROM online_retail;
SELECT
    Country,
    ROUND(SUM(TotalSales), 2) AS Total_Revenue
FROM online_retail
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    CustomerID,
    ROUND(SUM(TotalSales), 2) AS Total_Revenue
FROM online_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    CustomerID,
    ROUND(SUM(TotalSales), 2) AS Total_Revenue
FROM online_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    Year,
    Month,
    MonthName,
    ROUND(SUM(TotalSales), 2) AS Monthly_Revenue
FROM online_retail
GROUP BY Year, Month, MonthName
ORDER BY Year, Month;
SELECT
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(TotalSales), 2) AS Total_Revenue
FROM online_retail
GROUP BY StockCode, Description
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    COUNT(*) AS Return_Transactions,
    SUM(ABS(Quantity)) AS Returned_Quantity,
    ROUND(SUM(ABS(TotalSales)), 2) AS Return_Value
FROM online_retail
WHERE Quantity < 0;
SELECT
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(AVG(Order_Value), 2) AS Average_Order_Value
FROM (
    SELECT
        InvoiceNo,
        SUM(TotalSales) AS Order_Value
    FROM online_retail
    WHERE Quantity > 0
    GROUP BY InvoiceNo
) AS orders;