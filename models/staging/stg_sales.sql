with src as (select * from {{ source('raw','online_retail') }}),
cleaned as (
  select
    invoice as invoice_id,
    stockcode as product_id,
    trim(description) as product_name,
    quantity,
    invoicedate::timestamp as invoice_ts,
    price as unit_price,
    customer_id,
    country,
    quantity * price as line_amount,
    (invoice like 'C%') as is_cancellation
  from src
  where quantity <> 0 and price >= 0 and stockcode ~ '^[0-9]{5}' and description = upper(description)
),
deduped as (
  select *, row_number() over (
    partition by invoice_id, product_id, invoice_ts, quantity, unit_price
    order by customer_id nulls last) as rn
  from cleaned)
select invoice_id, product_id, product_name, quantity, invoice_ts,
  unit_price, customer_id, country, line_amount, is_cancellation
from deduped where rn = 1
