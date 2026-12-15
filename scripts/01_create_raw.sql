create schema if not exists raw;
create table if not exists raw.online_retail (
  invoice text, stockcode text, description text, quantity int,
  invoicedate timestamp, price numeric, customer_id int, country text);
