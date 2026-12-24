\copy (SELECT to_char(invoice_date,'YYYY-MM') AS mois, ROUND(SUM(montant)) AS ca, COUNT(DISTINCT invoice_no) AS commandes FROM ventes_nettes GROUP BY 1 ORDER BY 1) TO 'mois.csv' CSV HEADER
\copy (SELECT country AS pays, ROUND(SUM(montant)) AS ca, COUNT(DISTINCT invoice_no) AS commandes FROM ventes_nettes GROUP BY 1 ORDER BY 2 DESC LIMIT 10) TO 'pays.csv' CSV HEADER
\copy (SELECT stock_code, MAX(description) AS produit, ROUND(SUM(montant)) AS ca, SUM(quantity) AS quantite FROM ventes_nettes GROUP BY 1 ORDER BY 3 DESC LIMIT 10) TO 'produits.csv' CSV HEADER
