-- 1. Tạo Database và Schema (Áp dụng cho PostgreSQL / SQL Server)
--CREATE DATABASE session01;
-- Lưu ý: Bạn cần chuyển sang kết nối với database session05 trước khi chạy các lệnh tiếp theo
-- Ví dụ trong PostgreSQL: \c session05
-- Ví dụ trong SQL Server: USE session05;

--CREATE SCHEMA bt1;

-- ==========================================
-- 2. DDL - Tạo cấu trúc các bảng (Tables)
-- ==========================================

-- Tạo bảng products (Danh mục sản phẩm)
CREATE TABLE bt1.products (
                              product_id INT PRIMARY KEY,
                              product_name VARCHAR(150) NOT NULL,
                              category VARCHAR(100) NOT NULL
);

-- Tạo bảng orders (Đơn hàng sản phẩm)
CREATE TABLE bt1.orders (
                            order_id INT,
                            product_id INT,
                            quantity INT NOT NULL,
                            total_price INT NOT NULL, -- Có thể dùng DECIMAL(10,2) nếu giá tiền có số lẻ
                            PRIMARY KEY (order_id, product_id), -- Khóa chính tổ hợp vì một đơn hàng có thể gồm nhiều sản phẩm
                            FOREIGN KEY (product_id) REFERENCES bt1.products(product_id)
);

-- ==========================================
-- 3. DML - Chèn dữ liệu mẫu vào các bảng
-- ==========================================

-- Thêm dữ liệu vào bảng products
INSERT INTO bt1.products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');

-- Thêm dữ liệu vào bảng orders
INSERT INTO bt1.orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);
/*
 Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
Đặt bí danh cột như sau:
total_sales cho tổng doanh thu
total_quantity cho tổng số lượng
 Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
 */
SELECT
    c.category,
    SUM(o.total_price) AS total_sales,
    SUM(o.quantity) AS total_quantity
FROM
    bt1.products c
        INNER JOIN
    bt1.orders o ON c.product_id = o.product_id
GROUP BY
    c.category;
HAVING
    SUM(o.total_price) > 2000;
-- Sắp xếp kết quả theo tổng doanh thu giảm dần
-- Cách 1:
SELECT
    c.category,
    SUM(o.total_price) AS total_sales,
    SUM(o.quantity) AS total_quantity
FROM
    bt1.products c
        INNER JOIN
    bt1.orders o ON c.product_id = o.product_id
GROUP BY
    c.category
HAVING
    SUM(o.total_price) > 2000
ORDER BY
    SUM(o.total_price) DESC; -- Sắp xếp theo tổng doanh thu giảm dần
-- Cách 2:
SELECT
    c.category,
    SUM(o.total_price) AS total_sales,
    SUM(o.quantity) AS total_quantity
FROM
    bt1.products c
        INNER JOIN
    bt1.orders o ON c.product_id = o.product_id
GROUP BY
    c.category
HAVING
    SUM(o.total_price) > 2000
ORDER BY
    total_sales DESC; -- Dùng ngay bí danh total_sales giúp code ngắn gọn hơn