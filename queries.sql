-- Recherche et filtrage des livraisons

SELECT * FROM deliveries;

SELECT * FROM deliveries
WHERE status = 'pending';

SELECT * FROM deliveries
WHERE status = 'delivered';

SELECT * FROM deliveries
WHERE amount > 500;

SELECT * FROM deliveries 
WHERE status = 'delivered' AND delivery_date BETWEEN '2026-09-10' AND '2026-10-20';

SELECT * FROM deliveries 
WHERE courier_id = 2;

SELECT * FROM deliveries 
WHERE description LIKE '%capacité%';

SELECT * FROM deliveries ORDER BY delivery_date;
SELECT * FROM deliveries ORDER BY delivery_date DESC;
SELECT * FROM deliveries ORDER BY amount;

SELECT * FROM deliveries ORDER BY amount desc LIMIT 5;

SELECT * FROM deliveries ORDER BY delivery_date desc LIMIT 10;

-- Calculs et statistiques sur les livraisons

SELECT SUM(amount) AS Montant_total FROM deliveries;

SELECT SUM(amount) FROM deliveries
WHERE status = 'delivered';

SELECT SUM(amount) AS Montant_total FROM deliveries
WHERE status = 'pending';

SELECT COUNT(*) AS nbr_total_de_livraisons FROM deliveries;

SELECT ROUND(AVG(amount), 2) AS Montant_Moyen FROM deliveries;

SELECT MAX(amount) AS livraison_la_plus_chere FROM deliveries;

SELECT MIN(amount) AS livraison_la_moins_chere FROM deliveries;

SELECT SUM(amount) FROM deliveries AS total_amount
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-11-01' AND status = 'delivered';

SELECT COUNT(id) FROM deliveries
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-11-01' AND status = 'delivered';

