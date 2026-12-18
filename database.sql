DROP DATABASE delivery_service;

-- Création de la base de données

CREATE DATABASE delivery_service;
USE delivery_service;

-- Création les tableaux

CREATE TABLE couriers (
    id_courier INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) not null,
    phone VARCHAR(100) not null unique,
    vehicle_type ENUM('motorcycle', 'car') not null,
    description TEXT
);

CREATE TABLE deliveries (
    id_delivery INT PRIMARY KEY AUTO_INCREMENT,
    order_reference VARCHAR(100) not null unique,
    description VARCHAR(100) not null,
    amount DECIMAL(10,2) not null check (amount > 0),
    status ENUM('pending','delivered') not null DEFAULT 'pending',
    delivery_date date not null,
    courier_id INT not null,
    FOREIGN KEY (courier_id) REFERENCES couriers(id_courier) ON DELETE CASCADE
);
SHOW tables;