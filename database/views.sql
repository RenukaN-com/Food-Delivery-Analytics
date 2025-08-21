CREATE VIEW vw_live_status AS
SELECT status, COUNT(*) AS order_count
FROM Orders
WHERE status IN ('pending','picked_up')
GROUP BY status;

CREATE VIEW vw_hourly_orders AS
SELECT HOUR(order_time) AS hr, COUNT(*) AS orders
FROM Orders
GROUP BY HOUR(order_time);

CREATE VIEW vw_driver_performance AS
SELECT d.driver_id, d.name,
COUNT(oa.order_id) AS deliveries,
AVG(TIMESTAMPDIFF(MINUTE, oa.pickup_time, oa.delivery_time)) AS avg_mins
FROM Drivers d
JOIN OrderAssignments oa ON d.driver_id = oa.driver_id
WHERE oa.delivery_time IS NOT NULL
GROUP BY d.driver_id, d.name;
