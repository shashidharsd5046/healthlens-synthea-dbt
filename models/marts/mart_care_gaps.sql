with chronic as (
    select * from {{ ref('int_chronic_conditions') }}
),

last_encounter_per_condition as (
    select
        ce.patient_id,
        ce.condition_code,
        max(ce.encounter_date) as last_encounter_date
    from {{ ref('int_condition_encounters') }} ce
    inner join chronic c
        on ce.patient_id = c.patient_id
        and ce.condition_code = c.condition_code
    group by ce.patient_id, ce.condition_code
)

select
    c.patient_id,
    c.condition_code,
    c.condition_description,
    c.chronic_category,
    c.condition_start,
    le.last_encounter_date,
    datediff('day', le.last_encounter_date, current_date()) as days_since_last_encounter,
    case
        when le.last_encounter_date is null then true
        when datediff('day', le.last_encounter_date, current_date()) > 365 then true
        else false
    end as has_care_gap
from chronic c
left join last_encounter_per_condition le
    on c.patient_id = le.patient_id
    and c.condition_code = le.condition_code
where c.condition_stop is null
