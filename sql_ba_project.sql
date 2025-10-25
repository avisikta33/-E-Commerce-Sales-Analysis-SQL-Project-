-- ============================================
-- E-COMMERCE SALES ANALYSIS PROJECT
-- Business Analyst SQL Portfolio
-- ============================================

-- ============================================
-- SECTION 1: DATABASE SETUP & SAMPLE DATA
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

-- Create tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    country VARCHAR(50),
    registration_date DATE,
    customer_segment VARCHAR(20)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    cost_price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_percentage DECIMAL(5,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert sample data
INSERT INTO customers VALUES
(1, 'John Smith', 'john@email.com', 'USA', '2023-01-15', 'Premium'),
(2, 'Emma Wilson', 'emma@email.com', 'UK', '2023-02-20', 'Regular'),
(3, 'Michael Brown', 'michael@email.com', 'Canada', '2023-03-10', 'Premium'),
(4, 'Sarah Davis', 'sarah@email.com', 'USA', '2023-04-05', 'Regular'),
(5, 'David Lee', 'david@email.com', 'Australia', '2023-05-12', 'VIP');

INSERT INTO products VALUES
(101, 'Laptop Pro', 'Electronics', 1200.00, 800.00),
(102, 'Wireless Mouse', 'Electronics', 25.00, 15.00),
(103, 'Office Chair', 'Furniture', 350.00, 200.00),
(104, 'Desk Lamp', 'Furniture', 45.00, 25.00),
(105, 'USB-C Cable', 'Accessories', 15.00, 8.00);

INSERT INTO orders VALUES
(1001, 1, '2024-01-10', 1245.00, 'Completed'),
(1002, 2, '2024-01-15', 395.00, 'Completed'),
(1003, 3, '2024-02-01', 1215.00, 'Completed'),
(1004, 1, '2024-02-20', 60.00, 'Completed'),
(1005, 4, '2024-03-05', 350.00, 'Cancelled'),
(1006, 5, '2024-03-15', 1260.00, 'Completed'),
(1007, 2, '2024-04-01', 40.00, 'Completed');

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 1200.00, 0),
(2, 1001, 102, 2, 25.00, 10),
(3, 1002, 103, 1, 350.00, 0),
(4, 1002, 104, 1, 45.00, 0),
(5, 1003, 101, 1, 1200.00, 0),
(6, 1003, 105, 1, 15.00, 0),
(7, 1004, 104, 1, 45.00, 0),
(8, 1004, 105, 1, 15.00, 0),
(9, 1005, 103, 1, 350.00, 0),
(10, 1006, 101, 1, 1200.00, 5),
(11, 1006, 102, 2, 25.00, 0),
(12, 1006, 105, 2, 15.00, 0),
(13, 1007, 104, 1, 45.00, 0);

-- ============================================
-- SECTION 2: BUSINESS METRICS & KPIs
-- ============================================

-- Total Revenue and Order Count
SELECT 
    COUNT(DISTINCT order_id) as total_orders,
    COUNT(DISTINCT customer_id) as total_customers,
    SUM(total_amount) as total_revenue,
    ROUND(AVG(total_amount), 2) as avg_order_value
FROM orders
WHERE order_status = 'Completed';

-- Monthly Revenue Trend
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') as month,
    COUNT(order_id) as orders,
    SUM(total_amount) as revenue,
    ROUND(AVG(total_amount), 2) as avg_order_value
FROM orders
WHERE order_status = 'Completed'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- Revenue by Customer Segment
SELECT 
    c.customer_segment,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as total_revenue,
    ROUND(AVG(o.total_amount), 2) as avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- ============================================
-- SECTION 3: PRODUCT ANALYSIS
-- ============================================

-- Top Selling Products
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) as total_units_sold,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percentage/100)) as total_revenue,
    COUNT(DISTINCT oi.order_id) as number_of_orders
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC;

-- Category Performance
SELECT 
    p.category,
    COUNT(DISTINCT p.product_id) as products_count,
    SUM(oi.quantity) as total_units_sold,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percentage/100)) as revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price) * (1 - oi.discount_percentage/100)), 2) as profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY revenue DESC;

-- Product Profit Margin Analysis
SELECT 
    p.product_name,
    p.unit_price,
    p.cost_price,
    ROUND(((p.unit_price - p.cost_price) / p.unit_price * 100), 2) as profit_margin_pct,
    SUM(oi.quantity) as units_sold
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id AND o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name, p.unit_price, p.cost_price
ORDER BY profit_margin_pct DESC;

-- ============================================
-- SECTION 4: CUSTOMER ANALYSIS
-- ============================================

-- Customer Lifetime Value (CLV)
SELECT 
    c.customer_id,
    c.customer_name,
    c.customer_segment,
    COUNT(o.order_id) as total_orders,
    SUM(o.total_amount) as lifetime_value,
    ROUND(AVG(o.total_amount), 2) as avg_order_value,
    MIN(o.order_date) as first_order_date,
    MAX(o.order_date) as last_order_date,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) as customer_tenure_days
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.customer_segment
ORDER BY lifetime_value DESC;

-- Customer Cohort Analysis
SELECT 
    DATE_FORMAT(c.registration_date, '%Y-%m') as cohort_month,
    COUNT(DISTINCT c.customer_id) as customers,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as total_revenue,
    ROUND(AVG(o.total_amount), 2) as avg_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.order_status = 'Completed'
GROUP BY DATE_FORMAT(c.registration_date, '%Y-%m')
ORDER BY cohort_month;

-- Repeat Customer Rate
SELECT 
    COUNT(DISTINCT CASE WHEN order_count > 1 THEN customer_id END) as repeat_customers,
    COUNT(DISTINCT customer_id) as total_customers,
    ROUND(COUNT(DISTINCT CASE WHEN order_count > 1 THEN customer_id END) * 100.0 / COUNT(DISTINCT customer_id), 2) as repeat_rate_pct
FROM (
    SELECT 
        customer_id,
        COUNT(order_id) as order_count
    FROM orders
    WHERE order_status = 'Completed'
    GROUP BY customer_id
) customer_orders;

-- ============================================
-- SECTION 5: ADVANCED ANALYTICS
-- ============================================

-- RFM Analysis (Recency, Frequency, Monetary)
WITH rfm_data AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        DATEDIFF('2024-04-30', MAX(o.order_date)) as recency_days,
        COUNT(o.order_id) as frequency,
        SUM(o.total_amount) as monetary_value
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
)
SELECT 
    customer_id,
    customer_name,
    recency_days,
    frequency,
    monetary_value,
    CASE 
        WHEN recency_days <= 30 AND frequency >= 3 AND monetary_value >= 1000 THEN 'Champion'
        WHEN recency_days <= 60 AND frequency >= 2 THEN 'Loyal'
        WHEN recency_days <= 90 AND frequency >= 1 THEN 'Potential'
        ELSE 'At Risk'
    END as customer_segment
FROM rfm_data
ORDER BY monetary_value DESC;

-- Product Basket Analysis (Products often bought together)
SELECT 
    p1.product_name as product_1,
    p2.product_name as product_2,
    COUNT(*) as times_bought_together
FROM order_items oi1
JOIN order_items oi2 ON oi1.order_id = oi2.order_id AND oi1.product_id < oi2.product_id
JOIN products p1 ON oi1.product_id = p1.product_id
JOIN products p2 ON oi2.product_id = p2.product_id
JOIN orders o ON oi1.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p1.product_name, p2.product_name
ORDER BY times_bought_together DESC;

-- Running Total Revenue
SELECT 
    order_date,
    order_id,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date, order_id) as running_total
FROM orders
WHERE order_status = 'Completed'
ORDER BY order_date, order_id;

-- Revenue Growth Rate (Month over Month)
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') as month,
        SUM(total_amount) as revenue
    FROM orders
    WHERE order_status = 'Completed'
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT 
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) as prev_month_revenue,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month) * 100, 2) as growth_rate_pct
FROM monthly_revenue
ORDER BY month;

-- ============================================
-- SECTION 6: OPERATIONAL INSIGHTS
-- ============================================

-- Order Cancellation Analysis
SELECT 
    order_status,
    COUNT(order_id) as order_count,
    ROUND(COUNT(order_id) * 100.0 / SUM(COUNT(order_id)) OVER (), 2) as percentage
FROM orders
GROUP BY order_status;

-- Average Discount by Category
SELECT 
    p.category,
    ROUND(AVG(oi.discount_percentage), 2) as avg_discount_pct,
    SUM(oi.quantity * oi.unit_price * oi.discount_percentage / 100) as total_discount_amount
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category;

-- Customer Country Distribution
SELECT 
    c.country,
    COUNT(DISTINCT c.customer_id) as customers,
    COUNT(o.order_id) as total_orders,
    ROUND(SUM(o.total_amount), 2) as total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.order_status = 'Completed'
GROUP BY c.country
ORDER BY total_revenue DESC;

-- ============================================
-- SECTION 7: BUSINESS RECOMMENDATIONS VIEW
-- ============================================

-- Create a view for executive dashboard
CREATE OR REPLACE VIEW executive_dashboard AS
SELECT 
    (SELECT COUNT(*) FROM orders WHERE order_status = 'Completed') as total_completed_orders,
    (SELECT COUNT(DISTINCT customer_id) FROM orders WHERE order_status = 'Completed') as active_customers,
    (SELECT ROUND(SUM(total_amount), 2) FROM orders WHERE order_status = 'Completed') as total_revenue,
    (SELECT ROUND(AVG(total_amount), 2) FROM orders WHERE order_status = 'Completed') as avg_order_value,
    (SELECT category FROM products p JOIN order_items oi ON p.product_id = oi.product_id 
     JOIN orders o ON oi.order_id = o.order_id WHERE o.order_status = 'Completed'
     GROUP BY category ORDER BY SUM(oi.quantity) DESC LIMIT 1) as top_category,
    (SELECT ROUND(COUNT(CASE WHEN order_status = 'Cancelled' THEN 1 END) * 100.0 / COUNT(*), 2) 
     FROM orders) as cancellation_rate_pct;

SELECT * FROM executive_dashboard;

-- ============================================
-- END OF SQL PROJECT
-- ============================================