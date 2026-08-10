{% snapshot snap_payments %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='payment_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

select
    payment_id,
    order_id,
    payment_date,
    payment_method,
    payment_status,
    amount,
    updated_at

from {{ ref('stg_payments_current') }}

{% endsnapshot %}