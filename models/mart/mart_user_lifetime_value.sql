{{ config(tags=['daily']) }}
select u.user_id as user_id, 
min(u.signup_timestamp) as signup_time, 
sum(p.amount_usd) as total_ltv
from {{ ref('stg_users') }} u join {{ ref('stg_payments') }} p on u.user_id = p.user_id
group by user_id