

CREATE TABLE formation (
    id_formation INT PRIMARY KEY,
    nom_formation VARCHAR(100),
    duree INT,
    prix DECIMAL(8,2)
);
CREATE TABLE Etudiant (
    id_etudiant INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    age INT,
    email VARCHAR(100),
    id_formation INT,
    FOREIGN KEY (id_formation) REFERENCES Formation(id_formation)
);
INSERT INTO formation VALUES
(1, 'Développement Web', 6, 5000),
(2, 'Développement Mobile', 8, 6500),
(3, 'Réseaux Informatiques', 5, 4000),
(4, 'Base de données', 3, 2500);

INSERT INTO Etudiant VALUES
(1, 'Amrani', 'Yassine', 22, 'yassine@gmail.com', 1),
(2, 'Benali', 'Sara', 20, 'sara@gmail.com', 2),
(3, 'Fassi', 'Omar', 24, 'omar@gmail.com', 1),
(4, 'Idrissi', 'Salma', 21, 'salma@gmail.com', 3),
(5, 'Karim', 'Adam', 19, 'adam@gmail.com', 4),
(6, 'Naji', 'Hamza', 23, 'hamza@gmail.com', 2),
(7, 'Rami', 'Lina', 25, 'lina@gmail.com', 1);

INSERT INTO formation VALUES
(5, 'Cybersécurité', 10, 7000);

INSERT INTO Etudiant VALUES
(8, 'Alaoui', 'Mehdi', 22, 'mehdi@gmail.com', 5),
(9, 'Mansouri', 'Imane', 21, 'imane@gmail.com', 1);

UPDATE Etudiant
SET email = 'omar.fassi@gmail.com'
WHERE id_etudiant = 3;

SELECT * FROM Etudiant;

SELECT nom, prenom, age
FROM Etudiant
WHERE age > 21;

SELECT *
FROM formation
WHERE prix > 4000
ORDER BY prix DESC;

SELECT COUNT(*) AS nombre_total_etudiants
FROM Etudiant;

SELECT Etudiant.nom, Etudiant.prenom, formation.nom_formation
FROM Etudiant
INNER JOIN Formation
ON Etudiant.id_formation = formation.id_formation;

SELECT Etudiant.*
FROM Etudiant
INNER JOIN formation
ON Etudiant.id_formation = formation.id_formation
WHERE formation.nom_formation = 'Développement Web';