with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_PATIENTS') }}
)

select
    id as patient_id,
    {{ parse_date('birthdate') }} as birth_date,
    {{ parse_date('deathdate') }} as death_date,
    ssn,
    drivers as drivers_license,
    passport,
    prefix as name_prefix,
    first_name,
    last_name,
    suffix as name_suffix,
    maiden as maiden_name,
    marital as marital_status,
    race,
    ethnicity,
    gender,
    birthplace as birth_place,
    trim(address) as address
from source
where id like '%-%-%-%-%'
