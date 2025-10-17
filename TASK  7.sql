-- Average Delivery Delay per Region (Start_Location)
SELECT r.Start_Location,
    ROUND(AVG(Datediff(o.Actual_Delivery_Date,o.Expected_Delivery_Date)), 2) AS Avg_Delivery_Delay_Days
FROM Orders o
JOIN routes r ON o.Route_ID = r.Route_ID
WHERE o.Actual_Delivery_Date IS NOT NULL AND o.Expected_Delivery_Date IS NOT NULL
GROUP BY r.Start_Location;
-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100. 
SELECT 
    ROUND(
        (SUM(CASE WHEN o.Actual_Delivery_Date <= o.Expected_Delivery_Date THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS OnTime_Delivery_Percentage
FROM Orders o;
-- Average Traffic Delay per Route
SELECT Route_ID, ROUND(AVG(Traffic_Delay_Min), 2) AS Avg_Traffic_Delay_Min
FROM routes GROUP BY Route_ID;


