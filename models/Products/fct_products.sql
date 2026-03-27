with order_items as (
    select 
        product_id,
        order_id,
        order_value
    from {{ref('stg_order_items')}}
),

products as (
    select 
        product_id,
        product_category_name
    from {{ref('stg_products')}}
),
fct_products as (
    select 
        p.product_id,
        p.product_category_name,
        count(distinct(o.order_id)) as total_orders,
        sum(o.order_value) as total_order_value
    from products p
    left join order_items o 
    on p.product_id = o.product_id
    group by 1,2
)

select * from fct_products