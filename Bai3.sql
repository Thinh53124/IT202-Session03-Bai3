CREATE DATABASE bai3Ses3;
USE bai3Ses3;
-- DROP DATABASE bai3Ses3;

CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
Status ENUM ("Active", "Locked"),
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)
);	

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyen Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active' ),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
('Le Van C', NULL, 'Ha Noi', '2025-01-15', 'Active' ),
('Phạm Minh D', 'dpm@gmail.com', 'Ha Noi', '2024-12-01', 'Locked' ),
('Hoang An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );

DELETE FROM CUSTOMERS  
WHERE Email IS NULL OR Status = 'Locked' OR City = 'TP HCM' OR LastPurchaseDate BETWEEN '2026-01-01' AND '2026-03-31';

SELECT FullName, Email, City, LastPurchaseDate, Status FROM CUSTOMERS;

/*
Vì các lỗi gặp phải là thiếu email, sai thành phố và bị khóa tk nên đặt điều kiện để khi quét bảng sẽ xóa những trường hợp đó
*/