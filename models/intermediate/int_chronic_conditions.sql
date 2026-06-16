with conditions as (
    select * from {{ ref('stg_conditions') }}
),

chronic_codes as (
    select * from (values
        ('44054006', 'Diabetes mellitus type 2'),
        ('15777000', 'Diabetes mellitus type 1'),
        ('38341003', 'Hypertensive disorder'),
        ('59621000', 'Essential hypertension'),
        ('13645005', 'Chronic obstructive pulmonary disease'),
        ('185086009', 'Chronic obstructive bronchitis'),
        ('35489007', 'Depressive disorder'),
        ('36971009', 'Sinusitis'),
        ('195967001', 'Asthma'),
        ('53741008', 'Coronary heart disease'),
        ('399211009', 'History of myocardial infarction'),
        ('40055000', 'Chronic sinusitis'),
        ('428251008', 'History of appendectomy'),
        ('73211009', 'Diabetes mellitus'),
        ('230690007', 'Cerebrovascular accident'),
        ('82423001', 'Chronic pain'),
        ('46635009', 'Type 1 diabetes mellitus'),
        ('431855005', 'Chronic kidney disease stage 1'),
        ('431856006', 'Chronic kidney disease stage 2'),
        ('433144002', 'Chronic kidney disease stage 3'),
        ('431857002', 'Chronic kidney disease stage 4'),
        ('433146000', 'Chronic kidney disease stage 5')
    ) as t(code, label)
)

select
    c.patient_id,
    c.encounter_id,
    c.condition_code,
    c.condition_description,
    cc.label as chronic_category,
    c.condition_start,
    c.condition_stop,
    datediff('day', c.condition_start, coalesce(c.condition_stop, current_date())) as duration_days
from conditions c
inner join chronic_codes cc
    on c.condition_code = cc.code
