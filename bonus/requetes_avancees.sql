-- Afficher chaque livraison avec le nom du livreur responsable.
SELECT deliveries.*,couriers.name FROM deliveries INNER JOIN couriers ON couriers.id_courier = deliveries.courier_id;

-- Afficher tous les livreurs avec le nombre de leurs livraisons
-- même ceux qui n'ont effectué aucune livraison.
SELECT couriers.name,COUNT(deliveries.id_delivery) AS Nbr_livraison FROM deliveries RIGHT JOIN couriers ON couriers.id_courier = deliveries.courier_id GROUP BY couriers.name;

-- Afficher les livreurs qui n'ont effectué aucune livraison.
SELECT couriers.name,deliveries.id_delivery  FROM couriers LEFT JOIN deliveries ON couriers.id_courier = deliveries.courier_id WHERE deliveries.id_delivery not in (SELECT id_delivery FROM deliveries);

-- Calculer le montant total des livraisons pour chaque livreur.
SELECT couriers.name,SUM(amount) FROM couriers INNER JOIN deliveries ON couriers.id_courier = deliveries.courier_id GROUP BY couriers.name;

-- Compter le nombre de livraisons effectuées par chaque livreur.
SELECT couriers.name,COUNT(deliveries.id_delivery) AS Nbr_livraisons FROM couriers INNER JOIN deliveries ON couriers.id_courier = deliveries.courier_id GROUP BY couriers.name;

-- Afficher les livreurs dont le montant total des livraisons dépasse 5 000 DH.
SELECT couriers.name , SUM(deliveries.amount) AS Montant_Total FROM deliveries INNER JOIN couriers ON couriers.id_courier = deliveries.courier_id GROUP BY couriers.id_courier HAVING SUM(deliveries.amount) > 5000;

-- Trouver le mois avec le montant total des livraisons le plus élevé.
SELECT MAX(Montant_Total)
FROM (
    SELECT
        MONTH(delivery_date) AS Mois,
        SUM(amount) AS Montant_Total
    FROM deliveries
    GROUP BY MONTH(delivery_date)
) AS Resultat;

-- Afficher les livraisons dont le montant est supérieur à la moyenne.
SELECT id_delivery, order_reference , amount FROM deliveries 
WHERE amount > ( SELECT AVG(amount) FROM deliveries);

-- Comparer le montant total des livraisons entre deux mois différents.
SELECT MONTH(delivery_date) AS Mois,SUM(amount) AS Montant_Total FROM deliveries 
WHERE MONTH(delivery_date) IN (8, 9) GROUP BY MONTH(delivery_date);