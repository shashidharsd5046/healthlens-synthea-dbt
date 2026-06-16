with patients as (
    select * from {{ ref('int_patients_enriched') }}
),

diseases as (
    select
        patient_id,
        count(distinct condition_code) as total_disease_count,
        count(distinct case when condition_stop is null then condition_code end) as active_condition_count
    from {{ ref('stg_conditions') }}
    group by patient_id
),

medications as (
    select
        patient_id,
        count(distinct medication_code) as active_medication_count
    from {{ ref('stg_medications') }}
    where medication_stop is null or medication_stop >= current_date()
    group by patient_id
),

recent_encounters as (
    select
        patient_id,
        count(*) as encounters_last_12m
    from {{ ref('stg_encounters') }}
    where encounter_date >= dateadd('month', -12, current_date())
    group by patient_id
)

select
    p.patient_id,
    p.first_name,
    p.last_name,
    p.age_years,
    p.gender,
    p.is_deceased,
    coalesce(d.total_disease_count, 0) as total_disease_count,
    coalesce(d.active_condition_count, 0) as active_condition_count,
    coalesce(m.active_medication_count, 0) as active_medication_count,
    coalesce(re.encounters_last_12m, 0) as encounters_last_12m
from patients p
left join diseases d on p.patient_id = d.patient_id
left join medications m on p.patient_id = m.patient_id
left join recent_encounters re on p.patient_id = re.patient_id
