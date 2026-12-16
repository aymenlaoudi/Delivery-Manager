-- Création de la base de données

SHOW databases;
CREATE DATABASE 
USE delivery_service;

-- Création les tableaux

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS couriers;
CREATE TABLE couriers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) not null,
    phone VARCHAR(100) not null unique,
    vehicle_type ENUM('motorcycle', 'car') not null,
    description TEXT
);
SHOW tables;
CREATE TABLE deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_reference VARCHAR(100) not null unique,
    description VARCHAR(100) not null,
    amount DECIMAL(10,2) not null check (amount > 0),
    status ENUM('pending','delivered') not null DEFAULT 'pending',
    delivery_date date not null,
    courier_id INT not null,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
SHOW tables;