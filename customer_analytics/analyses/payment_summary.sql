SELECT
    payment_method,
    payment_status,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_payment_amount
FROM {{ ref('stg_payments_current') }}
GROUP BY
    payment_method,
    payment_status
ORDER BY
    payment_method,
    payment_status;