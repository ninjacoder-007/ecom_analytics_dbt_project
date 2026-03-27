with stg_customer as (
    select 
        *
    from {{ref('stg_customers')}}
),
stg_cust_location as (
    select 
        *
    from {{ref('stg_cust_location')}}
),
first_order as (
    select 
         customer_id,
         order_id,
         order_status,
         min(order_purchase_timestamp) as first_order_timestamp
    from {{ref('stg_orders')}}
    group by 1,2,3
),
dim_customer as (
    select 
        a.*,
        b.lat_code,
        b.lng_code,
        c.first_order_timestamp
    from stg_customer as a
    left join stg_cust_location as b
    on a.zip_code = b.zip_code
    and a.state = b.state
    left join first_order as c
    on a.customer_id = c.customer_id
)

select * from dim_customer