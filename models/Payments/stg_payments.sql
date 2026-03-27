with source as(
    select 
        *
    from {{ source ('payments','raw_payments')}}
),

renamed as (
    select 
        *
    from source
)
select * from renamed