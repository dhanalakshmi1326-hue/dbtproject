select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,

    oi.order_item_id,
    oi.product_id,

    p.product_name,
    p.category,

    oi.quantity,
    oi.unit_price,

    oi.quantity * oi.unit_price as line_amount,

    o.updated_at as order_updated_at,
    oi.updated_at as order_item_updated_at,
    p.updated_at as product_updated_at

from {{ ref('stg_orders') }} o

inner join {{ ref('stg_order_items') }} oi
    on o.order_id = oi.order_id

inner join {{ ref('stg_products') }} p
    on oi.product_id = p.product_id