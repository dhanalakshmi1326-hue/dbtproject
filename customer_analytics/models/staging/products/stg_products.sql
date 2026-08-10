select 
    product_id,
    trim(product_name) as product_name,
    upper(trim(category)) as category,
    price,
    updated_at
from {{source ('raw','PRODUCTS')}}
