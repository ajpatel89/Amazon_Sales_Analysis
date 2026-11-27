/* 
Average Order Value (AOV)
- Calculate AOV for each customer. 
- Include only customers with more than 5 orders.
 */
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(total_sales) / COUNT(o.order_id)   AS avg_order_value,
    COUNT(o.order_id)                      AS total_orders       
FROM
    orders                                 AS o
JOIN
    customers                              AS c
        ON c.customer_id = o.customer_id
JOIN
    order_items                            AS oi
        ON oi.order_id = o.order_id
GROUP BY
    1,2
HAVING
    COUNT(o.order_id) > 5                  -- filter
ORDER BY
    avg_order_value DESC