CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255),
    nha_san_xuat VARCHAR(100),
    unit_price INT,
    stock_quantity INT
);

CREATE TABLE `Order` (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    total_amount INT,
    customer_id INT,
    note TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id VARCHAR(10),
    product_id INT,
    quantity INT,
    sale_price INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES `Order`(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Customer VALUES
(1, 'Nguyen Van A', 'a@gmail.com', '0901111111', 'HCM'),
(2, 'Tran Thi B', 'b@gmail.com', NULL, 'Ha Noi'),
(3, 'Le Van C', 'c@gmail.com', '0903333333', 'Da Nang'),
(4, 'Pham Thi D', 'd@gmail.com', '0904444444', 'Binh Duong'),
(5, 'Hoang Van E', 'e@gmail.com', '0905555555', 'HCM');

INSERT INTO Product VALUES
(1, 'MacBook Air M2', 'Apple', 30000000, 10),
(2, 'iPhone 15', 'Apple', 25000000, 15),
(3, 'Dell XPS 13', 'Dell', 20000000, 8),
(4, 'Asus ROG', 'Asus', 18000000, 12),
(5, 'HP Pavilion', 'HP', 12000000, 20);

INSERT INTO `Order` VALUES
('DH001', '2026-04-01', 50000000, 1, NULL),
('DH002', '2026-04-02', 30000000, 2, NULL),
('DH003', '2026-04-03', 25000000, 3, NULL),
('DH004', '2026-04-04', 18000000, 4, NULL),
('DH005', '2026-04-05', 12000000, 5, NULL);

INSERT INTO Order_Detail VALUES
('DH001', 1, 1, 30000000),
('DH001', 2, 1, 25000000),
('DH002', 3, 1, 20000000),
('DH003', 2, 1, 25000000),
('DH004', 4, 1, 18000000);

UPDATE Product
SET unit_price = unit_price * 1.1
WHERE nha_san_xuat = 'Apple';

DELETE FROM Customer
WHERE phone IS NULL;

SELECT *
FROM Product
WHERE unit_price >= 10000000 AND unit_price <= 20000000;

SELECT product_id
FROM Order_Detail
WHERE order_id = 'DH001';

SELECT Customer.*
FROM Customer
JOIN `Order` ON Customer.customer_id = `Order`.customer_id
JOIN Order_Detail ON `Order`.order_id = Order_Detail.order_id
JOIN Product ON Order_Detail.product_id = Product.product_id
WHERE Product.product_name = 'MacBook Air M2';