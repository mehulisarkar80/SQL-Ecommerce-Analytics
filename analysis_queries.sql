-- Business Analytics Queries

-- 1. Total Revenue and Completed Order Count (Delivered Orders Only)
SELECT 
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    SUM(oi.quantity * p.unit_price) AS total_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- 2. Category-Wise Revenue and Units Sold
SELECT 
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * p.unit_price) AS category_revenue
FROM order_items oi
INNER JOIN orders o ON oi.order_id = o.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 3. High-Value Customers (Total Spending Greater Than Rs. 4,000)
SELECT 
    c.customer_id,
    c.full_name,
    c.city,
    SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.full_name, c.city
HAVING SUM(oi.quantity * p.unit_price) > 4000
ORDER BY total_spent DESC;

-- 4. Inactive Customers Who Have Never Placed an Order (LEFT JOIN)
SELECT 
    c.customer_id,
    c.full_name,
    c.email,
    c.signup_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 5. Top-Selling Product Within Each Category (CTE + Window Function)
WITH product_sales AS (
    SELECT 
        p.category,
        p.product_name,
        SUM(oi.quantity) AS units_sold,
        RANK() OVER (PARTITION BY p.category ORDER BY SUM(oi.quantity) DESC) AS category_rank
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    INNER JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, units_sold
FROM product_sales
WHERE category_rank = 1;

-- 6. Customer Spending Tier Classification (CASE Expression)
SELECT 
    c.full_name,
    COALESCE(SUM(oi.quantity * p.unit_price), 0) AS net_spend,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * p.unit_price), 0) >= 7000 THEN 'Platinum'
        WHEN COALESCE(SUM(oi.quantity * p.unit_price), 0) >= 4000 THEN 'Gold'
        WHEN COALESCE(SUM(oi.quantity * p.unit_price), 0) > 0 THEN 'Silver'
        ELSE 'New / Inactive'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status <> 'Cancelled'
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.full_name
ORDER BY net_spend DESC;

-- 7. Products Priced Above Average Unit Price (Subquery)
SELECT 
    product_id,
    product_name,
    category,
    unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- 8. Low-Stock Inventory Alert (Stock Less Than 15 Units)
SELECT 
    product_id,
    product_name,
    category,
    stock_qty
FROM products
WHERE stock_qty < 15
ORDER BY stock_qty ASC;