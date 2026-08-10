select
    payment_id,
    order_id,
    payment_date,
    upper(trim(payment_method)) as payment_method,
    upper(trim(payment_status)) as payment_status,
    amount,
    updated_at

from {{ source('raw', 'PAYMENTS') }}