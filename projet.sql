-- Création de la table candidat

CREATE TABLE candidat (
    id_candidat INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telephone VARCHAR(15),
    date_naissance DATE,
    ville VARCHAR(50)
);

-- creation de la table entreprise 
CREATE table entreprise(
    id_entreprise INTEGER PRIMARY key autoincrement,
    nom varchar(50) NOT NULL,
    secteur varchar(50) NOT NULL,
    ville varchar(50),
    email varchar(50) NOT NULL
);

-- creation de la table offre  
CREATE TABLE offre (
    id_offre INTEGER PRIMARY KEY AUTOINCREMENT,
    titre VARCHAR(150) NOT NULL,
    description TEXT,
    type_contrat VARCHAR(50),
    salaire numeric (10,2),
    date_publication DATE DEFAULT CURRENT_DATE,
    date_expiration DATE,
    entreprise_id INTEGER,
    FOREIGN KEY (entreprise_id) REFERENCES entreprise(id)
);

-- creation de la table candidature
CREATE TABLE candidature (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    candidat_id INTEGER NOT NULL,
    offre_id INTEGER NOT NULL,
    date_candidature DATETIME DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(50) DEFAULT 'En attente',
    FOREIGN KEY (candidat_id) REFERENCES candidat(id_candidat),
    FOREIGN KEY (offre_id) REFERENCES offre(id)
);
-- creation de la table competence 
CREATE table competence(
    id_competence INTEGER PRIMARY KEY AUTOINCREMENT,
    nom varchar(50)
);

-- creation de la table candidat_competence
CREATE TABLE candidat_competence (
    candidat_id INTEGER,
    competence_id INTEGER,
    niveau VARCHAR(50),
    PRIMARY KEY (candidat_id, competence_id),
    FOREIGN KEY (candidat_id) REFERENCES candidat(id),
    FOREIGN KEY (competence_id) REFERENCES competence(id)
);

-- creation de la table formation 
CREATE table formation (
    id  INTEGER PRIMARY KEY AUTOINCREMENT,
    nom varchar(50),
    ecole varchar(50),
    niveau VARCHAR(50),
    annee INTEGER
);
-- creation de la table entretien 
    CREATE TABLE entretien (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    candidature_id INTEGER NOT NULL,
    date_entretien DATETIME,
    type_entretien VARCHAR(50),
    resultat VARCHAR(50),
    FOREIGN KEY (candidature_id) REFERENCES candidature(id)
);

INSERT INTO candidat
(nom, prenom, email, telephone, date_naissance, ville)
VALUES
('Diallo', 'Amadou', 'amadou.diallo@gmail.com', '0600000001', '2004-03-12', 'Paris'),
('Sow', 'Mariam', 'mariam.sow@gmail.com', '0600000002', '2003-07-25', 'Montgeron'),
('Traore', 'Ibrahim', 'ibrahim.traore@gmail.com', '0600000003', '2002-11-08', 'Créteil'),
('Camara', 'Fatoumata', 'fatoumata.camara@gmail.com', '0600000004', '2001-05-17', 'Évry'),
('Keita', 'Moussa', 'moussa.keita@gmail.com', '0600000005', '2001-09-21', 'Paris'),
('Bah', 'Aissatou', 'aissatou.bah@gmail.com', '0600000006', '2003-01-14', 'Melun'),
('Sylla', 'Ousmane', 'ousmane.sylla@gmail.com', '0600000007', '2000-06-30', 'Massy'),
('Kone', 'Abdoulaye', 'abdoulaye.kone@gmail.com', '0600000008', '2002-02-19', 'Viry-Châtillon'),
('Barry', 'Aminata', 'aminata.barry@gmail.com', '0600000009', '2004-10-05', 'Paris'),
('Toure', 'Sekou', 'sekou.toure@gmail.com', '0600000010', '1999-12-11', 'Versailles');

SELECT * FROM candidat;


INSERT INTO entreprise
(nom, secteur, ville, email)
VALUES
('Orange', 'Télécommunications', 'Paris', 'contact@orange.fr'),
('Sopra Steria', 'Informatique', 'Paris', 'contact@soprasteria.com'),
('Capgemini', 'Informatique', 'Paris', 'contact@capgemini.com'),
('BNP Paribas', 'Banque', 'Paris', 'contact@bnpparibas.com'),
('Thales', 'Technologie', 'Paris', 'contact@thalesgroup.com');

SELECT * FROM entreprise;


INSERT INTO offre
(titre, description, type_contrat, salaire, date_publication, date_expiration, entreprise_id)
VALUES
('Développeur Web Junior', 'Développement de sites web', 'CDI', 32000.00, '2026-08-01', '2026-10-31', 1),

('Administrateur Réseaux', 'Gestion et maintenance des réseaux', 'CDI', 35000.00, '2026-08-02', '2026-11-30', 1),

('Technicien Réseaux', 'Installation et maintenance des équipements réseaux', 'Alternance', 18000.00, '2026-08-03', '2026-12-31', 1),

('Développeur Python', 'Développement d applications Python', 'CDI', 38000.00, '2026-08-04', '2026-11-30', 2),

('Ingénieur Cybersécurité', 'Sécurisation des systèmes informatiques', 'CDI', 42000.00, '2026-08-05', '2026-12-15', 2),

('Développeur Java', 'Développement d applications Java', 'Alternance', 20000.00, '2026-08-06', '2026-12-31', 3),

('Data Analyst Junior', 'Analyse et traitement des données', 'CDI', 36000.00, '2026-08-07', '2026-11-30', 3),

('Analyste Crédit', 'Analyse des dossiers de financement', 'CDI', 40000.00, '2026-08-08', '2026-10-31', 4),

('Développeur Full Stack', 'Développement frontend et backend', 'Alternance', 21000.00, '2026-08-09', '2026-12-31', 4),

('Ingénieur Sécurité des Systèmes', 'Protection des systèmes et des réseaux', 'CDI', 45000.00, '2026-08-10', '2026-12-31', 5);

SELECT * FROM offre;


INSERT INTO candidature (candidat_id, offre_id, statut)
VALUES
(1, 1, 'En attente'),
(2, 2, 'Acceptée'),
(3, 3, 'En attente'),
(4, 4, 'Refusée'),
(5, 5, 'En attente'),
(6, 6, 'Acceptée'),
(7, 7, 'En attente'),
(8, 8, 'Refusée'),
(9, 9, 'En attente'),
(10, 10, 'Acceptée'),
(11, 1, 'En attente'),
(12, 2, 'Refusée'),
(13, 3, 'En attente'),
(14, 4, 'Acceptée'),
(15, 5, 'En attente'),
(16, 6, 'Refusée'),
(17, 7, 'En attente'),
(18, 8, 'Acceptée'),
(19, 9, 'En attente'),
(20, 10, 'Refusée');

SELECT * FROM candidature;


INSERT INTO competence (nom)
VALUES
('Python'),
('Java'),
('JavaScript'),
('PHP'),
('SQL'),
('HTML/CSS'),
('Linux'),
('Réseaux'),
('Cybersécurité'),
('Docker');

SELECT * FROM competence;

INSERT INTO formation (nom, ecole, niveau, annee)
VALUES
('Informatique', 'IPSSI', 'Bachelor 1', 2026),
('Développement Web', 'ESGI', 'Bachelor 2', 2026),
('Cybersécurité', 'EFREI', 'Bachelor 2', 2026),
('Réseaux et Télécommunications', 'IUT de Paris', 'BUT 2', 2026),
('Data Science', 'Université Paris Cité', 'Licence 3', 2026);

SELECT * FROM formation;


INSERT INTO entretien
(candidature_id, date_entretien, type_entretien, resultat)
VALUES
(1, '2026-08-20 09:00:00', 'Téléphonique', 'Validé'),

(2, '2026-08-20 10:00:00', 'Visio', 'Validé'),

(3, '2026-08-21 09:30:00', 'Présentiel', 'En attente'),

(4, '2026-08-21 11:00:00', 'Visio', 'Refusé'),

(5, '2026-08-22 14:00:00', 'Téléphonique', 'Validé'),

(6, '2026-08-22 15:30:00', 'Présentiel', 'En attente'),

(7, '2026-08-25 09:00:00', 'Visio', 'Validé'),

(8, '2026-08-25 11:00:00', 'Présentiel', 'Refusé'),

(9, '2026-08-26 10:00:00', 'Téléphonique', 'En attente'),

(10, '2026-08-27 14:00:00', 'Visio', 'Validé');

SELECT * FROM entretien;







-- 03_requetes_20_exercices_sqlite.sql

-- 1
SELECT * FROM candidat;

-- 2
SELECT * FROM candidat
WHERE ville = 'Paris';

-- 3
SELECT * FROM offre
WHERE type_contrat = 'CDI';

-- 4
SELECT * FROM offre
WHERE salaire > 35000
ORDER BY salaire DESC;

-- 5
SELECT * FROM entreprise
ORDER BY nom ASC;

-- 6
SELECT c.id, c.date_candidature, c.statut, o.titre
FROM candidature c
JOIN offre o ON o.id = c.offre_id
WHERE c.candidat_id = 1
ORDER BY c.date_candidature;

-- 7
/*
SELECT o.id, o.titre, o.type_contrat, o.salaire,
        e.nom AS entreprise
FROM offre o
JOIN entreprise e ON e.id = o.entreprise_id
ORDER BY o.id;

-- 8
SELECT ca.id, c.nom, c.prenom, o.titre,
        ca.date_candidature, ca.statut
FROM candidature ca
JOIN candidat c ON c.id = ca.candidat_id
JOIN offre o ON o.id = ca.offre_id
ORDER BY ca.id;
*/
-- 9
SELECT o.id, o.titre,
        COUNT(ca.id) AS nombre_candidatures
FROM offre o
LEFT JOIN candidature ca ON ca.offre_id = o.id
GROUP BY o.id, o.titre
ORDER BY nombre_candidatures DESC;

-- 10
SELECT ville, COUNT(*) AS nombre_candidats
FROM candidat
GROUP BY ville
ORDER BY nombre_candidats DESC;

-- 11
/*
SELECT co.id, co.nom,
        COUNT(cc.candidat_id) AS nombre_candidats
FROM competence co
JOIN candidat_competence cc
    ON cc.competence_id = co.id
GROUP BY co.id, co.nom
ORDER BY nombre_candidats DESC;
*/
-- 12
SELECT o.id, o.titre,
    COUNT(ca.id) AS nombre_candidatures
FROM offre o
LEFT JOIN candidature ca ON ca.offre_id = o.id
GROUP BY o.id, o.titre
ORDER BY nombre_candidatures DESC
LIMIT 1;

-- 13
/*
SELECT e.id, e.nom
FROM entreprise e
LEFT JOIN offre o ON o.entreprise_id = e.id
LEFT JOIN candidature ca ON ca.offre_id = o.id
GROUP BY e.id, e.nom
HAVING COUNT(ca.id) = 0;
*/

-- 14
/*
SELECT ROUND(AVG(salaire), 2) AS salaire_moyen
FROM offre;
*/

-- 15
/*
SELECT c.id, c.nom, c.prenom,
    COUNT(cc.competence_id) AS nombre_competences
FROM candidat c
JOIN candidat_competence cc
    ON cc.candidat_id = c.id
GROUP BY c.id, c.nom, c.prenom
HAVING COUNT(cc.competence_id) > 3;

-- 16
SELECT c.id, c.nom, c.prenom,
    COUNT(ca.offre_id) AS nombre_offres
FROM candidat c
JOIN candidature ca ON ca.candidat_id = c.id
GROUP BY c.id, c.nom, c.prenom
HAVING COUNT(ca.offre_id) > 2;

-- 17
SELECT ca.id, c.nom, c.prenom,
    o.titre, ca.date_candidature
FROM candidature ca
JOIN candidat c ON c.id = ca.candidat_id
JOIN offre o ON o.id = ca.offre_id
WHERE ca.statut = 'accepté';

-- 18
SELECT e.id, e.date_entretien, e.type_entretien,
    e.resultat, c.nom, c.prenom, o.titre
FROM entretien e
JOIN candidature ca ON ca.id = e.candidature_id
JOIN candidat c ON c.id = ca.candidat_id
JOIN offre o ON o.id = ca.offre_id
WHERE datetime(e.date_entretien) > datetime('now')
ORDER BY e.date_entretien;
*/
-- 19
SELECT *
FROM offre
WHERE date_expiration < date('now')
ORDER BY date_expiration;

-- 20
DROP VIEW IF EXISTS vue_offres_candidatures;

CREATE VIEW vue_offres_candidatures AS
SELECT o.id, o.titre, e.nom AS entreprise,
        o.type_contrat, o.salaire,
        COUNT(ca.id) AS nombre_candidatures
FROM offre o
JOIN entreprise e ON e.id = o.entreprise_id
LEFT JOIN candidature ca ON ca.offre_id = o.id
GROUP BY o.id, o.titre, e.nom, o.type_contrat, o.salaire;

SELECT * FROM vue_offres_candidatures
ORDER BY nombre_candidatures DESC;

-- SOUS-REQUETE 1
SELECT c.id, c.nom, c.prenom
FROM candidat c
WHERE (
    SELECT COUNT(*)
    FROM candidat_competence cc
    WHERE cc.candidat_id = c.id
) >= (
    SELECT AVG(nb)
    FROM (
        SELECT candidat_id, COUNT(*) AS nb
        FROM candidat_competence
        GROUP BY candidat_id
    ) x
);

-- SOUS-REQUETE 2
SELECT id, titre, salaire
FROM offre
WHERE salaire > (SELECT AVG(salaire) FROM offre)
ORDER BY salaire DESC;

-- INDEX
CREATE INDEX IF NOT EXISTS idx_candidature_offre_id
ON candidature(offre_id);

CREATE INDEX IF NOT EXISTS idx_candidature_candidat_id
ON candidature(candidat_id);


-- ==============================
-- DONNEES DES PERMISSIONS
-- ==============================

CREATE TABLE IF NOT EXISTS utilisateur (
    id_utilisateur INTEGER PRIMARY KEY AUTOINCREMENT,
    nom_utilisateur TEXT NOT NULL UNIQUE,
    mot_de_passe TEXT NOT NULL,
    role TEXT NOT NULL
);

-- Création des utilisateurs
INSERT INTO utilisateur (nom_utilisateur, mot_de_passe, role)
VALUES
('admin', 'admin123', 'ADMIN'),
('recruteur', 'recruteur123', 'RECRUTEUR'),
('readonly', '0000', 'LECTURE');

SELECT * FROM utilisateur;

CREATE TABLE IF NOT EXISTS permission (
    id_permission INTEGER PRIMARY KEY AUTOINCREMENT,
    role TEXT NOT NULL,
    table_cible TEXT NOT NULL,
    peut_lire INTEGER DEFAULT 0,
    peut_ajouter INTEGER DEFAULT 0,
    peut_modifier INTEGER DEFAULT 0,
    peut_supprimer INTEGER DEFAULT 0
);

INSERT INTO permission
(role, table_cible, peut_lire, peut_ajouter, peut_modifier, peut_supprimer)
VALUES
('ADMIN', 'candidat', 1, 1, 1, 1),
('ADMIN', 'entreprise', 1, 1, 1, 1),
('ADMIN', 'offre', 1, 1, 1, 1),
('ADMIN', 'candidature', 1, 1, 1, 1),

('RECRUTEUR', 'candidat', 1, 1, 1, 0),
('RECRUTEUR', 'entreprise', 1, 0, 0, 0),
('RECRUTEUR', 'offre', 1, 1, 1, 0),
('RECRUTEUR', 'candidature', 1, 1, 1, 0),

('LECTURE', 'candidat', 1, 0, 0, 0),
('LECTURE', 'entreprise', 1, 0, 0, 0),
('LECTURE', 'offre', 1, 0, 0, 0),
('LECTURE', 'candidature', 1, 0, 0, 0);

SELECT *
FROM permission
ORDER BY role, table_cible;


SELECT *
FROM permission
WHERE role = 'LECTURE';