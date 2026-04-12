{{ config(tags=['daily']) }}
select
  cast(event_timestamp as date) as activity_date,
  count(distinct user_id) as dau
from {{ ref('stg_events') }}
group by activity_date