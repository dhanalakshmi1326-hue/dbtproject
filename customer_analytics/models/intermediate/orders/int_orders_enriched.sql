with orders as (

    select *
    from {{ ref('fct_orders') }}

),

status_mapping as (

    select
        order_status,
        description as order_status_description,
        is_active as order_status_is_active
    from {{ ref('order_status_mapping') }}

)

select
    o.*,

    s.order_status_description,
    s.order_status_is_active

from orders o

left join status_mapping s
    on o.order_status = s.order_status