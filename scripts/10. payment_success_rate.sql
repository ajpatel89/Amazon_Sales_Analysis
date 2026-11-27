/*
Payment Success Rate
- Calculate the percentage of successful payments across all orders. 
- Include breakdown by payment status (e.g. successful / failed / pending / refunded)
*/

SELECT
    p.payment_status,
    COUNT(*) AS total_count,
    ROUND(COUNT(*)::NUMERIC / (SELECT COUNT(*) FROM payments) * 100, 2) AS ratio
FROM
    orders   AS o
JOIN
    payments AS p
        ON p.order_id = o.order_id
GROUP BY
    1
ORDER BY
    3 DESC
;