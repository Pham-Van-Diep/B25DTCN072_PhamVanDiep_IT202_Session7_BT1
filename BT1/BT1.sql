create database bt1;
use bt1;

-- 1. Tạo bảng
CREATE TABLE Courses (
    id INT,
    title VARCHAR(100),
    price DECIMAL(10,2),
    instructor_id INT
);

-- 2. Chèn dữ liệu mẫu
INSERT INTO Courses VALUES 
(1, 'SQL căn bản', 500.000, 5),
(2, 'Lập trình C++', 800.000, 5),
(3, 'JavaScript Pro', 500.000, 10),
(4, 'Kế toán thực hành', 1200.000, 15),
(5, 'Design Patterns', 800.000, 20);

SELECT 
    *
FROM
    Courses
WHERE
    price IN (SELECT 
            price
        FROM
            Courses
        WHERE
            instructor_id = 5);