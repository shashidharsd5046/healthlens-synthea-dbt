with careplans as (
    select * from {{ ref('stg_careplans') }}
)

select
    patient_id,
    careplan_id,
    careplan_code,
    careplan_description,
    reason_code,
    reason_description,
    careplan_start as valid_from,
    coalesce(careplan_stop, '9999-12-31'::date) as valid_to,
    case when careplan_stop is null then true else false end as is_current
from careplans
