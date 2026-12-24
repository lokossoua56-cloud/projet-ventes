CREATE OR REPLACE VIEW ventes_nettes AS
SELECT * FROM ventes
WHERE est_produit AND invoice_no NOT IN ('581483','541431','556444');

CREATE OR REPLACE VIEW annulations_nettes AS
SELECT * FROM annulations
WHERE est_produit AND invoice_no NOT IN ('C581484','C541433','C556445');

SELECT ROUND(SUM(montant)) AS ca,
  COUNT(DISTINCT invoice_no) AS commandes,
  ROUND(SUM(montant) / COUNT(DISTINCT invoice_no), 2) AS panier_moyen,
  COUNT(DISTINCT customer_id) AS clients
FROM ventes_nettes;

SELECT ROUND(100.0 * COUNT(*) FILTER (WHERE n > 1) / COUNT(*), 1) AS pct_clients_recurrents
FROM (SELECT customer_id, COUNT(DISTINCT invoice_no) AS n
  FROM ventes_nettes WHERE customer_id IS NOT NULL
  GROUP BY customer_id) c;

SELECT ROUND(SUM(montant)) AS montant_annule,
  ROUND(100 * SUM(montant) / (SELECT SUM(montant) FROM ventes_nettes), 2) AS taux_annulation
FROM annulations_nettes;
