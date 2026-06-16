with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_OBSERVATIONS') }}
)

select
    {{ parse_date('date') }} as observation_date,
    patient as patient_id,
    encounter as encounter_id,
    code as loinc_code,
    trim(description) as observation_description,
    nullif(trim(value), '') as observation_value,
    nullif(trim(units), '') as observation_units
from source
where patient like '%-%-%-%-%'
