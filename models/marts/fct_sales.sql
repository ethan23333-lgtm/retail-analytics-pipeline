select
  md5(invoice_id || '|' || product_id || '|' || invoice_ts::text || '|' ||
      quantity::text || '|' || unit_price::text || '|' ||
      coalesce(customer_id::text,'') || '|' || country) as sales_key,
  invoice_id, product_id, customer_id,
  invoice_ts::date as date_key,
  country, quantity, unit_price, line_amount, is_cancellation
from {{ ref('stg_sales') }}
