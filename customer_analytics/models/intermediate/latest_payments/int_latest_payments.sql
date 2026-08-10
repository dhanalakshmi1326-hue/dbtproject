with ranked_payments as (

    select
        payment_id,
        order_id,
        payment_date,
        payment_method,
        payment_status,
        amount,
        updated_at,

        row_number() over (
            partition by payment_id
            order by updated_at desc
        ) as rn

    from {{ ref('stg_payments') }}

)

select
    payment_id,
    order_id,
    payment_date,
    payment_method,
    payment_status,
    amount,
    updated_at

from ranked_payments

where rn = 1