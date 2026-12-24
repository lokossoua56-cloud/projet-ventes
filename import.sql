DROP TABLE IF EXISTS retail;
CREATE TABLE retail (
  invoice_no text,
  stock_code text,
  description text,
  quantity integer,
  invoice_date timestamp,
  unit_price numeric,
  customer_id integer,
  country text
);
\copy retail FROM 'retail.csv' WITH (FORMAT csv, HEADER true)
SELECT COUNT(*) FROM retail;
