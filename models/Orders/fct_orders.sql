with order_items as (
    select
        * 
    from {{ref('stg_order_items')}}
),

orders as (
    select 
        *
    from {{ ref('stg_orders')}}
),
payments as (
    select  
        order_id,
        payment_type,
        payment_installments,
        payment_value
    from {{ ref('stg_payments')}}
),
fct_orders as (
select 
    distinct
    o.order_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    oi.price,
    oi.freight_value,
    oi.order_value,
    p.payment_type,
    p.payment_installments,
    p.payment_value
from orders as o
left join order_items as oi
on o.order_id = oi.order_id
left join payments p
on p.order_id = o.order_id
)

select * from fct_orders
