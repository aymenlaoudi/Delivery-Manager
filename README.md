# Delivery Manager

## 1. Contexte du projet

Delivery Manager est un projet de gestion des livraisons qui permet d'enregistrer les commandes, de les associer aux livreurs et de suivre leur état.

L'objectif est de concevoir une base de données fiable pour organiser les informations et faciliter la gestion des livraisons, avec des données réalistes et des requêtes SQL pour consulter les commandes et analyser l'activité du service.

---

## 2. Technologies utilisées

| Technologie | Rôle |
|---|---|
| **MySQL** | Système de gestion de base de données relationnelle, simple et très utilisé |
| **Git / GitHub** | Versionner et partager le projet |

---

## 3. Structure du projet

```
Delivery-Manager/
├── database.sql              # Création de la base de données et des tables
├── data.sql                  # Insertion, modification et suppression des données
├── queries.sql               # Requêtes de recherche, filtrage et statistiques
├── README.md                 # Présentation du projet et ordre d'exécution
├── bonus/
│   └── requetes_avancees.sql # Requêtes avancées (jointures, GROUP BY...)
└── erd/
    └── erd.png               # Diagramme entité-relation (ERD)
```

---

## 4. Contenu des fichiers

| Fichier | Contenu |
|---|---|
| `database.sql` | `CREATE DATABASE`, `CREATE TABLE` (couriers, deliveries) avec toutes les contraintes |
| `data.sql` | `INSERT INTO` 6+ livreurs, 30+ livraisons, puis un `UPDATE` et un `DELETE` |
| `queries.sql` | Recherche, filtrage, tri, calculs et statistiques |
| `bonus/requetes_avancees.sql` | Requêtes avancées en plus de ce que le client demande |
| `erd/erd.png` | Schéma visuel des tables et de leur relation |

---

## 5. Schéma ERD

<img width="2976" height="726" alt="image" src="https://github.com/user-attachments/assets/ce4217db-1bab-4d5a-8de5-ae21efc12f01" />


### Pourquoi ces choix ?

- **`PRIMARY KEY` + `AUTO_INCREMENT`** : chaque ligne a un identifiant unique, généré automatiquement.
- **`VARCHAR` pour `phone`** : un numéro peut commencer par `0` ou `+212`, ce n'est pas un nombre de calcul.
- **`UNIQUE` sur `phone`** : deux livreurs ne peuvent pas avoir le même numéro.
- **`ENUM`** : limite les valeurs permises (`motorcycle`/`car`, `pending`/`delivered`).
- **`description` en `TEXT` (optionnel)** : texte long, sans `NOT NULL`, car cette information n'est pas toujours nécessaire.
- **`UNIQUE` sur `order_reference`** : chaque commande a une référence unique, pas de doublon.
- **`NOT NULL`** : les champs importants (nom, téléphone, montant, statut, date) sont obligatoires.
- **`DECIMAL` pour `amount`** : précis pour l'argent (pas d'erreurs d'arrondi comme `FLOAT`).
- **`DATE` pour `delivery_date`** : on stocke seulement la date de la livraison (pas l'heure).
- **`courier_id NOT NULL`** : une livraison ne peut pas exister sans livreur.
- **`FOREIGN KEY`** : on ne peut pas créer une livraison pour un livreur qui n'existe pas.

---

## 6. Travail réalisé

### Étape 1 — Création (`database.sql`)

Création de la base `delivery_service` et des tables `couriers` puis `deliveries`, avec clés primaires, clé étrangère et contraintes (`NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`).

### Étape 2 — Données (`data.sql`)

- insertion de 6+ livreurs, 30+ livraisons ;
- `UPDATE` (modifier une livraison) et `DELETE` (supprimer une livraison), toujours avec `WHERE`.

### Étape 3 — Recherche et filtrage (`queries.sql`)

- J'ai effectué une recherche de toutes les livraisons enregistrées (`SELECT *`).
- J'ai effectué une recherche des livraisons en attente uniquement (`WHERE status = 'pending'`).
- J'ai effectué une recherche des livraisons effectuées uniquement (`WHERE status = 'delivered'`).
- J'ai effectué une recherche des livraisons dont le montant dépasse 500 DH (`WHERE amount > 500`).
- J'ai effectué une recherche des livraisons effectuées entre deux dates (`WHERE` + `BETWEEN`).
- J'ai effectué une recherche des livraisons associées à un livreur précis (`WHERE courier_id`).
- J'ai effectué une recherche des livraisons dont la description contient un mot précis (`LIKE '%capacité%'`).
- J'ai effectué une recherche des livraisons triées par date ou par montant (`ORDER BY`).
- J'ai effectué une recherche des 5 livraisons ayant les montants les plus élevés (`ORDER BY amount DESC` + `LIMIT 5`).
- J'ai effectué une recherche des 10 dernières livraisons enregistrées (`ORDER BY` + `LIMIT 10`).

### Étape 4 — Statistiques (`queries.sql`)

- J'ai calculé le montant total de toutes les livraisons (`SUM(amount)`).
- J'ai calculé le montant total des livraisons effectuées (`SUM` + `WHERE status = 'delivered'`).
- J'ai calculé le montant total des livraisons en attente (`SUM` + `WHERE status = 'pending'`).
- J'ai calculé le nombre total de livraisons (`COUNT(*)`).
- J'ai calculé le montant moyen des livraisons (`AVG(amount)`).
- J'ai déterminé le montant le plus élevé (`MAX(amount)`).
- J'ai déterminé le montant le moins élevé (`MIN(amount)`).
- J'ai calculé le total et le nombre de livraisons effectuées pour un mois précis (`SUM`, `COUNT`, `WHERE` + `MONTH()` + `YEAR()`).

---

## 7. Ce que j'ai appris

- Concevoir une base **relationnelle** avec deux tables liées.
- Choisir les bons **types de données** (`DECIMAL`, `ENUM`, `DATE`, `VARCHAR`).
- Protéger les données avec les **contraintes**.
- Utiliser `INSERT`, `UPDATE`, `DELETE` (et ne jamais oublier `WHERE`).
- Filtrer et trier : `WHERE`, `LIKE`, `BETWEEN`, `ORDER BY`, `LIMIT`.
- Calculer : `SUM`, `COUNT`, `AVG`, `MIN`/`MAX`.
- Aller plus loin avec `JOIN` et `GROUP BY`.

---

## 👤 Auteur

**Aymen LAOUDI**
