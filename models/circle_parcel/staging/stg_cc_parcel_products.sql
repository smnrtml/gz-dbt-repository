with 

source as (

    select * from {{ source('raw_data_circle', 'raw_cc_parcel_product') }}

),

renamed as (

    select
        CONCAT(parcel_id, '-', model_mame) AS pk,
        parcel_id AS parcel_id,
        model_mame AS model_name,
        quantity AS quantity

    from source

)

select * from renamed