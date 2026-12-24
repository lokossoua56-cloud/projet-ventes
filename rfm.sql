CREATE OR REPLACE VIEW rfm AS
SELECT customer_id,
  DATE '2011-12-10' - MAX(invoice_date)::date AS recence,
  COUNT(DISTINCT invoice_no) AS frequence,
  SUM(montant) AS total
FROM ventes_nettes WHERE customer_id IS NOT NULL
GROUP BY customer_id;

CREATE OR REPLACE VIEW segments AS
SELECT *, CASE
  WHEN recence <= 30 AND frequence >= 5 THEN 'Champions'
  WHEN recence <= 90 AND frequence >= 3 THEN 'Fidèles'
  WHEN recence <= 90 THEN 'Récents occasionnels'
  WHEN frequence >= 3 THEN 'À risque'
  ELSE 'Inactifs' END AS segment
FROM rfm;

\copy (SELECT segment, COUNT(*) AS clients, ROUND(SUM(total)) AS ca, ROUND(100 * SUM(total) / SUM(SUM(total)) OVER (), 1) AS part_ca FROM segments GROUP BY segment ORDER BY 3 DESC) TO 'segments.csv' CSV HEADER
