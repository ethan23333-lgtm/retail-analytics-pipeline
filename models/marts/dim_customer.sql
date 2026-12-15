with orders as (
  select customer_id, invoice_id, invoice_ts, line_amount
  from {{ ref('stg_sales') }}
  where customer_id is not null and not is_cancellation),
agg as (
  select customer_id,
    min(invoice_ts) as first_order_ts, max(invoice_ts) as last_order_ts,
    count(distinct invoice_id) as order_count, sum(line_amount) as lifetime_value
  from orders group by 1)
select *,
  ntile(5) over (order by last_order_ts) as recency_score,
  ntile(5) over (order by order_count) as frequency_score,
  ntile(5) over (order by lifetime_value) as monetary_score
from agg
