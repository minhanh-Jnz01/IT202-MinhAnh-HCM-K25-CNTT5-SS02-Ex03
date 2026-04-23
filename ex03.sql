DROP DATABASE customers;
CREATE DATABASE customers;
USE customers;

CREATE TABLE customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Age INT
);

-- Thêm ràng buộc sau khi tạo bảng
ALTER TABLE customers
ADD CONSTRAINT check_age CHECK (Age BETWEEN 0 AND 120);

ALTER TABLE customers
ADD CONSTRAINT check_email CHECK (Email LIKE '%@%.%');

-- phân tích logic
-- fullname cho phép null nghĩa là người dùng có thể không tên
-- email chưa check định dạng, được phép null và chưa check trùng
-- age không có giới hạn có thể null âm hoặc dương rất lớn