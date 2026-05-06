-- Hướng 1 (Lọc trễ - Bad Practice):
-- Gom toàn bộ dữ liệu (bao gồm cả đơn COMPLETED, CANCELLED, FAILED...)
-- Sau đó mới dùng HAVING để lọc
-- Nhược điểm:
-- + Tốn RAM vì phải lưu nhiều nhóm dữ liệu lớn
-- + Tốn CPU do phải tính toán trên dữ liệu không cần thiết
-- + Hiệu năng chậm khi dữ liệu lớn

SELECT hotel_id,
       COUNT(*) AS total_completed,
       AVG(total_price) AS avg_revenue
FROM Bookings
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;


-- Hướng 2 (Lọc sớm - Clean Code):
-- Dùng WHERE status = 'COMPLETED' để loại bỏ dữ liệu không cần ngay từ đầu
-- Sau đó mới GROUP BY và dùng HAVING để lọc điều kiện
-- Ưu điểm:
-- + Giảm số lượng dữ liệu cần xử lý
-- + Tiết kiệm RAM và CPU
-- + Tăng tốc độ truy vấn

SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;