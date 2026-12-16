--la creation de base donnée:
CREATE DATABASE articlManager;
 USE articlManager;
 USE articlManager;
-- definition des tables:
 CREATE TABLE categories(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    descreption TEXT NOT NULL);
 DESCRIBE categories;
 CREATE TABLE articl (
        id INT AUTO_INCREMENT PRIMARY KEY,
        ref INT NOT NULL UNIQUE,
        nom VARCHAR(100) NOT NULL,
        descreption TEXT NOT NULL,
        prix DECIMAL(10,2) NOT NULL CHECK(prix > 0),
        quantite INT NOT NULL CHECK(quantite > 0),
        create_at DATE NOT NULL,
        categorie_id INT NOT NULL,
        FOREIGN KEY (categorie_id) REFERENCES categories(id)
     );
-- Insérer au minimum 5 catégories
INSERT INTO categories(nom, descreption) VALUES
('Accessoires','Accessoires pour ordinateurs et smartphones'),
('Informatique','Ordinateurs et composants informatiques'),
('Telephonie','Smartphones et telephones mobiles'), 
('Audio','Casques, ecouteurs et haut-parleurs'),
('Gaming','Materiel et accessoires pour jeux video');

 SELECT * FROM categories;
-- insertion 20 articles
INSERT INTO articl (ref, nom, descreption, prix, quantite, create_at, categorie_id) VALUES
(1001, 'Laptop HP', 'Ordinateur portable HP Core i5', 6500.00, 10, '2026-12-01', 1),
(1002, 'Laptop Dell', 'Ordinateur portable Dell Core i7', 8500.00, 5, '2026-12-02', 1),
(1003, 'Clavier mecanique', 'Clavier mecanique USB', 450.00, 15, '2026-12-03', 1),
(1004, 'Souris Logitech', 'Souris optique sans fil', 180.00, 0, '2026-12-04', 1),
-- Accessoires (categorie_id = 2)
(1005, 'Support PC', 'Support ergonomique pour laptop', 250.00, 20, '2026-12-01', 2),
(1006, 'Hub USB', 'Hub USB avec 4 ports', 120.00, 8, '2026-12-02', 2),
(1007, 'Webcam HD', 'Webcam Full HD 1080p', 350.00, 0, '2026-12-03', 2),
(1008, 'Tapis souris', 'Tapis souris ergonomique', 75.00, 30, '2026-12-04', 2),
-- Telephonie (categorie_id = 3)
(1009, 'Samsung Galaxy A55', 'Smartphone Samsung 128GB', 4200.00, 7, '2026-12-01', 3),
(1010, 'iPhone 15', 'Smartphone Apple 128GB', 9500.00, 3, '2026-12-02', 3),
(1011, 'Redmi Note 13', 'Smartphone Xiaomi 256GB', 2200.00, 12, '2026-12-03', 3),
(1012, 'Chargeur USB-C', 'Chargeur rapide 25W', 150.00, 0, '2026-12-04', 3),
-- Audio (categorie_id = 4)
(1013, 'Casque JBL', 'Casque audio Bluetooth', 650.00, 9, '2026-12-01', 4),
(1014, 'AirPods', 'Ecouteurs sans fil Apple', 1800.00, 4, '2026-12-02', 4),
(1015, 'Microphone USB', 'Microphone pour streaming', 550.00, 6, '2026-12-03', 4),
(1016, 'Enceinte Bluetooth', 'Haut-parleur portable', 400.00, 0, '2026-12-04', 4),
-- Gaming (categorie_id = 5)
(1017, 'Manette PS5', 'Manette sans fil DualSense', 750.00, 11, '2026-12-01', 5),
(1018, 'Clavier Gaming', 'Clavier RGB mecanique', 600.00, 5, '2026-12-02', 5),
(1019, 'Souris Gaming', 'Souris gaming RGB', 300.00, 14, '2026-12-03', 5),
(1020, 'Casque Gaming', 'Casque gaming avec microphone', 850.00, 0, '2026-12-04', 5);

-- Gestion des catégories (CRUD):
-- Ajouter une nouvelle catégorie.
 INSERT INTO categories (nom, descreption) VALUES ("Bureautique","Fournitures de bureau");
-- Consulter les informations d'une catégorie par son identifiant.
 SELECT * FROM categories WHERE id=4;
-- Modifier le nom et la description d'une catégorie.
 UPDATE categories SET nom="Imprementes", descreption="Imprimantes, scanners et consommables" WHERE id=4;

 SELECT * FROM categories WHERE id=4;
-- Supprimer une catégorie ne contenant aucun article.
        --Consulter les categorie qui ne contenant aucun article;  
SELECT * FROM categories AS c WHERE NOT EXISTS(
    SELECT * FROM articl AS a 
    WHERE a.categorie_id=c.id
)
        -- Deleted the categorie with the id;
 DELETE FROM categories WHERE id=6;
        -- la suppression fait avec successe:
 SELECT * FROM categories;
-- Ajouter un nouvel article en l'associant à une catégorie existante.
 INSERT INTO articl(ref, nom, descreption, prix, quantite, create_at, categorie_id) VALUES (1021, 'Disque SSD', 'Disque SSD 512GB', 650.00, 10, '2026-12-15', 1);

-- Consulter les informations d'un article par son identifiant.
 SELECT * FROM articl WHERE id=23;
-- Modifier les informations, le prix, la quantité ou la catégorie d'un article.
 UPDATE articl SET prix=399, quantite=13 WHERE id=23;

 SELECT * FROM articl WHERE id=23;
-- Supprimer un article à partir de son identifiant.
 DELETE FROM articl WHERE id=23;

--================================================ Requêtes de consultation des données=============================================================
-- 1/ Afficher tous les articles avec le nom de leur catégorie.
 SELECT a.nom,a.descreption, a.prix, a.quantite , c.nom as categorie_name FROM articl AS a INNER JOIN categories AS c ON a.categorie_id =c.id;

-- Afficher les articles appartenant à une catégorie donnée, par exemple Gaming:

 SELECT a.nom , a.descreption, a.prix, a.quantite , c.nom AS categorie_name FROM articl AS a INNER JOIN categories AS c ON a.categorie_id=c.id WHERE c.nom LIKE "Gaming";
-- Afficher les articles dont le prix est compris entre 100 et 500 DH. 
 SELECT * FROM articl WHERE prix BETWEEN 100 AND 500;
-- Afficher les articles en rupture de stock.

 SELECT nom,descreption, prix FROM articl WHERE quantite=0;

-- Afficher les articles dont le nom contient un mot-clé donné.

 SELECT nom ,descreption ,prix,quantite FROM articl WHERE nom LIKE "%Gaming%";
-- Afficher les 5 articles les plus chers par ordre décroissant.
 SELECT nom, descreption, prix, quantite FROM articl ORDER BY prix DESC LIMIT 5;
--  Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.
SELECT a.nom, a.descreption ,a.prix, c.nom, COUNT(a.nom) FROM articl AS a RIGHT JOIN categories AS c ON  a.categorie_id =c.id GROUP BY(c.nom) ;
-- Afficher le prix moyen des articles pour chaque catégorie. 
SELECT  AVG(a.prix) AS prix_moyen_categorie, c.nom FROM articl AS a INNER JOIN categories AS c ON a.categorie_id=c.id GROUP BY c.nom;
-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
SELECT SUM(a.prix * a.quantite) AS prix_total, c.nom FROM articl AS a JOIN categories AS c ON a.categorie_id=c.id GROUP BY c.nom;
-- Afficher les catégories contenant plus de 3 articles.

SELECT c.nom AS categorie, COUNT(a.nom) AS nbr_articl FROM categories AS c INNER JOIN articl AS a ON c.id=a.categorie_id  GROUP BY (c.nom) HAVING nbr_articl >3  ;