-- Giải pháp kiến trúc: Giải thích tác dụng của việc đặt một Scalar Subquery (Truy vấn lồng đơn trị) ngay bên trong mệnh đề SELECT. 
-- Tại sao nó giải quyết được bài toán vừa xem chi tiết, vừa xem tổng quan này?
-- Tác dụng của việc đặt một Scalar Subquery ngay bên trong Select là: Vì scalar subquery trả về một giá trị duy nhất nên khi đặt trong select
-- nó có thể dùng làm dữ liệu trung gian để giải quyết vấn đề hiển thị của select hoặc của một tác vụ điều kiện của câu lệnh truy vấn
-- Nó giải quyết được bài toán vừa xem chi tiết, vừa xem tổng quan này là vì: Nó trả về giá trị duy nhất là giá trị trung bình dùng để làm dữ
-- liệu trung gian để tính độ lệch giữa giá khóa học so với giá trung bình trên sàn nên nó có thể tạo ra cột chi tiết sự chênh lệch lẫn cả 
-- coi được các thông tin ở trong bảng courses

-- Thực thi: Viết câu lệnh SQL hoàn chỉnh tính toán được cột Price_Difference theo đúng yêu cầu của Giám đốc.
CREATE DATABASE course_price;
USE course_price;

CREATE TABLE courses (
	id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL UNIQUE,
    price DECIMAL(12,2) NOT NULL DEFAULT 0
);

INSERT INTO courses (title, price) VALUES ('Python', 3000000), ('JavaScript', 4000000), ('HTML', 2000000);
INSERT INTO courses (title) VALUES ('CSS'), ('C cơ bản');
INSERT INTO courses (title, price) VALUES ('Frontend', 4400000), ('Backend', 4500000);

SELECT title, price, (
	SELECT (price -  avg_price)
    FROM (SELECT AVG(price) AS avg_price FROM courses) AS avg_p
) AS price_different
FROM courses