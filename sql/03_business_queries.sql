USE retail_management;

-- 1. Products costing more than Rs. 20,000
SELECT product_name, category, unit_price
FROM products
WHERE unit_price > 20000
ORDER BY unit_price DESC;

-- 2. Customers from Nagpur
SELECT customer_id, full_name, email
FROM customers
WHERE city = 'Nagpur';

-- 3. Orders with customer names (INNER JOIN)
SELECT o.order_id, c.full_name, o.order_date, o.order_status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 4. Products and total units sold (LEFT JOIN keeps unsold products)
SELECT p.product_name, COALESCE(SUM(oi.quantity),0) AS units_sold
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 5. Revenue by product
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- 6. Top five customers by order value
SELECT c.full_name, SUM(oi.quantity * oi.unit_price) AS total_order_value
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_order_value DESC
LIMIT 5;

-- 7. Monthly gross sales
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS gross_sales
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY sales_month;

-- 8. Categories with revenue above Rs. 50,000
SELECT p.category, SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.category
HAVING SUM(oi.quantity * oi.unit_price) > 50000
ORDER BY revenue DESC;

-- 9. Products priced above the average (subquery)
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- 10. Orders with pending or failed payments
SELECT o.order_id, c.full_name, pay.amount, pay.payment_status
FROM payments pay
JOIN orders o ON o.order_id = pay.order_id
JOIN customers c ON c.customer_id = o.customer_id
WHERE pay.payment_status IN ('PENDING','FAILED');

-- 11. Products at or below reorder level
SELECT product_name, stock_quantity, reorder_level
FROM products
WHERE stock_quantity <= reorder_level;

-- 12. Rank products by revenue (CTE + window function)
WITH product_revenue AS (
    SELECT p.product_id, p.product_name,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON oi.product_id = p.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT product_name, revenue,
       DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_revenue;
