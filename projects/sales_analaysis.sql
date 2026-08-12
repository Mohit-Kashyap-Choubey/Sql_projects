CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT
);
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Kolkata'),
(2, 'Ananya Sen', 'Delhi'),
(3, 'Arjun Mehta', 'Mumbai'),
(4, 'Priya Das', 'Kolkata'),
(5, 'Rohan Gupta', 'Bangalore'),
(6, 'Sneha Roy', 'Chennai'),
(7, 'Aman Verma', 'Delhi'),
(8, 'Ishita Singh', 'Pune'),
(9, 'Karan Patel', 'Ahmedabad'),
(10, 'Neha Kapoor', 'Mumbai'),
(11, 'Aditya Bose', 'Kolkata'),
(12, 'Riya Malhotra', 'Jaipur'),
(13, 'Sahil Khan', 'Hyderabad'),
(14, 'Tanya Agarwal', 'Bangalore'),
(15, 'Vikram Nair', 'Kochi'),
(16, 'Meera Iyer', 'Chennai'),
(17, 'Harsh Jain', 'Pune'),
(18, 'Pooja Mishra', 'Lucknow'),
(19, 'Nikhil Saha', 'Kolkata'),
(20, 'Simran Kaur', 'Chandigarh');
Select * from customers;

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Headphones', 'Electronics', 2500),
(103, 'Wireless Mouse', 'Electronics', 1200),
(104, 'Keyboard', 'Electronics', 1800),
(105, 'Monitor', 'Electronics', 14500),
(106, 'Smartphone', 'Electronics', 28000),
(107, 'T-Shirt', 'Clothing', 999),
(108, 'Jeans', 'Clothing', 1999),
(109, 'Hoodie', 'Clothing', 2499),
(110, 'Sneakers', 'Footwear', 3499),
(111, 'Backpack', 'Accessories', 1599),
(112, 'Watch', 'Accessories', 4999),
(113, 'Water Bottle', 'Accessories', 799),
(114, 'Office Chair', 'Furniture', 8999),
(115, 'Desk Lamp', 'Furniture', 1299);
Select * from products;

INSERT INTO orders VALUES
(1001, 1, '2026-01-03'),
(1002, 2, '2026-01-05'),
(1003, 3, '2026-01-08'),
(1004, 4, '2026-01-12'),
(1005, 5, '2026-01-15'),
(1006, 6, '2026-01-19'),
(1007, 7, '2026-01-22'),
(1008, 8, '2026-01-25'),
(1009, 9, '2026-01-28'),
(1010, 10, '2026-01-30'),

(1011, 1, '2026-02-02'),
(1012, 11, '2026-02-05'),
(1013, 12, '2026-02-08'),
(1014, 13, '2026-02-11'),
(1015, 14, '2026-02-14'),
(1016, 15, '2026-02-18'),
(1017, 16, '2026-02-21'),
(1018, 17, '2026-02-24'),
(1019, 18, '2026-02-26'),
(1020, 19, '2026-02-28'),

(1021, 2, '2026-03-02'),
(1022, 3, '2026-03-05'),
(1023, 4, '2026-03-07'),
(1024, 5, '2026-03-10'),
(1025, 6, '2026-03-13'),
(1026, 7, '2026-03-16'),
(1027, 8, '2026-03-19'),
(1028, 9, '2026-03-22'),
(1029, 10, '2026-03-25'),
(1030, 11, '2026-03-28'),

(1031, 1, '2026-04-01'),
(1032, 3, '2026-04-04'),
(1033, 5, '2026-04-07'),
(1034, 7, '2026-04-10'),
(1035, 9, '2026-04-13'),
(1036, 12, '2026-04-16'),
(1037, 14, '2026-04-19'),
(1038, 16, '2026-04-22'),
(1039, 18, '2026-04-25'),
(1040, 20, '2026-04-28');
select * from orders;

INSERT INTO order_items VALUES
(1001, 101, 1),
(1001, 102, 2),

(1002, 107, 2),
(1002, 108, 1),

(1003, 106, 1),
(1003, 103, 1),

(1004, 109, 2),
(1004, 113, 2),

(1005, 110, 1),
(1005, 111, 1),

(1006, 105, 1),
(1006, 104, 2),

(1007, 108, 2),
(1007, 107, 1),

(1008, 112, 1),
(1008, 113, 3),

(1009, 114, 1),
(1009, 115, 2),

(1010, 106, 1),
(1010, 102, 1),

(1011, 101, 1),
(1011, 103, 2),

(1012, 107, 3),
(1012, 109, 1),

(1013, 110, 2),
(1013, 111, 1),

(1014, 105, 1),
(1014, 102, 2),

(1015, 108, 1),
(1015, 113, 2),

(1016, 114, 1),
(1016, 115, 1),

(1017, 106, 1),
(1017, 104, 1),

(1018, 101, 1),
(1018, 112, 1),

(1019, 107, 2),
(1019, 110, 1),

(1020, 103, 2),
(1020, 113, 2),

(1021, 102, 2),
(1021, 108, 1),

(1022, 106, 1),
(1022, 109, 1),

(1023, 111, 2),
(1023, 115, 1),

(1024, 105, 1),
(1024, 104, 1),

(1025, 110, 1),
(1025, 113, 2),

(1026, 101, 1),
(1026, 102, 1),

(1027, 107, 2),
(1027, 108, 2),

(1028, 114, 1),
(1028, 111, 1),

(1029, 106, 1),
(1029, 103, 1),

(1030, 109, 2),
(1030, 112, 1),

(1031, 101, 1),
(1031, 105, 1),

(1032, 102, 3),
(1032, 103, 2),

(1033, 110, 1),
(1033, 108, 1),

(1034, 106, 1),
(1034, 107, 2),

(1035, 114, 1),
(1035, 115, 2),

(1036, 111, 1),
(1036, 113, 3),

(1037, 105, 1),
(1037, 104, 2),

(1038, 101, 1),
(1038, 112, 1),

(1039, 109, 1),
(1039, 110, 1),

(1040, 106, 1),
(1040, 102, 2);
select * from order_items;