with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_ENCOUNTERS') }}
)

select
    id as encounter_id,
    {{ parse_date('date') }} as encounter_date,
    patient as patient_id,
    code as encounter_code,
    trim(description) as encounter_description,
    nullif(trim(reasoncode), '') as reason_code,
    nullif(trim(reasondescription), '') as reason_description
from source
where id like '%-%-%-%-%'
