CREATE INDEX idx_orders_status ON Orders(status);
CREATE INDEX idx_orders_time ON Orders(order_time);
CREATE INDEX idx_orderitems_menu ON OrderItems(menu_item_id);
CREATE INDEX idx_assign_driver ON OrderAssignments(driver_id);
