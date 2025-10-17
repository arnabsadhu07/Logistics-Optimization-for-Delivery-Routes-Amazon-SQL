SELECT r.Route_ID,
r.Start_Location, r.End_Location,
-- 1️ Average delivery time in days
ROUND(AVG(DATEDIFF(o.Actual_Delivery_Date, o.Order_Date)), 2) AS Avg_Delivery_Time_Days FROM Routes r
JOIN Orders o ON r.Route_ID = o.Route_ID 
GROUP BY r.Route_ID, r.Start_Location, r.End_Location ;

SELECT Route_ID, Start_Location, End_Location,
-- 2️ Average traffic delay
ROUND(AVG(Traffic_Delay_Min), 2) AS Avg_Traffic_Delay_Min
FROM Routes 
GROUP BY Route_ID, Start_Location, End_Location;

SELECT Route_ID,
Start_Location, End_Location,
-- 3️ Distance-to-time efficiency ratio
ROUND(Distance_KM / Average_Travel_Time_Min, 2) AS Distance_Time_Efficiency
FROM Routes;

-- Identify 3 routes with the worst efficiency ratio.
SELECT Route_ID, Start_Location,
    End_Location, Distance_KM,
    Average_Travel_Time_Min,
    ROUND(Distance_KM / Average_Travel_Time_Min, 2) AS Efficiency_Ratio
FROM Routes ORDER BY Efficiency_Ratio ASC LIMIT 3;

-- ● Find routes with >20% delayed shipments.
SELECT r.Route_ID, r.Start_Location, r.End_Location,
    COUNT(o.Order_ID) AS Total_Orders, SUM(CASE 
        WHEN o.Actual_Delivery_Date > o.Expected_Delivery_Date THEN 1 
        ELSE 0 END) AS Delayed_Orders, ROUND(SUM(CASE 
        WHEN o.Actual_Delivery_Date > o.Expected_Delivery_Date THEN 1 
        ELSE 0 END) / COUNT(o.Order_ID) * 100, 2) AS Delay_Percentage
FROM Routes r JOIN Orders o ON r.Route_ID = o.Route_ID
GROUP BY r.Route_ID, r.Start_Location, r.End_Location
HAVING Delay_Percentage > 20;

-- ● Recommend potential routes for optimization.
SELECT 
    r.Route_ID,
    r.Start_Location,
    r.End_Location,
    ROUND(AVG(DATEDIFF(o.Actual_Delivery_Date, o.Order_Date)), 2) AS Avg_Delivery_Time_Days,
    ROUND(AVG(r.Traffic_Delay_Min), 2) AS Avg_Traffic_Delay_Min,
    ROUND(r.Distance_KM / r.Average_Travel_Time_Min, 2) AS Efficiency_Ratio
FROM Routes r
JOIN Orders o ON r.Route_ID = o.Route_ID
GROUP BY r.Route_ID, r.Start_Location, r.End_Location, r.Distance_KM, r.Average_Travel_Time_Min
HAVING 
    Avg_Delivery_Time_Days > 5 OR
    Avg_Traffic_Delay_Min > 30 OR
    Efficiency_Ratio < 0.5
ORDER BY Avg_Delivery_Time_Days DESC, Avg_Traffic_Delay_Min DESC;

