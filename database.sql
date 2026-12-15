
-- Création de la base de données

SHOW databases;
CREATE DATABASE 
use delivery_service;

-- Création les tableaux

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS couriers;
create table couriers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) not null,
    phone VARCHAR(100) not null unique,
    vehicle_type ENUM('motorcycle', 'car') not null,
    description TEXT
);
show tables;
create table deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_reference VARCHAR(100) not null unique,
    description VARCHAR(100) not null,
    amount DECIMAL(10,2) not null check (amount > 0),
    status ENUM('pending','delivered') not null DEFAULT 'pending',
    delivery_date date not null,
    courier_id INT not null,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

-- Insertion et manipulation des données

INSERT INTO couriers (name, phone , vehicle_type,description) 
values ('Zakaria Zitouni','0654133152','motorcycle','Bonne connaissance de la ville'),
('Salah-eddine Mesbahi','0612345678','car','Livreur expérimenté'),
('Sara Berrada','0687654321','motorcycle','Livreuse rapide'),
('Hamza Idrissi','0690785645','motorcycle','Disponible le weekend'),
('Sami Bennani', '0670123456', 'car', 'Livreur professionnel'),
('Bilal Fikri', '0601234567', 'motorcycle', 'Sérieux et organisé');

SELECT * FROM couriers;

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
values ('Smartphone Samsung Galaxy A15', '128GB, 6GB RAM, écran AMOLED', 1800.00, 'delivered', '2026-08-21', 1),
('Nike Air Max Sneakers', 'Chaussures sport, couleur noire', 950.00, 'pending', '2026-09-02', 2),
('Casque JBL Tune 520BT', 'Casque Bluetooth, autonomie 57 heures', 450.00, 'delivered', '2026-09-04', 3),
('Machine à café Moulinex', 'Machine à café filtre, 1.25 litre', 1200.00, 'pending', '2026-09-07', 1),
('Sac à dos Adidas', 'Sac à dos noir, capacité 25 litres', 350.00, 'delivered', '2026-09-10', 2),
('Télévision Samsung 32 pouces', 'Smart TV HD, écran LED', 2800.00, 'pending', '2026-09-11', 4),
('Souris Logitech G502', 'Souris gaming, 11 boutons programmables', 550.00, 'delivered', '2026-09-15', 3),
('Clavier mécanique Redragon', 'Clavier RGB, switches mécaniques', 420.00, 'pending', '2026-09-17', 5),
('Tablette Samsung Galaxy Tab A9', '64GB, écran 8.7 pouces', 1900.00, 'delivered', '2026-09-26', 2),
('Montre Xiaomi Redmi Watch 4', 'Écran AMOLED, suivi sportif', 850.00, 'pending', '2026-10-01', 4),
('AirPods 3 Apple', 'Écouteurs sans fil, boîtier de recharge', 2100.00, 'delivered', '2026-10-03', 5),
('Aspirateur Bosch', 'Aspirateur sans sac, puissance 700W', 1600.00, 'pending', '2026-10-04', 1),
('Four électrique Moulinex', 'Four électrique, capacité 19 litres', 750.00, 'delivered', '2026-10-09', 2),
('Veste Nike Sportswear', 'Veste légère, taille L, couleur noire', 700.00, 'pending', '2026-10-14', 4),
('Disque SSD Kingston 1TB', 'SSD externe, stockage 1TB', 950.00, 'delivered', '2026-10-15', 3),
('Imprimante HP DeskJet', 'Imprimante multifonction, Wi-Fi', 800.00, 'pending', '2026-10-19', 1),
('Écran LG 24 pouces', 'Écran Full HD, résolution 1920x1080', 1450.00, 'delivered', '2026-10-21', 2),
('Power Bank Xiaomi 20000mAh', 'Batterie externe, charge rapide', 280.00, 'pending', '2026-10-22', 4),
('Micro-ondes Samsung 23L', 'Micro-ondes, puissance 800W', 1100.00, 'delivered', '2026-10-29', 3),
('Parfum Zara 100ml', 'Eau de parfum, fragrance pour homme', 400.00, 'pending', '2026-11-03', 6),
('Routeur TP-Link Archer C6', 'Routeur Wi-Fi double bande AC1200', 450.00, 'delivered', '2026-11-04', 2),
('Chaise de bureau ergonomique', 'Chaise réglable avec support lombaire', 1300.00, 'pending', '2026-11-07', 5),
('Smartwatch Huawei Watch Fit 3', 'Écran AMOLED, GPS intégré', 1400.00, 'delivered', '2026-11-08', 6),
('Trottinette électrique Xiaomi', 'Autonomie jusqu’à 30 km', 3900.00, 'pending', '2026-11-13', 1),
('Enceinte Bluetooth JBL Flip 6', 'Enceinte portable, résistante à l’eau', 1100.00, 'delivered', '2026-11-18', 2),
('Manette PS5 DualSense', 'Manette sans fil, retour haptique', 750.00, 'pending', '2026-11-26', 4),
('Fer à repasser Philips', 'Fer vapeur, puissance 2400W', 500.00, 'delivered', '2026-12-01', 3),
('Chaussures Adidas Runfalcon', 'Chaussures running, couleur blanche', 650.00, 'pending', '2026-12-02', 1),
('Webcam Logitech C920', 'Webcam Full HD 1080p avec microphone', 900.00, 'delivered', '2026-12-08', 6),
('Batterie externe Anker 10000mAh', 'Power Bank compacte, charge rapide', 320.00, 'pending', '2026-12-11', 4);

SELECT * FROM deliveries;

-- Modifier une livraison existante

UPDATE deliveries
SET courier_id = 6
WHERE id = 2;

-- Supprimer une livraison existante (order 04)

DELETE FROM deliveries
WHERE order_reference = 'Machine à café Moulinex';
