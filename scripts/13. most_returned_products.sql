 /*
Most Returned Products
- Query the top 10 products by the number of returns,
- Display the return rate as a percentage of total units sold for each product.
*/

SELECT
    p.product_id,
    p.product_name,
    COUNT(*)                                                                               AS total_units_sold,
    SUM(CASE WHEN o.order_status = 'Returned' THEN 1 ELSE 0 END)                           AS total_returned,
 -- % returned = total_returned / total_units_sold * 100
    SUM(CASE WHEN o.order_status = 'Returned' THEN 1 ELSE 0 END) / COUNT(*)::NUMERIC * 100 AS return_perc
FROM
    order_items                                                                            AS oi
JOIN
    products                                                                               AS p
        ON p.product_id = oi.product_id
JOIN
    orders                                                                                 AS o
        ON o.order_id = oi.order_id
GROUP BY
    1,2
ORDER BY
    5 DESC
LIMIT
    10;