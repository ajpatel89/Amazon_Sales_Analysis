/* 
1. Top Selling Products
    - Query top 10 products by total sales value.
    - Challenge: Include product name, total quantity sold and total sales value.
*/

-- Add total_sales column
ALTER TABLE order_items
ADD COLUMN total_sales FLOAT;

-- Update order_items table with total_sales
UPDATE order_items
SET total_sales = quantity * price_per_unit

-- Join orders, order_item & products tables
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.total_sales) AS total_sales,
    COUNT(o.order_id)   AS total_orders
FROM 
    orders AS o
JOIN 
    order_items AS oi
    ON oi.order_id = o.order_id
JOIN
    products AS p
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY
    total_sales DESC
LIMIT 10;