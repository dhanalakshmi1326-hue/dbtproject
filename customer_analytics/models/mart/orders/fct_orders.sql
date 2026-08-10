with order_totals as (

    select
        order_id,
        sum(line_amount) as order_amount,
        sum(quantity) as total_quantity,
        count(distinct order_item_id) as total_items

    from {{ ref('int_order_details') }}

    group by order_id

)

select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,

    ot.order_amount,
    ot.total_quantity,
    ot.total_items,

    p.payment_id,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    p.amount as payment_amount,

    case
        when p.payment_status = 'SUCCESS' then true
        else false
    end as is_paid,

    case
        when o.order_status = 'CANCELLED' then true
        else false
    end as is_cancelled,

    o.updated_at as order_updated_at,
    p.updated_at as payment_updated_at

from {{ ref('stg_orders') }} o

left join order_totals ot
    on o.order_id = ot.order_id

left join {{ ref('int_latest_payments') }} p
    on o.order_id = p.order_id