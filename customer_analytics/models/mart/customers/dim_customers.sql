select
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    country,
    signup_date,
    customer_status,
    updated_at

from {{ ref('stg_customers') }}