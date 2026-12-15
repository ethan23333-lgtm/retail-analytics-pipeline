-- fails if any non-cancellation line has negative amount
select * from {{ ref('fct_sales') }} where not is_cancellation and line_amount < 0
