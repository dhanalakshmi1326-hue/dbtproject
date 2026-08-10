select
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    updated_at

from {{ source('raw', 'ORDER_ITEMS') }}