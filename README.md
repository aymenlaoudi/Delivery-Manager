# Delivery Service

## 1. Contexte du projet

Une entreprise locale de livraison veut une première version de son application de gestion des commandes.

Le client veut surtout une **base de données fiable** pour :

- enregistrer les commandes des clients ;
- associer chaque commande à un livreur ;
- suivre les livraisons (en attente / effectuées) ;
- avoir des statistiques sur l'activité.

---

## 2. Technologies utilisées

| Technologie | Rôle |
|---|---|
| **MySQL** | Système de gestion de base de données relationnelle, simple et très utilisé |
| **Git / GitHub** | Versionner et partager le projet |

---

## 3. Structure du projet

```
delivery-service/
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
| `data.sql` | 6+ livreurs, 30+ livraisons, puis un `UPDATE` et un `DELETE` |
| `queries.sql` | Recherche, filtrage, tri, calculs et statistiques |
| `bonus/requetes_avancees.sql` | Requêtes avancées en plus de ce que le client demande |
| `erd/erd.png` | Schéma visuel des tables et de leur relation |

---

## 5. Schéma ERD

<img width="2976" height="726" alt="image" src="https://github.com/user-attachments/assets/ce4217db-1bab-4d5a-8de5-ae21efc12f01" />


### Pourquoi ces choix ?

- **`DECIMAL` pour `amount`** : précis pour l'argent (pas d'erreurs d'arrondi comme `FLOAT`).
- **`VARCHAR` pour `phone`** : un numéro peut commencer par `0` ou `+212`, ce n'est pas un nombre de calcul.
- **`ENUM`** : limite les valeurs permises (`motorcycle`/`car`, `pending`/`delivered`).
- **`CHECK (amount > 0)`** : empêche un montant nul ou négatif.
- **`FOREIGN KEY`** : on ne peut pas créer une livraison pour un livreur qui n'existe pas.
- **`DEFAULT 'pending'`** : une nouvelle livraison est en attente par défaut.

---

## 6. Travail réalisé

### Étape 1 — Création (`database.sql`)

Création de la base `delivery_service` et des tables `couriers` puis `deliveries`, avec clés primaires, clé étrangère et contraintes (`NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`).

### Étape 2 — Données (`data.sql`)

- 6+ livreurs, 30+ livraisons ;
- montants, statuts et dates **variés**, répartis sur **plusieurs mois** ;
- 1 `UPDATE` (modifier une livraison) et 1 `DELETE` (supprimer une livraison), toujours avec `WHERE`.

### Étape 3 — Recherche et filtrage (`queries.sql`)

- toutes les livraisons ;
- en attente / effectuées (`WHERE status`) ;
- montant > 500 DH ;
- entre deux dates (`BETWEEN`) ;
- par livreur (`courier_id`) ;
- description contenant un mot (`LIKE '%mot%'`) ;
- tri par date ou montant (`ORDER BY`) ;
- top 5 montants et 10 dernières livraisons (`LIMIT`).

### Étape 4 — Statistiques (`queries.sql`)

- montant total, total effectuées, total en attente (`SUM`) ;
- nombre total de livraisons (`COUNT`) ;
- montant moyen (`AVG`) ;
- montant le plus élevé et le moins élevé ;
- total et nombre de livraisons effectuées pour un mois précis (`MONTH`, `YEAR`).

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
