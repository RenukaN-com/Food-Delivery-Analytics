-- Orders per restaurant
SELECT r.name, COUNT(o.order_id) AS total_orders
FROM Orders o
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;

-- Top menu items
SELECT mi.item_name, COUNT(oi.order_item_id) AS times_ordered
FROM OrderItems oi
JOIN MenuItems mi ON oi.menu_item_id = mi.menu_item_id
GROUP BY mi.item_name
ORDER BY times_ordered DESC;

-- View outputs
SELECT * FROM vw_live_status;
SELECT * FROM vw_hourly_orders;
SELECT * FROM vw_driver_performance;
