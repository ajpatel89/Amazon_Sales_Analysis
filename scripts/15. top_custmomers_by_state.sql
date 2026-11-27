/* 
Top 5 Customers by Orders in Each State
- Identify the customers with highest number of orders for each state.
- Include the total orders and total sales for each customer.
*/

SELECT
    *
FROM(
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name)  AS cust_name,
        c.state,
        SUM(total_sales)                        AS total_sales,
        COUNT(o.order_id)                       AS total_orders,
        DENSE_RANK() OVER(PARTITION BY c.state ORDER BY COUNT(o.order_id) DESC) AS order_rank
    FROM
        orders                                  AS o
    JOIN
        customers                               AS c
            ON c.customer_id = o.customer_id
    JOIN
        order_items                             AS oi
            ON oi.order_id = o.order_id
    GROUP BY
        1,2)
WHERE
    order_rank <= 5
