SELECT
    DATE_TRUNC('MONTH', order_date) AS sales_month,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS unique_customers,

    SUM(CASE
        WHEN is_cancelled = FALSE THEN order_amount
        ELSE 0
    END) AS total_revenue,

    AVG(CASE
        WHEN is_cancelled = FALSE THEN order_amount
    END) AS average_order_value,

    SUM(CASE
        WHEN is_cancelled = FALSE THEN total_quantity
        ELSE 0
    END) AS total_quantity,

    COUNT(DISTINCT CASE
        WHEN is_cancelled = TRUE THEN order_id
    END) AS cancelled_orders

FROM {{ ref('fct_orders') }}

GROUP BY DATE_TRUNC('MONTH', order_date)

ORDER BY sales_month