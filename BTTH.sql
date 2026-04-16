CREATE DATABASE btth_session3;
USE btth_session3;

CREATE TABLE products(
	products_id VARCHAR(10) PRIMARY KEY,
    products_name VARCHAR(50) NOT NULL,
    products_size ENUM('S','M','L','XL') NULL,
    products_price DECIMAL(10,2) NOT NULL
);

INSERT INTO products (products_id, products_name, products_size, products_price)
VALUES
	("P01","Áo sơ mi trắng","L",250000),
	("P02","Quần Jean xanh","M",450000),
    ("P03","Áo thun basic","XL",150000),
    ("P04","Áo hoodie",NULL,-200000);

-- Thay đổi thực tế
UPDATE products
SET 
	products_price = 400000
WHERE 
	products_id = 'P02';

UPDATE products 
SET 
	products_price = products_price * 1.1;
    
-- Xử lí lỗi hệ thống
DELETE FROM products
WHERE products_id = 'P03';

-- Truy vấn phục vụ kinh doanh
-- Xem toàn bộ sản phẩm
SELECT products_name, products_size FROM products WHERE products_price > 300000;

DROP TABLE products;

CREATE TABLE products(
	products_id VARCHAR(10) PRIMARY KEY,
    products_name VARCHAR(50) NOT NULL,
    products_size ENUM('S','M','L','XL') NULL,
    products_price DECIMAL(10,2) NOT NULL
);


