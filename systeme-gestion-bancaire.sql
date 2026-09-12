-- creation de la table client
CREATE TABLE IF NOT EXISTS client (
    id_client INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    telephone VARCHAR(15),
    adresse VARCHAR(50) NOT NULL,
    date_naissance DATE,
    date_creation DATE
);

-- creation de la table agence
create table agence(
    id_agence INTEGER PRIMARY KEY AUTOINCREMENT,
    nom varchar(50) NOT NULL,
    adresse varchar(50) NOT NULL,
    ville varchar(50),
    telephone VARCHAR(15)
);

-- creation de la table compte 
CREATE TABLE compte (
    id_compte INTEGER PRIMARY KEY AUTOINCREMENT,
    numero_compte VARCHAR(20) UNIQUE NOT NULL,
    type_compte VARCHAR(30) NOT NULL,
    solde DECIMAL(15,2) DEFAULT 0.00,
    date_creation DATE DEFAULT CURRENT_DATE,
    statut VARCHAR(20) DEFAULT 'Actif',
    id_client INTEGER NOT NULL,
    id_agence INTEGER NOT NULL,

    FOREIGN KEY (id_client) REFERENCES client(id_client),
    FOREIGN KEY (id_agence) REFERENCES agence(id_agence)
);

-- creation de la table operation 
CREATE table operation(
    id_operation INTEGER PRIMARY KEY AUTOINCREMENT,
    id_compte INTEGER NOT NULL,
    type_operation varchar(30) NOT NULL,
    montant DECIMAL (15,7) NOT NULL,
    date_operation DATETIME DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),

    FOREIGN KEY (id_compte) REFERENCES compte(id_compte)
);

-- creation de la table virement
CREATE TABLE virement (
    id_virement INTEGER PRIMARY KEY AUTOINCREMENT,
    compte_source INTEGER NOT NULL,
    compte_destination INTEGER NOT NULL,
    montant REAL NOT NULL,
    date_virement DATETIME DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(20) DEFAULT 'EN_ATTENTE',

    FOREIGN KEY (compte_source) REFERENCES compte(id_compte),
    FOREIGN KEY (compte_destination) REFERENCES compte(id_compte),

    CHECK (montant > 0),
    CHECK (compte_source <> compte_destination)
);
-- creation de la table carte
CREATE TABLE carte (
    id_carte INTEGER PRIMARY KEY AUTOINCREMENT,
    id_client INTEGER NOT NULL,
    type_carte varchar(30) NOT NULL,
    date_creation DATE,
    date_expiration DATETIME DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(20) DEFAULT 'EN_ATTENTE'
);

-- creation de la table emprunt 
CREATE TABLE emprunt (
    id_emprunt INTEGER PRIMARY KEY AUTOINCREMENT,
    id_client INTEGER NOT NULL,
    montant REAL NOT NULL CHECK (montant > 0),
    taux REAL NOT NULL CHECK (taux >= 0),
    duree INTEGER NOT NULL CHECK (duree > 0),
    date_debut DATE NOT NULL,
    statut TEXT NOT NULL DEFAULT 'En cours'
        CHECK (statut IN ('En cours', 'Rembourse', 'Refusé', 'En attente')),

    FOREIGN KEY (id_client) REFERENCES client(id_client)
);

-- creation de la table  agence
CREATE TABLE agence (
    id_agence INTEGER PRIMARY KEY AUTOINCREMENT,
    nom_agence VARCHAR(100) NOT NULL,
    adresse VARCHAR(150) NOT NULL,
    ville VARCHAR(50) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(100) UNIQUE
);

-- creation de la table utilisateur
CREATE TABLE utilisateur (
    id_utilisateur INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(30) NOT NULL DEFAULT 'employe',
    id_agence INTEGER,
    statut VARCHAR(20) NOT NULL DEFAULT 'actif',
    date_creation DATE DEFAULT CURRENT_DATE,

    FOREIGN KEY (id_agence) REFERENCES agence(id_agence)
);





