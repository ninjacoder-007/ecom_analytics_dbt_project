with source as (
    select 
        *
    from {{ source ('orders', 'raw_orders')}}
),

renamed as (
    select
        * 
    from source
)

select * from renamed