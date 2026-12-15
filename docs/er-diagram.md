```mermaid
erDiagram
  fct_sales }o--|| dim_customer : customer_id
  fct_sales }o--|| dim_product : product_id
  fct_sales }o--|| dim_date : date_key
  fct_sales { string sales_key PK string invoice_id int quantity numeric line_amount boolean is_cancellation }
  dim_customer { int customer_id PK int order_count numeric lifetime_value int recency_score }
  dim_product { string product_id PK string product_name numeric revenue }
  dim_date { date date_key PK int year int month }
```
