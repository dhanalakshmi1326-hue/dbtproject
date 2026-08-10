select
    order_id,
    customer_id,
    order_date,
    upper(trim(order_status)) as order_status,
    total_amount,
    updated_at

from {{ source('raw', 'ORDERS') }}