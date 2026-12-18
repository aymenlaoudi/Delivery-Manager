-- Recherche et filtrage des livraisons

-- Afficher toutes les livraisons enregistrées.
SELECT * FROM deliveries;

-- Afficher uniquement les livraisons en attente.
SELECT * FROM deliveries
WHERE status = 'pending';

-- Afficher uniquement les livraisons effectuées.
SELECT * FROM deliveries
WHERE status = 'delivered';

-- Afficher les livraisons dont le montant dépasse 500 DH.
SELECT * FROM deliveries
WHERE amount > 500;

-- Afficher les livraisons effectuées entre deux dates.
SELECT * FROM deliveries 
WHERE status = 'delivered' AND delivery_date BETWEEN '2026-09-10' AND '2026-10-20';

-- Afficher les livraisons d'un livreur précis.
SELECT * FROM deliveries 
WHERE courier_id = 2;

-- Rechercher les livraisons contenant un mot précis dans la description.
SELECT * FROM deliveries 
WHERE description LIKE '%capacité%';

-- Trier les livraisons par date ou par montant.
SELECT * FROM deliveries ORDER BY delivery_date;
SELECT * FROM deliveries ORDER BY delivery_date DESC;
SELECT * FROM deliveries ORDER BY amount;

-- Afficher les 5 livraisons avec les montants les plus élevés.
SELECT * FROM deliveries ORDER BY amount desc LIMIT 5;

-- Afficher les 10 dernières livraisons enregistrées.
SELECT * FROM deliveries ORDER BY delivery_date desc LIMIT 10;

-- Calculs et statistiques sur les livraisons

-- Calculer le montant total de toutes les livraisons.
SELECT SUM(amount) AS Montant_total FROM deliveries;

-- Calculer le montant total des livraisons effectuées.
SELECT SUM(amount) FROM deliveries
WHERE status = 'delivered';

-- Calculer le montant total des livraisons en attente.
SELECT SUM(amount) AS Montant_total FROM deliveries
WHERE status = 'pending';

-- Compter le nombre total de livraisons.
SELECT COUNT(*) AS nbr_total_de_livraisons FROM deliveries;

-- Calculer le montant moyen des livraisons.
SELECT ROUND(AVG(amount), 2) AS Montant_Moyen FROM deliveries;

-- Trouver la livraison avec le montant le plus élevé.
SELECT MAX(amount) AS livraison_la_plus_chere FROM deliveries;


-- Trouver la livraison avec le montant le moins élevé.
SELECT MIN(amount) AS livraison_la_moins_chere FROM deliveries;

-- Calculer le montant total des livraisons effectuées pendant un mois précis.
SELECT SUM(amount) FROM deliveries AS total_amount
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-11-01' AND status = 'delivered';

-- Compter le nombre de livraisons effectuées pendant un mois précis.
SELECT COUNT(id_delivery) FROM deliveries
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-11-01' AND status = 'delivered';

