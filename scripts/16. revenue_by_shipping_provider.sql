/* 
Revenue by Shipping Provider
- Calculate total revenue handled by each shipping provider.
- Include the total number of orders handled and the average days to ship for each provider. 
*/

SELECT
    s.shipping_provider,
    COUNT(s.order_id)                                                           AS total_orders_handled,
    ROUND(COUNT(s.order_id) * 100.0 / SUM(COUNT(s.order_id)) OVER(), 2)         AS pct_of_total_orders,
    ROUND(SUM(oi.total_sales)::NUMERIC, 2)                                      AS total_sales,
    ROUND(AVG(s.shipping_date - o.order_date)::NUMERIC, 2)                      AS avg_days_to_ship
FROM
    orders                                                                      AS o 
JOIN
    order_items                                                                 AS oi
        ON oi.order_id = o.order_id
JOIN
    shipping                                                                    AS s
        ON s.order_id = o.order_id
GROUP BY
    1
ORDER BY
    2 DESC;
