CREATE TABLE client (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(150),
    email VARCHAR(150),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    moyenne FLOAT,
    ville VARCHAR(100),
    pays VARCHAR(100)
);
insert into client (
    nom,
    prenom,
    email,
    moyenne,
    ville,
    pays
) values (
    'Doe',
    'John',
    'john.doe@example.com',
    85.5,
    'Paris',
    'France'
);
SELECT * FROM client;

