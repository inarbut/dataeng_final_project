{{ config(tags=['hourly']) }}
select
  user_id, event_name, 
  count(event_id) as num_events,
  rank() over (partition by event_name order by count(event_id) desc) as rnk
from {{ ref('stg_events') }}
group by user_id, event_name