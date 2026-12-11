-- check overall conversion & drop-off per payment method
select 
    payment_method,
    count(*) as total_trx,
    count(case when status = 'SUCCESS' then 1 end) as success_trx,
    count(case when status = 'FAILED' then 1 end) as failed_trx,
    count(case when status = 'DROPPED_OFF' then 1 end) as dropped_trx,
    round(avg(case when status = 'SUCCESS' then 100.0 else 0 end), 2) as success_rate,
    round(avg(case when status = 'DROPPED_OFF' then 100.0 else 0 end), 2) as dropoff_rate
from checkout_transactions
group by 1
order by total_trx desc;


-- track daily share per payment method (good for monitoring new VA adoption)
select 
    date(created_at) as trx_date,
    payment_method,
    count(*) as success_trx,
    round(
        count(*) * 100.0 / sum(count(*)) over (partition by date(created_at)), 
        2
    ) as daily_share_pct
from checkout_transactions
where status = 'SUCCESS'
group by 1, 2
order by trx_date, daily_share_pct desc;


-- breakdown where users drop off or fail (ux friction vs partner timeout)
select 
    payment_method,
    status,
    failure_reason,
    count(*) as total
from checkout_transactions
where status != 'SUCCESS'
group by 1, 2, 3
order by total desc;
