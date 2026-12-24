\echo 1. Codes exclus comme non-produits
SELECT stock_code, COUNT(*) AS lignes, ROUND(SUM(montant)) AS montant
FROM ventes WHERE NOT est_produit GROUP BY 1 ORDER BY 3 DESC LIMIT 12;

\echo 2. Operation de 38970
SELECT invoice_no, stock_code, quantity, unit_price, invoice_date
FROM propre WHERE invoice_no IN ('556444','C556445');

\echo 3. Seuil des grosses commandes
SELECT COUNT(*) AS commandes,
  COUNT(*) FILTER (WHERE total > 5000) AS plus_de_5000,
  COUNT(*) FILTER (WHERE total > 10000) AS plus_de_10000
FROM (SELECT invoice_no, SUM(montant) AS total FROM ventes_nettes GROUP BY 1) c;

\echo 4. Sensibilite des seuils de segmentation
SELECT d AS jours, f AS commandes_min,
  ROUND(100.0 * COUNT(*) FILTER (WHERE recence <= d AND frequence >= f) / COUNT(*), 1) AS pct_clients,
  ROUND(100 * SUM(total) FILTER (WHERE recence <= d AND frequence >= f) / SUM(total), 1) AS pct_ca
FROM rfm, (VALUES (60),(90),(120)) a(d), (VALUES (3),(4)) b(f)
GROUP BY d, f ORDER BY d, f;
