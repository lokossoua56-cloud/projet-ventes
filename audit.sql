SELECT
  COUNT(*) AS total,
  COUNT(*) FILTER (WHERE customer_id IS NULL) AS sans_client,
  COUNT(*) FILTER (WHERE description IS NULL) AS sans_description,
  COUNT(*) FILTER (WHERE invoice_no LIKE 'C%') AS lignes_annulees,
  COUNT(*) FILTER (WHERE quantity <= 0) AS quantites_negatives,
  COUNT(*) FILTER (WHERE unit_price <= 0) AS prix_nuls_ou_negatifs,
  MIN(invoice_date) AS debut,
  MAX(invoice_date) AS fin
FROM retail;

SELECT COALESCE(SUM(n - 1), 0) AS doublons
FROM (
  SELECT COUNT(*) AS n FROM retail
  GROUP BY invoice_no, stock_code, description, quantity,
           invoice_date, unit_price, customer_id, country
  HAVING COUNT(*) > 1
) d;
