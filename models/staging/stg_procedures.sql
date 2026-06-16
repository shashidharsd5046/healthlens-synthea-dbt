with source as (
    select * from {{ source('synthea_bronze', 'BRONZE_PROCEDURES') }}
)

select
    {{ parse_date('date') }} as procedure_date,
    patient as patient_id,
    encounter as encounter_id,
    code as procedure_code,
    trim(description) as procedure_description,
    nullif(trim(reasoncode), '') as reason_code,
    nullif(trim(reasondescription), '') as reason_description
from source
where patient like '%-%-%-%-%'
