-- أ) Trigger: خصم الكمية تلقائياً من مخزون الفرع بمجرد إضافة منتج للفاتورة
DELIMITER //
CREATE TRIGGER trg_deduct_inventory_after_sale
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    DECLARE v_branch_id INT;
    SELECT branch_id INTO v_branch_id FROM orders WHERE order_id = NEW.order_id;
    
    UPDATE branch_inventory
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE branch_id = v_branch_id AND product_id = NEW.product_id;
END //
DELIMITER ;

-- ب) تقرير النواقص 
CREATE VIEW v_low_stock_alerts AS
SELECT 
    b.branch_name,
    b.city,
    p.sku,
    p.product_name,
    bi.stock_quantity,
    bi.min_threshold
FROM branch_inventory bi
JOIN branches b ON bi.branch_id = b.branch_id
JOIN products p ON bi.product_id = p.product_id
WHERE bi.stock_quantity <= bi.min_threshold;

-- ج) استعلام تحليلي: صافي الربح والمبيعات لكل فرع خلال الشهر الحالي
SELECT 
    b.branch_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.sold_price) AS total_revenue,
    SUM(oi.quantity * (oi.sold_price - p.cost_price)) AS net_profit
FROM orders o
JOIN branches b ON o.branch_id = b.branch_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'completed'
  AND MONTH(o.order_date) = MONTH(CURRENT_DATE())
  AND YEAR(o.order_date) = YEAR(CURRENT_DATE())
GROUP BY b.branch_id, b.branch_name
ORDER BY net_profit DESC;
