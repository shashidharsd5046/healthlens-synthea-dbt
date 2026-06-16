with patients as (
    select * from {{ ref('stg_patients') }}
)

select
    patient_id,
    birth_date,
    death_date,
    first_name,
    last_name,
    gender,
    race,
    ethnicity,
    marital_status,
    address,
    case when death_date is null then false else true end as is_deceased,
    case
        when death_date is not null then datediff('year', birth_date, death_date)
        else datediff('year', birth_date, current_date())
    end as age_years,
    datediff('year', birth_date, current_date()) as age_today
from patients
where birth_date is not null
