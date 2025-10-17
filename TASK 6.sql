 
--  For each order, list the last checkpoint and time.
SELECT st.Order_ID,st.Checkpoint,st.Checkpoint_Time
FROM (
    SELECT Order_ID,Checkpoint,Checkpoint_Time,
        ROW_NUMBER() OVER (PARTITION BY Order_ID ORDER BY Checkpoint_Time DESC) AS rn
    FROM shipment_tracking_table
) st
WHERE st.rn = 1
ORDER BY st.Order_ID;

--  Find the most common delay reasons (excluding None).
SELECT Delay_Reason,COUNT(*) AS Delay_Count
FROM shipment_tracking_table
WHERE Delay_Reason != 'None'
GROUP BY Delay_Reason
ORDER BY Delay_Count DESC;

--  Identify orders with >2 delayed checkpoints. 
SELECT Order_ID,COUNT(*) AS Delayed_Checkpoints_Count
FROM shipment_tracking_table
WHERE Delay_Reason != 'None'
GROUP BY Order_ID
HAVING COUNT(*) > 2
ORDER BY Delayed_Checkpoints_Count DESC;   