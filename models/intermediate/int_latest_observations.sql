with observations as (
    select * from {{ ref('stg_observations') }}
),

ranked as (
    select
        patient_id,
        loinc_code,
        observation_description,
        observation_date,
        observation_value,
        observation_units,
        row_number() over (
            partition by patient_id, loinc_code
            order by observation_date desc
        ) as rn
    from observations
    where observation_value is not null
)

select
    patient_id,
    loinc_code,
    observation_description,
    observation_date as latest_observation_date,
    observation_value as latest_value,
    observation_units
from ranked
where rn = 1
