SELECT 'vente' AS type, invoice_no, stock_code, quantity, ROUND(montant) AS montant, customer_id
FROM (SELECT * FROM ventes ORDER BY montant DESC LIMIT 6) v
UNION ALL
SELECT 'annulation', invoice_no, stock_code, quantity, ROUND(montant), customer_id
FROM (SELECT * FROM annulations ORDER BY montant DESC LIMIT 6) a;
