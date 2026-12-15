import pandas as pd, matplotlib.pyplot as plt
from sqlalchemy import create_engine
e = create_engine("postgresql+psycopg2://localhost:5432/retail_analytics")
m = pd.read_sql("""select d.year_month, sum(f.line_amount) revenue
  from public_marts.fct_sales f join public_marts.dim_date d using(date_key)
  where not f.is_cancellation group by 1 order by 1""", e)
plt.figure(figsize=(12,5)); plt.plot(m.year_month, m.revenue, marker='o')
plt.xticks(rotation=45); plt.title('Monthly Revenue (GBP)'); plt.tight_layout()
plt.savefig('docs/monthly_revenue.png', dpi=150)
p = pd.read_sql("select product_name, revenue from public_marts.dim_product order by revenue desc limit 10", e)
plt.figure(figsize=(10,6)); plt.barh(p.product_name[::-1], p.revenue[::-1])
plt.title('Top 10 Products by Revenue'); plt.tight_layout()
plt.savefig('docs/top_products.png', dpi=150)
print('charts done')
