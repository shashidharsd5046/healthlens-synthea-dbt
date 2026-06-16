with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_CAREPLANS') }}
)

select
    id as careplan_id,
    {{ parse_date('start_date') }} as careplan_start,
    {{ parse_date('stop_date') }} as careplan_stop,
    patient as patient_id,
    encounter as encounter_id,
    code as careplan_code,
    trim(description) as careplan_description,
    nullif(trim(reasoncode), '') as reason_code,
    nullif(trim(reasondescription), '') as reason_description
from source
where patient like '%-%-%-%-%'
