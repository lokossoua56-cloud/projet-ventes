DROP VIEW IF EXISTS ventes, annulations;
DROP TABLE IF EXISTS propre;
CREATE TABLE propre AS
SELECT DISTINCT *, stock_code ~ '^[0-9]{5}' AS est_produit
FROM retail;

CREATE VIEW ventes AS
SELECT *, quantity * unit_price AS montant FROM propre
WHERE invoice_no ~ '^[0-9]' AND quantity > 0 AND unit_price > 0;

CREATE VIEW annulations AS
SELECT *, -quantity * unit_price AS montant FROM propre
WHERE invoice_no LIKE 'C%' AND unit_price > 0;

SELECT COUNT(*) AS lignes_propres FROM propre;
SELECT COUNT(*) AS lignes, ROUND(SUM(montant), 2) AS chiffre_affaires FROM ventes;
SELECT COUNT(*) AS lignes, ROUND(SUM(montant), 2) AS montant_annule FROM annulations;
