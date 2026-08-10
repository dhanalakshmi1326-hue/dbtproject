select
    od.order_id,
    od.order_item_id,

    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.country,
    c.customer_status,

    od.order_date,
    od.order_status,

    od.product_id,
    od.product_name,
    od.category,

    od.quantity,
    od.unit_price,
    od.line_amount

from {{ ref('int_order_details') }} od

inner join {{ ref('stg_customers') }} c
    on od.customer_id = c.customer_id