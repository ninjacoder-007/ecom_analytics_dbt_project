with source as(
    select 
        *
    from {{source ('orders','raw_order_items')}}
),
renamed  as (
    select 
        *,
        Price + freight_value as order_value
    from source
)
select * from renamed
