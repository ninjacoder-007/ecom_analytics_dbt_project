with source as(
    select 
        *
    from {{ source ('products','raw_products')}}
),

renamed as (
    select 
        *
    from source
)
select * from renamed