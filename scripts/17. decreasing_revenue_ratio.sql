/* 
Top 10 Products with the Highest Decreasing Revenue Ratio. 
- Compare to last year (2024) and current year (2025).
- Return product id, product name, and 2024 & 2023 revenue decrease ratio.
    - Decrease Ratio = cr - lr / lr * 100 (cr = current year revenue, lr = last year revenue)
*/

WITH 
last_year_revenue AS(
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.total_sales) AS revenue
    FROM
        orders              AS o
    JOIN
        order_items         AS oi
            ON oi.order_id = o.order_id
    JOIN
        products            AS p
            ON p.product_id = oi.product_id
    WHERE
        EXTRACT(YEAR FROM o.order_date) = 2024
    GROUP BY
        1,2
),

current_year_revenue AS(
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.total_sales)     AS revenue
        FROM
            orders              AS o
        JOIN
            order_items         AS oi
                ON oi.order_id = o.order_id
        JOIN
            products            AS p
                ON p.product_id = oi.product_id
        WHERE
            EXTRACT(YEAR FROM o.order_date) = 2025
        GROUP BY
            1,2
    )

SELECT
    cr.product_id,
    cr.product_name,
    lr.revenue                                      AS py_revenue,
    cr.revenue                                      AS cy_revenue,
    cr.revenue - lr.revenue                         AS rev_diff,
    (cr.revenue - lr.revenue) / lr.revenue * 100    AS rev_diff_ratio
FROM
    last_year_revenue                               AS lr
JOIN
    current_year_revenue                            AS cr
        ON cr.product_id = lr.product_id
ORDER BY
    6 ASC
LIMIT 10;