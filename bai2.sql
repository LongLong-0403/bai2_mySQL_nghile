CREATE DATABASE MINI_MART;
USE MINI_MART;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(255) NOT NULL,
    customer_type VARCHAR(20) NOT NULL
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type)
VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'Hai Duong', 'Normal'),
('Hoang Van E', '0905555555', 'Nam Dinh', 'Normal'),
('Do Thi F', '0906666666', 'Thai Binh', 'Normal'),
('Vu Van G', '0907777777', 'Bac Ninh', 'Normal');

INSERT INTO products (product_name, category, price, stock)
VALUES
('Sua tuoi', 'Do uong', 30000, 50),
('Banh mi', 'Thuc pham', 15000, 100),
('Mi tom', 'Thuc pham', 5000, 200),
('Nuoc ngot', 'Do uong', 12000, 80),
('Dau goi', 'My pham', 75000, 40),
('Sua tam', 'My pham', 85000, 30),
('Ca phe', 'Do uong', 45000, 60),
('Banh quy', 'Thuc pham', 25000, 70),
('Kem danh rang', 'My pham', 35000, 0),
('Tra xanh', 'Do uong', 20000, 90);

INSERT INTO orders (customer_id, order_date, status)
VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-03', 'completed'),
(3, '2026-04-05', 'cancelled'),
(4, '2026-04-07', 'completed'),
(5, '2026-04-10', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price)
VALUES
(1, 1, 2, 60000),
(1, 2, 3, 45000),
(1, 4, 1, 12000),
(2, 3, 5, 25000),
(2, 5, 1, 75000),
(3, 6, 2, 170000),
(3, 7, 1, 45000),
(4, 8, 2, 50000),
(4, 10, 3, 60000),
(5, 1, 5, 150000),
(5, 9, 1, 35000),
(5, 2, 2, 30000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT *
FROM products
WHERE category = 'Nước giải khát'
AND price BETWEEN 10000 AND 50000
AND stock > 0;

SELECT *
FROM customers
WHERE full_name LIKE 'Nguyen%'
OR address = 'Ha Noi';

SELECT o.id AS ma_don,
       o.order_date AS ngay_mua,
       o.status AS trang_thai,
       c.full_name AS ten_khach_hang
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT c.full_name AS ten_khach_hang,
       o.order_date AS ngay_mua,
       p.product_name AS ten_san_pham,
       od.quantity AS so_luong_mua,
       p.price AS don_gia
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id;

SELECT *
FROM customers
WHERE id NOT IN (
    SELECT customer_id
    FROM orders
);