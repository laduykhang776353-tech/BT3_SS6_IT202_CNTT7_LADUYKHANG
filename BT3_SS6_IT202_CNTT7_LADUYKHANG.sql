-- Ý tưởng logic
-- Dùng GROUP BY user_id để gom dữ liệu theo khách hàng
-- Dùng:
-- COUNT(*) → đếm tổng số đơn
-- SUM(CASE WHEN ... THEN 1 ELSE 0 END) → chỉ đếm đơn thỏa điều kiện


-- Lệnh sql hoàn chỉnh
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
    
-- GROUP BY user_id → gom theo từng khách hàng
-- COUNT(*) >= 10 → đủ số lần đặt
-- SUM(CASE...) > 5 → số đơn hủy vượt ngưỡng
-- HAVING → lọc sau khi đã group