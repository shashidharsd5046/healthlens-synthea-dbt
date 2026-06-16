with chronic as (
    select distinct patient_id, condition_code, condition_description
    from {{ ref('int_chronic_conditions') }}
),

observations as (
    select * from {{ ref('int_latest_observations') }}
),

condition_obs as (
    select
        c.condition_code,
        c.condition_description,
        o.loinc_code,
        o.observation_description,
        o.latest_value,
        o.observation_units
    from chronic c
    inner join observations o
        on c.patient_id = o.patient_id
    where try_to_double(o.latest_value) is not null
)

select
    condition_code,
    condition_description,
    loinc_code,
    observation_description,
    observation_units,
    count(*) as patient_count,
    round(avg(try_to_double(latest_value)), 2) as avg_value,
    round(median(try_to_double(latest_value)), 2) as median_value,
    round(min(try_to_double(latest_value)), 2) as min_value,
    round(max(try_to_double(latest_value)), 2) as max_value
from condition_obs
group by condition_code, condition_description, loinc_code, observation_description, observation_units
having count(*) >= 10
