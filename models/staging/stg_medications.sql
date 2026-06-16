with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_MEDICATIONS') }}
)

select
    {{ parse_date('start_date') }} as medication_start,
    {{ parse_date('stop_date') }} as medication_stop,
    patient as patient_id,
    encounter as encounter_id,
    code as medication_code,
    trim(description) as medication_description,
    nullif(trim(reasoncode), '') as reason_code,
    nullif(trim(reasondescription), '') as reason_description
from source
where patient like '%-%-%-%-%'
