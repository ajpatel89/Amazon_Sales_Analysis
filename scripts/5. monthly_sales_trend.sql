/* 
Monthly Sales Trend
- Query monthly total sales over the past year.
- Display the sales trend, grouping by month.
- Return current month and last month sales.
    -- For project, 2025 is the current year.
 */

WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date)::INTEGER    AS year,
        EXTRACT(MONTH FROM o.order_date)::INTEGER   AS month,
        ROUND(SUM(oi.total_sales::NUMERIC), 2)      AS current_month_sales
    FROM3ee3e3
        orders                                      AS o
    JOIN
        order_items                                 AS oi
            ON oi.order_id = o.order_id
    WHERE
        o.order_date >= '2024-01-01'
    GROUP BY
        1, 2
)
SELECT
    year,
    month,
    current_month_sales,
    LAG(current_month_sales) OVER w                     AS last_month_sales,
    current_month_sales - LAG(current_month_sales) OVER w AS sales_difference,
    CASE 
        WHEN current_month_sales > LAG(current_month_sales) OVER w THEN 'Up'
        WHEN current_month_sales < LAG(current_month_sales) OVER w THEN 'Down'
        ELSE 'N/A'
    END AS sales_trend
FROM
    monthly_sales
WINDOW w AS (ORDER BY year, month)
ORDER BY
    year, month;
