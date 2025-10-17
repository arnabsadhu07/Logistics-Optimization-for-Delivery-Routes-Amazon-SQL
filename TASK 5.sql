-- ● Rank warehouses based on on-time delivery percentage.
SELECT o.Warehouse_ID, COUNT(o.Order_ID) AS Total_Orders,
    SUM(CASE WHEN o.Actual_Delivery_Date <= o.Expected_Delivery_Date THEN 1 ELSE 0 END) AS OnTime_Orders,
    ROUND(SUM(CASE WHEN o.Actual_Delivery_Date <= o.Expected_Delivery_Date THEN 1 ELSE 0 END) / COUNT(o.Order_ID) * 100, 2) AS OnTime_Percentage,
    RANK() OVER (ORDER BY SUM(CASE WHEN o.Actual_Delivery_Date <= o.Expected_Delivery_Date THEN 1 ELSE 0 END) / COUNT(o.Order_ID) DESC) AS Delivery_Rank
FROM Orders o JOIN Warehouses w ON o.Warehouse_ID = w.Warehouse_ID
GROUP BY o.Warehouse_ID, w.Location ORDER BY Warehouse_ID ASC;

-- ● Rank agents (per route) by on-time delivery percentage
SELECT *,RANK() OVER (PARTITION BY Route_ID ORDER BY On_Time_Percentage DESC) AS Route_Rank
FROM Deliveryagents;

-- ● Find agents with on-time % < 80%.
select * from deliveryagents where on_time_percentage>80;

-- ● Compare average speed of top 5 vs bottom 5 agents using subqueries.
SELECT 'Top 5 Agents' AS Group_Label,
    ROUND(AVG(Avg_Speed_KM_HR), 2) AS Avg_Speed
FROM (SELECT Avg_Speed_KM_HR FROM Deliveryagents
    ORDER BY On_Time_Percentage DESC
    LIMIT 5) AS TopAgents
UNION ALL
SELECT 'Bottom 5 Agents' AS Group_Label,
    ROUND(AVG(Avg_Speed_KM_HR), 2) AS Avg_Speed
FROM (SELECT Avg_Speed_KM_HR FROM Deliveryagents
    ORDER BY On_Time_Percentage ASC 
    LIMIT 5) AS BottomAgents;
    
