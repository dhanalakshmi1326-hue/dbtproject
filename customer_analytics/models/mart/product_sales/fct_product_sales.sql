select
    product_id,

    count(distinct order_id) as total_orders,

    sum(quantity) as total_units_sold,

    sum(line_amount) as total_revenue,

    avg(unit_price) as average_selling_price,

    max(order_date) as last_order_date

from {{ ref('int_order_details') }}

where order_status <> 'CANCELLED'

group by product_id