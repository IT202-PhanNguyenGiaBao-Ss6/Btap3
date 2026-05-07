CREATE DATABASE b3_ss6;
USE b3_ss6;

-- Để hàm SUM() (hoặc COUNT()) chỉ đếm các đơn bị hủy trong cùng một nhóm user_id mà bỏ qua các đơn khác, ta cần lồng ghép cấu trúc CASE WHEN vào trong hàm tổng hợp. Logic là: Duyệt qua từng dòng, nếu gặp trạng thái CANCELLED thì gán giá trị 1 (để cộng vào tổng), nếu không thì gán 0.

-- Cach sua
SELECT user_id
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 
   AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
