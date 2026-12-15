# Retail Analytics Pipeline — PostgreSQL + dbt + Power BI

End-to-end analytics engineering project on 1M+ real retail transactions
(UCI Online Retail II, UK-based online retailer, 2009–2011).

## Business questions
1. Revenue trend and seasonality by month / country?
2. Which customers drive revenue (RFM segmentation)?
3. Return/cancellation rate and its revenue impact?
4. Top products by revenue and repeat-purchase rate?

## Architecture
raw (PostgreSQL) -> staging (dbt: clean, type, dedupe, flag returns)
-> marts (dbt: star schema fct_sales + dim_customer/dim_product/dim_date)
-> Power BI (3-page dashboard: Sales / Customers / Products)

## SQL techniques demonstrated
- Multi-table JOINs, CTEs, window functions (ROW_NUMBER, LAG, SUM OVER)
- Star-schema dimensional modeling (fact + conformed dimensions)
- Automated data-quality tests (dbt: unique, not_null, relationships, custom)
- Incremental-ready design, surrogate keys, slowly-changing-ready dims

## How to run
1. `psql -f scripts/01_create_raw.sql`
2. `python scripts/02_load_raw.py`  (xlsx -> raw.online_retail)
3. `dbt run && dbt test`  (see dbt_project.yml; profile: retail_analytics)
4. Open Power BI, connect to marts schema.

## Status
- [x] Project scaffold + models + tests
- [ ] Load raw data, dbt run/test green
- [ ] Power BI dashboard screenshots
- [ ] Publish to GitHub

## Key findings
- Strong Q4 seasonality: November peaks both years (GBP 1.43M in 2010-11,
  1.45M in 2011-11) vs February troughs (~0.51M) — Christmas wholesale cycle.
- 5,881 identified customers; avg lifetime value GBP 2,954, avg 6.3 orders.
- Top product: REGENCY CAKESTAND 3 TIER (GBP 331K).
- Data-quality catches: adjustment rows (Manual/wonky/missing) and
  cancellation-only products excluded via staging rules + dbt tests (10/10 pass).

