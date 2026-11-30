SELECT
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT [Order ID]) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned;

SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM retail_superstore_cleaned
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    YEAR([Order Date]) AS Sales_Year,
    MONTH([Order Date]) AS Sales_Month_Number,
    DATENAME(MONTH, [Order Date]) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM retail_superstore_cleaned
GROUP BY YEAR([Order Date]), MONTH([Order Date]), DATENAME(MONTH, [Order Date])
ORDER BY Sales_Year, Sales_Month_Number;

SELECT
    YEAR([Order Date]) AS Sales_Year,
    SUM(Sales) AS Total_Sales
FROM retail_superstore_cleaned
GROUP BY YEAR([Order Date])
ORDER BY Sales_Year;

SELECT
    YEAR([Order Date]) AS Sales_Year,
    DATEPART(QUARTER, [Order Date]) AS Sales_Quarter,
    SUM(Sales) AS Total_Sales
FROM retail_superstore_cleaned
GROUP BY YEAR([Order Date]), DATEPART(QUARTER, [Order Date])
ORDER BY Sales_Year, Sales_Quarter;

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM retail_superstore_cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY State
ORDER BY Total_Sales DESC;

SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM retail_superstore_cleaned
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT
    [Ship Mode],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM retail_superstore_cleaned
GROUP BY [Ship Mode]
ORDER BY Total_Sales DESC;

SELECT TOP 10
    [Product Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM retail_superstore_cleaned
GROUP BY [Product Name]
ORDER BY Total_Sales DESC;

SELECT
    Category,
    [Sub-Category],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY Category, [Sub-Category]
ORDER BY Category, Total_Sales DESC;

SELECT
    YEAR([Order Date]) AS Sales_Year,
    MONTH([Order Date]) AS Sales_Month_Number,
    DATENAME(MONTH, [Order Date]) AS Sales_Month,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY YEAR([Order Date]), MONTH([Order Date]), DATENAME(MONTH, [Order Date])
ORDER BY Sales_Year, Sales_Month_Number;

SELECT
    YEAR([Order Date]) AS Sales_Year,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY YEAR([Order Date])
ORDER BY Sales_Year;

SELECT
    [Ship Mode],
    AVG(CAST([Shipping Days] AS DECIMAL(10, 2))) AS Average_Shipping_Days
FROM retail_superstore_cleaned
GROUP BY [Ship Mode]
ORDER BY Average_Shipping_Days;

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    CAST(100.0 * SUM(Profit) / NULLIF(SUM(Sales), 0) AS DECIMAL(10, 2)) AS Profit_Margin_Percentage
FROM retail_superstore_cleaned;

SELECT
    Region,
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY Region, Category
ORDER BY Region, Total_Sales DESC;

SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order ID]) AS Total_Orders
FROM retail_superstore_cleaned
GROUP BY State
ORDER BY Total_Profit DESC;

SELECT
    Segment,
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM retail_superstore_cleaned
GROUP BY Segment, Category
ORDER BY Segment, Total_Sales DESC;
