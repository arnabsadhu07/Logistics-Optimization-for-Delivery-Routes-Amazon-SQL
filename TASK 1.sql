--   Identify and delete duplicate Order_ID records.
SELECT Order_ID, COUNT(*) AS duplicate_count
FROM Orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;
DELETE FROM Orders
WHERE Order_ID NOT IN (
    SELECT MIN(Order_ID)
    FROM Orders
    GROUP BY Order_ID
);
--   Replace null Traffic_Delay_Min with the average delay for that route. 
SELECT AVG(Traffic_Delay_Min) AS avg_delay
FROM Routes WHERE Traffic_Delay_Min IS NOT NULL;
SET @avg_delay = (
  SELECT AVG(Traffic_Delay_Min) FROM Routes
  WHERE Traffic_Delay_Min IS NOT NULL);
UPDATE Routes SET Traffic_Delay_Min = @avg_delay
WHERE Traffic_Delay_Min IS NULL;
-- Convert all date columns into YYYY-MM-DD format using SQL functions.
SELECT 
  Order_ID,
  DATE_FORMAT(Order_Date, '%Y-%m-%d') AS Order_Date,
  DATE_FORMAT(Expected_Delivery_Date, '%Y-%m-%d') AS Expected_Delivery_Date,
  DATE_FORMAT(Actual_Delivery_Date, '%Y-%m-%d') AS Actual_Delivery_Date
FROM Orders;
-- Ensure that no Actual_Delivery_Date is before Order_Date (flag such records)
SELECT * FROM Orders
WHERE Actual_Delivery_Date < Order_Date;

UPDATE Orders
SET Delivery_Status = 'FLAGGED'
WHERE Actual_Delivery_Date < Order_Date;

