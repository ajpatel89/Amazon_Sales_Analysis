/*
Product Profit Margin
- Calculate the profit margin for each product (difference between price and cost of goods sold [COGS]).
- Rank products by their profit margin DESC.
*/

SELECT
    p.product_id,
    p.product_name,
    SUM(total_sales - (p.cogs * oi.quantity))                          AS profit,
    SUM(total_sales - (p.cogs * oi.quantity)) / SUM(total_sales) * 100 AS profit_margin,
    DENSE_RANK() OVER 
                    (ORDER BY 
                        SUM(total_sales - (p.cogs * oi.quantity))     
                        / 
                        SUM(total_sales) * 100 DESC)                   AS profit_margin_rank -- (profit/total sales) x 100
FROM
    order_items                                                        AS oi
JOIN
    products                                                           AS p
        ON p.product_id = oi.product_id
GROUP BY
    1,2