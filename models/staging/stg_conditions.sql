with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_CONDITIONS') }}
)

select
    {{ parse_date('start_date') }} as condition_start,
    {{ parse_date('stop_date') }} as condition_stop,
    patient as patient_id,
    encounter as encounter_id,
    code as condition_code,
    trim(description) as condition_description
from source
where patient like '%-%-%-%-%'
