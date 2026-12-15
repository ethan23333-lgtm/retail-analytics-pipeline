"""Load UCI Online Retail II xlsx (both sheets) into raw.online_retail."""
import pandas as pd
from sqlalchemy import create_engine
URL = "postgresql+psycopg2://localhost:5432/retail_analytics"
xls = pd.ExcelFile("data/raw/online_retail_II.xlsx")
df = pd.concat([xls.parse(s) for s in xls.sheet_names], ignore_index=True)
df.columns = [c.strip().lower().replace(" ","_") for c in df.columns]
df = df.rename(columns={"customer_id":"customer_id"})
df.to_sql("online_retail", create_engine(URL), schema="raw",
          if_exists="replace", index=False, chunksize=10000)
print(f"loaded {len(df):,} rows")
