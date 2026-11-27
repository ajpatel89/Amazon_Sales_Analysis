/*
Top Performing Sellers
- Find the top 10 sellers based on total sales value.
- Include both successful and failed orders.
    - Display their percentage of successful orders. 
*/

WITH top_sellers AS(
    SELECT
        s.seller_id,
        s.seller_name,
        ROUND(SUM(oi.total_sales::NUMERIC),2) AS total_sales
    FROM
        orders              AS o
    JOIN
        sellers             AS s
            ON o.seller_id = s.seller_id
    JOIN
        order_items         AS oi
            ON oi.order_id = o.order_id
    GROUP BY
        1,2
    ORDER BY
        3 DESC
    LIMIT 10),

    seller_reports AS
        (SELECT
            ts.seller_id,
            ts.seller_name,
            o.order_status,
            COUNT(*)                AS total_order
        FROM
            orders                  AS o
        JOIN
            top_sellers             AS ts
                ON ts.seller_id = o.seller_id
        WHERE
            o.order_status NOT IN ('Processing', 'Returned')      
        GROUP BY
            1,2,3)

SELECT
    seller_id,
    seller_name,
    SUM(CASE WHEN order_status IN ('Delivered', 'Shipped')     THEN total_order ELSE 0 END) AS completed_orders,
    SUM(CASE WHEN order_status = 'Cancelled'                   THEN total_order ELSE 0 END) AS cancelled_orders,
    SUM(total_order)                                                                        AS total_orders,
    ROUND(
        SUM(CASE WHEN order_status IN ('Delivered', 'Shipped') THEN total_order ELSE 0 END) -- completed_orders
        / 
        SUM(total_order::NUMERIC) * 100,2)   /*total_orders*/                               AS success_ratio
FROM
    seller_reports
GROUP BY
    1,2
ORDER BY
    6 DESC
