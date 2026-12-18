SELECT deliveries.*,couriers.name FROM deliveries INNER JOIN couriers ON couriers.id = deliveries.courier_id;

SELECT couriers.name,COUNT(deliveries.id) AS Nbr_livraison FROM deliveries RIGHT JOIN couriers ON couriers.id = deliveries.courier_id GROUP BY couriers.name;

SELECT couriers.name,deliveries.id  FROM couriers LEFT JOIN deliveries ON couriers.id = deliveries.courier_id WHERE deliveries.id is null;

SELECT couriers.name,SUM(amount) FROM couriers INNER JOIN deliveries ON couriers.id = deliveries.courier_id GROUP BY couriers.name;

SELECT couriers.name,COUNT(deliveries.id) AS Nbr_livraisons FROM couriers INNER JOIN deliveries ON couriers.id = deliveries.courier_id GROUP BY couriers.name;

SELECT couriers.name , SUM(deliveries.amount) AS Montant_Total FROM deliveries INNER JOIN couriers ON couriers.id = deliveries.courier_id GROUP BY couriers.id HAVING SUM(deliveries.amount) > 5000;

SELECT MAX(Montant_Total)
FROM (
    SELECT
        MONTH(delivery_date) AS Mois,
        SUM(amount) AS Montant_Total
    FROM deliveries
    GROUP BY MONTH(delivery_date)
) AS Resultat;

SELECT id, order_reference , amount FROM deliveries 
WHERE amount > ( SELECT AVG(amount) FROM deliveries);

SELECT MONTH(delivery_date) AS Mois,SUM(amount) AS Montant_Total FROM deliveries 
WHERE MONTH(delivery_date) IN (8, 9) GROUP BY MONTH(delivery_date);