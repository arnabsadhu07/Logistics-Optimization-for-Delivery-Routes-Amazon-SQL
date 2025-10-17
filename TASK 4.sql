-- Find the top 3 warehouses with the highest average processing time
SELECT Warehouse_ID, ROUND(AVG(Processing_Time_Min),2) AS Avg_Processing_Time_Days
FROM warehouses GROUP BY Warehouse_ID
ORDER BY Avg_Processing_Time_Days DESC
LIMIT 3;

-- ● Calculate total vs. delayed shipments for each warehouse.
SELECT w.Warehouse_ID, w.Location, COUNT(o.Order_ID) AS Total_Shipments,
    SUM(CASE WHEN o.Actual_Delivery_Date > o.Expected_Delivery_Date THEN 1 
	ELSE 0 END) AS Delayed_Shipments
FROM Warehouses w JOIN Orders o ON w.Warehouse_ID = o.Warehouse_ID
GROUP BY w.Warehouse_ID, w.Location;

-- ● Use CTEs to find bottleneck warehouses where processing time > global average.
WITH GlobalAvg AS (
    SELECT ROUND(AVG(Processing_Time_Min), 2) AS Avg_Processing_Time
    FROM Warehouses)
SELECT w.Warehouse_ID, w.Location, w.Processing_Time_Min, g.Avg_Processing_Time
FROM Warehouses w
JOIN GlobalAvg g ON 1=1
WHERE w.Processing_Time_Min > g.Avg_Processing_Time;
