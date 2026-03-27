with source as (
select
    * 
from {{ source('customers','raw_location')}}
),

renamed as(
    select 
        geolocation_zip_code_prefix as zip_code,
        geolocation_lat as lat_code,
        geolocation_lng as lng_code,
        geolocation_city as city,
        geolocation_state as state
    from source
)

select * from renamed