/*
Customers who return the most
- Identify the customer who have made more than 3 returns.
- List customer id, name, total orders, total returns, and returns as % of total orders
*/

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name)                       AS cust_name,
    COUNT(o.order_id) AS total_orders,
    SUM(CASE WHEN o.order_status = 'Returned' THEN 1 
             ELSE 0 
             END)                                                AS total_returns,

    -- Safely calculate return percentage while avoiding division by zero
    CASE WHEN COUNT(o.order_id) = 0 THEN 0
         ELSE (SUM(
                   CASE WHEN o.order_status = 'Returned' THEN 1 
                   ELSE 0 
                   END)::NUMERIC * 100.0) 
                   /
                   COUNT(o.order_id)
    END                                                          AS return_percentage
FROM
    orders                                                       AS o
JOIN 
    customers                                                    AS c
        ON c.customer_id = o.customer_id
GROUP BY
    1
HAVING
    SUM(CASE WHEN o.order_status = 'Returned' THEN 1
             ELSE 0 
             END) > 3 -- filter for more than 3 returns
ORDER BY
    5 DESC