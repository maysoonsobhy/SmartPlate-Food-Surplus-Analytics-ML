-- 1. Data Exploration: Preview sample records and total surplus row count
SELECT TOP 10 * FROM smart_plate_cleaned;
SELECT COUNT(*) AS Total_Rows
FROM smart_plate_cleaned;

-- 2. Category Performance: Total records, quantity, and monetary value per food category
SELECT Category,
COUNT(*) AS Recordes_Count,
SUM(Quantity) AS Total_Quantity,
SUM(Total_Price) AS Total_value
FROM smart_plate_cleaned
GROUP By Category
ORDER BY Total_value DESC;

-- 3. Top Stores: Top 10 store names and locations generating the highest surplus value
SELECT TOP 10 Store_Name,
Store_Location,
SUM(Total_Price) AS Total_Value
FROM smart_plate_cleaned
GROUP BY Store_Name, Store_Location
ORDER BY Total_Value DESC;

-- 4. Urgency Breakdown: Record count and total value across each urgency level
SELECT Urgency_Level,
COUNT(*) AS Item_COUNT,
SUM (Total_Price) AS Total_Value
FROM smart_plate_cleaned
GROUP BY Urgency_Level
Order BY Total_Value DESC;

-- 5. Top Item Per Store: Highest-quantity food item within each store using CTE and ROW_NUMBER
WITH StoreFood AS (SELECT Food_Name, Quantity, Store_Name,
ROW_NUMBER() OVER(PARTITION BY Store_Name
ORDER BY Quantity DESC) AS ROW_Rankk FROM smart_plate_cleaned)
SELECT Food_Name, Quantity , Store_Name
FROM STOREFOOD
WHERE Row_Rankk=1
ORDER BY Quantity DESC;

-- 6. Surplus Root Causes: Frequency, total quantity, and total value by surplus reason
SELECT Surplus_Reason,
COUNT(*) AS Recorders_Count,
SUM(Quantity) AS Total_Quantity,
SUM(Total_Price) AS Total_value
FROM smart_plate_cleaned
GROUP BY Surplus_Reason
ORDER BY Recorders_Count DESC;

-- 7. Shelf-Life Classification: Shelf-life days and status (Short vs. Long) by category and food item
WITH ShelfLifeAnalysis AS (
    SELECT 
        Category,
        Food_Name,
        Total_Price,
        DATEDIFF(day, Manufacturing_Date, Expiry_Date) AS Shelf_Life_Days,
        CASE 
            WHEN DATEDIFF(day, Manufacturing_Date, Expiry_Date) <= 7 THEN 'Short Shelf-Life'
            ELSE 'Long Shelf-Life'
        END AS Shelf_Life_Status
    FROM smart_plate_cleaned
)
SELECT 
    Category,
    Food_Name,
    Shelf_Life_Status,
    COUNT(*) AS Records_Count,
    SUM(Total_Price) AS Total_Value
FROM ShelfLifeAnalysis
GROUP BY Category, Food_Name, Shelf_Life_Status
ORDER BY Total_Value DESC;