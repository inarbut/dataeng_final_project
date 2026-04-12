{{ config(tags=['hourly']) }}
select
  date_trunc('hour', cast(event_timestamp as timestamp)) as hr, 
  count(*) as event_ct
from {{ ref('stg_events') }} e
group by hr