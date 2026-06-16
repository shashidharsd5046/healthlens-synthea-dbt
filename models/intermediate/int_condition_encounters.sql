with conditions as (
    select * from {{ ref('stg_conditions') }}
),

encounters as (
    select * from {{ ref('stg_encounters') }}
)

select
    c.patient_id,
    c.condition_code,
    c.condition_description,
    c.condition_start,
    e.encounter_id,
    e.encounter_date,
    e.encounter_description,
    datediff('day', c.condition_start, e.encounter_date) as days_since_onset
from conditions c
inner join encounters e
    on c.patient_id = e.patient_id
    and e.encounter_date >= c.condition_start
