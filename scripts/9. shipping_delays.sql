/* 
Shipping Delays
- Identify orders where the shipping date is more than 2 days after the order date. 
- Include customer, order details, and delivery provider.
- Identify the providers with the most delays.
*/

-- Orders taking more than 2 days to ship
SELECT 
   c.customer_id,
   CONCAT(c.first_name, ' ', c.last_name) AS cust_name, 
   c.state,
   o.order_id,
   o.order_date,
   s.shipping_date,
   s.shipping_provider,
   s.shipping_date - o.order_date         AS time_to_ship
FROM
    orders                                AS o
JOIN 
    customers                             AS c
        ON c.customer_id = o.customer_id
JOIN
    shipping                              AS s
        ON s.order_id = o.order_id
WHERE
    s.shipping_date - o.order_date > 2
;

-- Number of late shipments by Provider
SELECT 
   s.shipping_provider,
   COUNT(o.order_id)                      AS total_late_orders
FROM
    orders                                AS o
JOIN 
    customers                             AS c
        ON c.customer_id = o.customer_id
JOIN
    shipping                              AS s
        ON s.order_id = o.order_id
WHERE
    s.shipping_date - o.order_date > 2
GROUP BY 
    1
ORDER BY
    2 DESC
;
