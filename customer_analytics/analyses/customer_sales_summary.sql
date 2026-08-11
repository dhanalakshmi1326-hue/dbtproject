SELECT
    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT CASE
        WHEN is_cancelled = FALSE THEN order_id
    END) AS completed_orders,

    COUNT(DISTINCT CASE
        WHEN is_cancelled = TRUE THEN order_id
    END) AS cancelled_orders,

    SUM(CASE
        WHEN is_cancelled = FALSE THEN order_amount
        ELSE 0
    END) AS total_spent,

    AVG(CASE
        WHEN is_cancelled = FALSE THEN order_amount
    END) AS average_order_value,

    SUM(CASE
        WHEN is_cancelled = FALSE THEN total_quantity
        ELSE 0
    END) AS total_quantity,

    MAX(CASE
        WHEN is_cancelled = FALSE THEN order_date
    END) AS last_order_date

FROM {{ ref('fct_orders') }}

GROUP BY customer_id

ORDER BY total_spent DESC