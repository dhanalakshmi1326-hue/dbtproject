
select
    customer_id,
    {{clean_string('first_name')}} as first_name,
    {{clean_string('last_name') }} as last_name,
    lower(trim(email)) as email,
    phone,
    {{clean_string('country')}} as country,
    signup_date,
    upper(trim(customer_status)) as customer_status,
    updated_at

from {{ source('raw', 'CUSTOMERS') }}