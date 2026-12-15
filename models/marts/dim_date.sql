select d::date as date_key, extract(year from d)::int as year,
  extract(month from d)::int as month, extract(dow from d)::int as day_of_week,
  to_char(d,'YYYY-MM') as year_month
from generate_series('2009-01-01'::date,'2011-12-31'::date,'1 day') d
