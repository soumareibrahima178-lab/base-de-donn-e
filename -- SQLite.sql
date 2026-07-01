-- SQLite
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title VARCHAR(50),
    slug VARCHAR(150),
    content TEXT,
    duration SMALLINT,
    online BOOLEAN,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE comments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(50),
    email VARCHAR(150),
    comment TEXT,
    post_id INTEGER,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES users(id)
);

CREATE TABLE vendeurs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(150),
    age SMALLINT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

insert into users (
    title,
    slug,
    content,
    duration,
    online
) values (
    'Pasta Dibi',
    'pasta-dibi',
    'This is a delicious pasta recipe.',
    30,
    true
);
SELECT *
FROM users;
