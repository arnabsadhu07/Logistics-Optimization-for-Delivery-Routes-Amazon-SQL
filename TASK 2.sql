-- Calculate delivery delay (in days) for each order
SELECT Order_ID, Expected_Delivery_Date, Actual_Delivery_Date,
  DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delivery_Delay_Days
FROM Orders;
-- Find Top 10 delayed routes based on average delay days. 
select route_id, 
          avg(DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date)) AS Delivery_Delay_Days
         FROM Orders group by route_id 
         order by Delivery_Delay_Days desc limit 10;
-- Use window functions to rank all orders by delay within each warehouse. 
SELECT Order_ID, Warehouse_ID, Customer_ID, 
    DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delay_Days,
    dense_rank() OVER (PARTITION BY Warehouse_ID 
    ORDER BY DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) asc) 
    AS Delay_Rank FROM Orders;

