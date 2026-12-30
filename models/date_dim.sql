WITH CTE as (
    select 
    TO_TIMESTAMP(STARTED_AT ) as STARTED_AT,
    DATE(TO_TIMESTAMP(STARTED_AT )) as date_started_at,
    HOUR(TO_TIMESTAMP(STARTED_AT )) as hour_started_At,
    DAYNAME(TO_TIMESTAMP(STARTED_AT )) as dayname,
    CASE when DAYNAME(TO_TIMESTAMP(STARTED_AT )) in ('Sat', 'Sun')
    THEN 'Weekend' else 'weekday' end as day_type,
    MONTH(TO_TIMESTAMP(STARTED_AT )) as month_started,
    CASE when MONTH(TO_TIMESTAMP(STARTED_AT )) in (12,1,2)
    then 'Winter'
    when  MONTH(TO_TIMESTAMP(STARTED_AT )) in (3,4,5)
    then 'Spring'
    when  MONTH(TO_TIMESTAMP(STARTED_AT )) in (6,7,8)
    then 'Summer'
    else 'Autum' end as season,
    {{function('STARTED_AT')}}
    from {{source('demo','bike')}}
    where started_at!='started_at'
)
select * from CTE