/* 
Inventory Stock Alerts
- Query products with stock levels below a certain threshold. (e.g: less than 10)
- Include last restock date and warehouse information.
*/

SELECT
    i.inventory_id,
    p.product_name,
    i.stock,
    i.last_stock_date,
    i.warehouse_id
FROM 
    inventory AS i
JOIN
    products  AS p
        ON p.product_id = i.product_id
WHERE 
    stock < 10
