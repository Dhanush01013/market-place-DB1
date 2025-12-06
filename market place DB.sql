CREATE DATABASE MarketplaceXDB;
USE MarketplaceXDB;

CREATE TABLE Users (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) UNIQUE,
  email VARCHAR(100),
  city VARCHAR(50),
  signup_date DATE,
  is_buyer BOOLEAN DEFAULT TRUE);

CREATE TABLE Sellers (
  seller_id INT PRIMARY KEY AUTO_INCREMENT,
  seller_name VARCHAR(100),
  gstin VARCHAR(20),
  city VARCHAR(50),
  joined DATE);

CREATE TABLE Products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  seller_id INT,
  sku VARCHAR(30) UNIQUE,
  title VARCHAR(150),
  category VARCHAR(50),
  price DECIMAL(10,2),
  attributes JSON,            
  created_at DATE,
  FOREIGN KEY (seller_id) REFERENCES Sellers(seller_id));

CREATE TABLE Inventory (
  inventory_id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT,
  quantity INT,
  warehouse VARCHAR(100),
  last_restock DATE,
  FOREIGN KEY (product_id) REFERENCES Products(product_id));

CREATE TABLE Orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  order_date DATE,
  order_status VARCHAR(30),
  total_amount DECIMAL(10,2),
  shipping_address VARCHAR(200),
  coupon_code VARCHAR(30),
  FOREIGN KEY (user_id) REFERENCES Users(user_id));

CREATE TABLE OrderItems (
  order_item_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  product_id INT,
  qty INT,
  unit_price DECIMAL(10,2),
  seller_id INT,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id),
  FOREIGN KEY (seller_id) REFERENCES Sellers(seller_id));

CREATE TABLE Payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  amount DECIMAL(10,2),
  method VARCHAR(30),
  payment_date DATE,
  status VARCHAR(30),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id));

CREATE TABLE Shipments (
  shipment_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  shipped_date DATE,
  delivered_date DATE,
  carrier VARCHAR(50),
  tracking_no VARCHAR(80),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id));

CREATE TABLE Reviews (
  review_id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT,
  user_id INT,
  rating TINYINT,
  comment VARCHAR(500),
  review_date DATE,
  FOREIGN KEY (product_id) REFERENCES Products(product_id),
  FOREIGN KEY (user_id) REFERENCES Users(user_id));

CREATE TABLE Coupons (
  coupon_code VARCHAR(30) PRIMARY KEY,
  discount_pct INT,
  min_order DECIMAL(10,2),
  valid_from DATE,
  valid_to DATE);

CREATE TABLE Returns (
  return_id INT PRIMARY KEY AUTO_INCREMENT,
  order_item_id INT,
  filed_date DATE,
  reason VARCHAR(200),
  refund_amount DECIMAL(10,2),
  status VARCHAR(30),
  FOREIGN KEY (order_item_id) REFERENCES OrderItems(order_item_id));

  INSERT INTO Users (username, email, city, signup_date, is_buyer) VALUES
('dhanush_m','dhanush.m@example.com','Kollam','2024-01-10', TRUE),
('anita92','anita92@gmail.com','Delhi','2023-11-05', TRUE),
('seller_angad','angad.store@example.com','Mumbai','2022-09-20', FALSE),
('raj_b','raj_b@mail.com','Bangalore','2024-03-18', TRUE),
('tara_p','tara.patel@example.com','Ahmedabad','2024-02-02', TRUE);

select * from users;

INSERT INTO Sellers (seller_name, gstin, city, joined) VALUES
('Angad Electronics','33ABCDE1234F1Z5','Mumbai','2022-09-21'),
('GreenHome Decor','27GHDEC5678K2Z2','Pune','2023-05-11'),
('PocketGadgets','07PGAD9012L1Z9','Bangalore','2021-12-01');


INSERT INTO Coupons (coupon_code, discount_pct, min_order, valid_from, valid_to) VALUES
('WELCOME10', 10, 500.00, '2024-01-01', '2025-01-01'),
('HOME20', 20, 2000.00, '2024-03-01', '2024-12-31');

INSERT INTO Orders (user_id, order_date, order_status, total_amount, shipping_address, coupon_code) VALUES
(1,'2024-06-05','Delivered',56998.00,'Kollam - Near Bus Stand','WELCOME10'),
(2,'2024-06-12','Shipped',1299.00,'Delhi - Sector 14',NULL),
(4,'2024-07-02','Processing',7198.00,'Bangalore - Indiranagar','HOME20'),
(5,'2024-07-10','Delivered',2499.00,'Ahmedabad - Navrangpura',NULL);

INSERT INTO Payments (order_id, amount, method, payment_date, status) VALUES
(1, 56998.00, 'Card', '2024-06-05','Success'),
(2, 1299.00, 'UPI', '2024-06-12','Success'),
(3, 7198.00, 'Card', '2024-07-02','Pending'),
(4, 2499.00, 'NetBanking', '2024-07-10','Success');



select * from payments;

select * from orders;

select * from coupons;
  
  
  
  
  
