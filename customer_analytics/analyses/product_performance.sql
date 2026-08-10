SELECT
    product_id,
    product_name,
    category,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * unit_price) AS total_revenue,
    AVG(unit_price) AS average_selling_price
FROM {{ ref('int_order_details') }}
GROUP BY
    product_id,
    product_name,
    category
ORDER BY total_revenue DESC