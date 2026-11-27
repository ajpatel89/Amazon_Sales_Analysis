/* 
Best selling categories by State
-Identify the best selling product category for each state.
Include the total sales for that category within each state. 
 */

WITH ranking_table AS(
    SELECT
        c.state              AS state,
        ct.category_name     AS category,
        SUM(oi.total_sales)  AS total_sales,
        RANK() OVER(PARTITION BY c.state ORDER BY SUM(oi.total_sales) DESC) AS rank  -- change DESC to ASC tp find least selling product
    FROM
        orders               AS o
    JOIN
        customers            AS c
            ON c.customer_id  = o.customer_id
    JOIN
        order_items          AS oi
            ON oi.order_id    = o.order_id
    JOIN
        products             AS p
            ON p.product_id   = oi.product_id
    JOIN
        category             AS ct
            ON ct.category_id = p.category_id
    GROUP BY
        1,2
)
SELECT
    *
FROM
    ranking_table
WHERE
    rank = 1