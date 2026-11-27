/* 
Customers Lifetime Value (CLTV)
- Calculate the total value of orders placed by each customer over their lifetime.
- Rank customers based on their CLTV.
 */

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name)              AS customer_name,
    ROUND(SUM(total_sales)::NUMERIC, 2)                 AS total_sales,       -- CLTV 
    DENSE_RANK() OVER (ORDER BY SUM(total_sales) DESC)  AS cust_rank
FROM
    orders                                              AS o
JOIN
    customers                                           AS c
        ON c.customer_id = o.customer_id
JOIN
    order_items                                         AS oi
        ON oi.order_id = o.order_id
GROUP BY
    1,2