select
    customer_id,

    count(distinct order_id) as total_orders,

    sum(
        case
            when is_cancelled = false then order_amount
            else 0
        end
    ) as total_spent,

    avg(
        case
            when is_cancelled = false then order_amount
        end
    ) as average_order_value,

    sum(
        case
            when is_cancelled = false then total_quantity
            else 0
        end
    ) as total_quantity,

    sum(
        case
            when is_cancelled = false then total_items
            else 0
        end
    ) as total_items,

    max(
        case
            when is_cancelled = false then order_date
        end
    ) as last_order_date,

    count(
        distinct case
            when is_cancelled = false then order_id
        end
    ) as completed_orders,

    count(
        distinct case
            when is_cancelled = true then order_id
        end
    ) as cancelled_orders

from {{ ref('fct_orders') }}

group by customer_id