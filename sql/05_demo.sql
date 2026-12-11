USE retail_management;

-- Run after script 04.
SELECT * FROM v_monthly_sales ORDER BY sales_month;
SELECT * FROM v_low_stock_products;

-- Demo: creates an order for customer 1, product 20, quantity 1.
-- The insert trigger reduces product 20 stock by one.
CALL sp_create_order(1,20,1,@created_order_id);
SELECT @created_order_id AS created_order_id;
SELECT product_id,product_name,stock_quantity
FROM products WHERE product_id = 20;

-- Optional negative test (uncomment separately; expected to raise an error):
-- CALL sp_create_order(1,20,0,@created_order_id);
