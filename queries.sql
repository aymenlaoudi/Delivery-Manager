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
