-- Sample Records for E-Commerce Database

INSERT INTO customers (customer_id, full_name, email, city, signup_date) VALUES
(1, 'Aarav Sharma', 'aarav.sharma@example.com', 'Kolkata', '2026-01-12'),
(2, 'Priya Nair', 'priya.nair@example.com', 'Bengaluru', '2026-02-05'),
(3, 'Rohan Verma', 'rohan.verma@example.com', 'Mumbai', '2026-02-19'),
(4, 'Sneha Das', 'sneha.das@example.com', 'Kolkata', '2026-03-08'),
(5, 'Vikram Joshi', 'vikram.joshi@example.com', 'Delhi', '2026-04-14'),
(6, 'Ananya Roy', 'ananya.roy@example.com', 'Pune', '2026-05-01');

INSERT INTO products (product_id, product_name, category, unit_price, stock_qty) VALUES
(101, 'Wireless Mechanical Keyboard', 'Electronics', 3200.00, 18),
(102, 'Ergonomic Wireless Mouse', 'Electronics', 1200.00, 35),
(103, 'USB-C Multiport Hub', 'Accessories', 1800.00, 12),
(104, 'Laptop Cooling Stand', 'Accessories', 1500.00, 9),
(105, 'Noise-Cancelling Headphones', 'Audio', 5500.00, 14),
(106, 'Portable Bluetooth Speaker', 'Audio', 2400.00, 25);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2026-06-02', 'Delivered'),
(1002, 2, '2026-06-05', 'Delivered'),
(1003, 1, '2026-06-18', 'Delivered'),
(1004, 3, '2026-07-03', 'Delivered'),
(1005, 4, '2026-07-11', 'Shipped'),
(1006, 2, '2026-07-22', 'Delivered'),
(1007, 5, '2026-08-04', 'Cancelled'),
(1008, 4, '2026-08-15', 'Delivered');

INSERT INTO order_items (item_id, order_id, product_id, quantity) VALUES
(1, 1001, 101, 1),
(2, 1001, 102, 1),
(3, 1002, 105, 1),
(4, 1003, 103, 2),
(5, 1004, 104, 1),
(6, 1004, 106, 2),
(7, 1005, 101, 1),
(8, 1006, 102, 2),
(9, 1006, 103, 1),
(10, 1007, 105, 1),
(11, 1008, 105, 1),
(12, 1008, 104, 1);