
/*----------------CREATION--------------------**/




DROP TABLE IF EXISTS P17_Score_MatchSimple;
DROP TABLE IF EXISTS P17_Score_MatchDouble;

# Suppression des tables de matchs
DROP TABLE IF EXISTS P17_MatchSimple;
DROP TABLE IF EXISTS P17_MatchDouble;

# Suppression des tables principales
DROP TABLE IF EXISTS P17_Tournoi;
DROP TABLE IF EXISTS P17_Joueur;

# --------------------- TABLE JOUEUR ---------------------
CREATE TABLE P17_Joueur(
    IdJoueur INT AUTO_INCREMENT PRIMARY KEY,
    Jnom VARCHAR(50) NOT NULL,
    Jprenom VARCHAR(50) NOT NULL,
    Jpays VARCHAR(50) NOT NULL,
    Jsexe ENUM('F','H') NOT NULL
);

# --------------------- TABLE TOURNOI ---------------------
CREATE TABLE P17_Tournoi(
    IdTournoi INT AUTO_INCREMENT PRIMARY KEY,
    Tnom VARCHAR(50) NOT NULL,
    Tville VARCHAR(50) NOT NULL,
    Tpays VARCHAR(50) NOT NULL,
    DateDebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

# --------------------- TABLE MATCH SIMPLE ---------------------
CREATE TABLE P17_MatchSimple(
    IdMatch INT AUTO_INCREMENT PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJ1 INT NOT NULL,
    IdJ2 INT NOT NULL,
    ScoreJ1 INT NOT NULL,
    ScoreJ2 INT NOT NULL,
    MatchCategorie VARCHAR(10) NOT NULL,

    FOREIGN KEY (IdTournoi) REFERENCES P17_Tournoi(IdTournoi) ON DELETE CASCADE,
    FOREIGN KEY (IdJ1) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE,
    FOREIGN KEY (IdJ2) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE
);

# --------------------- TABLE MATCH DOUBLE ---------------------
CREATE TABLE P17_MatchDouble(
    IdMatch INT AUTO_INCREMENT PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJoueurA1 INT NOT NULL,
    IdJoueurA2 INT NOT NULL,
    IdJoueurB1 INT NOT NULL,
    IdJoueurB2 INT NOT NULL,
    ScoreEquipeA INT NOT NULL,
    ScoreEquipeB INT NOT NULL,
    MatchCategorie VARCHAR(10) NOT NULL,

    FOREIGN KEY (IdTournoi) REFERENCES P17_Tournoi(IdTournoi) ON DELETE CASCADE,
    FOREIGN KEY (IdJoueurA1) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE,
    FOREIGN KEY (IdJoueurA2) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE,
    FOREIGN KEY (IdJoueurB1) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE,
    FOREIGN KEY (IdJoueurB2) REFERENCES P17_Joueur(IdJoueur) ON DELETE CASCADE
);

# --------------------- TABLE SCORE MATCH SIMPLE ---------------------
CREATE TABLE P17_Score_MatchSimple(
    IdMatch INT PRIMARY KEY,

    ScoreJ1Set1 INT NOT NULL,
    ScoreJ2Set1 INT NOT NULL,

    ScoreJ1Set2 INT NOT NULL,
    ScoreJ2Set2 INT NOT NULL,

    ScoreJ1Set3 INT NOT NULL,
    ScoreJ2Set3 INT NOT NULL,

    ScoreJ1Set4 INT,
    ScoreJ2Set4 INT,

    ScoreJ1Set5 INT,
    ScoreJ2Set5 INT,

    ScoreJ1Set6 INT,
    ScoreJ2Set6 INT,

    ScoreJ1Set7 INT,
    ScoreJ2Set7 INT,

    ScoreFinalJ1 INT NOT NULL,
    ScoreFinalJ2 INT NOT NULL,

    FOREIGN KEY (IdMatch) REFERENCES P17_MatchSimple(IdMatch) ON DELETE CASCADE
);

# --------------------- TABLE SCORE MATCH DOUBLE (SANS CHECK) ---------------------
CREATE TABLE P17_Score_MatchDouble(
    IdMatch INT PRIMARY KEY,

    ScoreEquipeASet1 INT NOT NULL,
    ScoreEquipeBSet1 INT NOT NULL,

    ScoreEquipeASet2 INT NOT NULL,
    ScoreEquipeBSet2 INT NOT NULL,

    ScoreEquipeASet3 INT NOT NULL,
    ScoreEquipeBSet3 INT NOT NULL,

    ScoreEquipeASet4 INT,
    ScoreEquipeBSet4 INT,

    ScoreEquipeASet5 INT,
    ScoreEquipeBSet5 INT,

    ScoreEquipeASet6 INT,
    ScoreEquipeBSet6 INT,

    ScoreEquipeASet7 INT,
    ScoreEquipeBSet7 INT,

    ScoreFinalEquipeA INT NOT NULL,
    ScoreFinalEquipeB INT NOT NULL,

    FOREIGN KEY (IdMatch) REFERENCES P17_MatchDouble(IdMatch) ON DELETE CASCADE
);



/**--------------------ALIMENTATION-------------------------**/




INSERT INTO P17_Joueur (Jprenom, Jnom, Jpays, Jsexe) VALUES 
('Andre', 'Bertelsmeier', 'Allemagne', 'H'),
('Jae-hyun', 'An', 'Corée du Sud', 'H'),
('Benedikt', 'Duda', 'Allemagne', 'H'),
('Chan', 'Baldwin', 'États-Unis', 'H'),
('Yi', 'Chen', 'Chine', 'H'),
('Christina', 'Kallberg', 'Suède', 'F'),
('Qiu', 'Dang', 'Allemagne', 'H'),
('Diya', 'Chitale', 'Inde', 'F'),
('Felix', 'Lebrun', 'France', 'H'),
('Yi-Hsin', 'Feng', 'Chine', 'H'),
('Tomokazu', 'Harimoto', 'Japon', 'H'),
('Hina', 'Hayata', 'Japon', 'F'),
('Youzheng', 'HUANG', 'Chine', 'H'),
('Hiroto', 'SHINOZUKA', 'Japon', 'H'),
('Hitomi', 'Satō', 'Japon', 'F'),
('Honoka', 'Hashimoto', 'Japon', 'F'),
('Hugo', 'Calderano', 'Brésil', 'H'),
('Kristian', 'Karlsson', 'Suède', 'H'),
('Man', 'Kuai', 'Chine', 'F'),
('Guan-Hong', 'Kuo', 'Chine', 'H'),
('Jong-hoon', 'Lim', 'Corée du Sud', 'H'),
('Shidong', 'Lin', 'Chine', 'H'),
('Manush', 'Shah', 'Inde', 'H'),
('Miwa', 'Harimoto', 'Japon', 'F'),
('Miyuu', 'Kihara', 'Japon', 'F'),
('Jun-sung', 'Oh', 'Corée du Sud', 'H'),
('Satoshi', 'Aida', 'Japon', 'H'),
('Xunyao', 'Shi', 'Chine', 'F'),
('Sora', 'Matsushima', 'Japon', 'H'),
('Yingsha', 'Sun', 'Chine', 'F'),
('Truls', 'Moregard', 'Suède', 'H'),
('Chuqin', 'Wang', 'Chine', 'H'),
('Manyu', 'Wang', 'Chine', 'F'),
('Yidi', 'Wang', 'Chine', 'F'),
('Chun Ting', 'Wong', 'Hong Kong', 'H'),
('Peng', 'Xiang', 'Chine', 'H'),
('Yingbin', 'Xu', 'Chine', 'H'),
('Yuling', 'Zhu', 'Chine', 'F'),
('Zhendong', 'Fan', 'Chine', 'H'),
('Jingkun', 'Liang', 'Chine', 'H'),
('Alexis', 'Lebrun', 'France', 'H'),
('Simon', 'Gauzy', 'France', 'H'),
('Yun-Ju', 'Lin', 'Taipei Chinois', 'H'),
('Darko', 'Jorgic', 'Slovénie', 'H'),
('Patrick', 'Franziska', 'Allemagne', 'H'),
('Anders', 'Lind', 'Danemark', 'H'),
('Shunsuke', 'Togami', 'Japon', 'H'),
('Meng', 'Chen', 'Chine', 'F'),
('Xingtong', 'Chen', 'Chine', 'F'),
('Yubin', 'Shin', 'Corée du Sud', 'F'),
('Mima', 'Ito', 'Japon', 'F'),
('Prithika', 'Pavade', 'France', 'F'),
('Jia Nan', 'Yuan', 'France', 'F'),
('Sabine', 'Winter', 'Allemagne', 'F'),
('Bruna', 'Takahashi', 'Brésil', 'F'),
('Adriana', 'Diaz', 'Porto Rico', 'F'),
('Cheonhui', 'Joo', 'Corée du Sud', 'F'),
('Dingshuo', 'Liu', 'Chine', 'H'),
('Tianyi', 'Qian', 'Chine', 'F'),
('Ke', 'Chen', 'Chine', 'F'),
('Daeseong', 'Cho', 'Corée du Sud', 'H'),
('Jihee', 'Jeon', 'Corée du Sud', 'F'),
('Maciej', 'Kubik', 'Pologne', 'H'),
('Abe', 'Wang', 'Japon', 'F');


INSERT INTO P17_Tournoi (TNom, Tville, Tpays, DateDebut, DateFin) VALUES
('WTT Star Contender Doha 2025', 'Doha', 'Qatar', '2025-01-06', '2025-01-11'),
('WTT Contender Muscat 2025', 'Muscat', 'Oman', '2025-01-11', '2025-01-17'),
('WTT Contender San Francisco 2025 – Youth', 'San Francisco', 'USA', '2025-01-02', '2025-01-05'),
('WTT Champions Chongqing 2025', 'Chongqing', 'Chine', '2025-03-11', '2025-03-16'),
('WTT Star Contender Chennai 2025', 'Chennai', 'Inde', '2025-03-25', '2025-03-30'),
('WTT Champions Incheon 2025', 'Incheon', 'Corée du Sud', '2025-04-01', '2025-04-06'),
('WTT Contender Taiyuan 2025', 'Taiyuan', 'Chine', '2025-04-08', '2025-04-13'),
('WTT Contender Tunis 2025', 'Tunis', 'Tunisie', '2025-04-22', '2025-04-27'),
('WTT Contender Zagreb 2025', 'Zagreb', 'Croatie', '2025-06-24', '2025-06-29'),
('WTT Star Contender Ljubljana 2025', 'Ljubljana', 'Slovénie', '2025-06-17', '2025-06-22'),
('WTT Star Contender Foz do Iguaçu 2025', 'Foz do Iguaçu', 'Brésil', '2025-07-29', '2025-08-03'),
('WTT Champions Yokohama 2025', 'Yokohama', 'Japon', '2025-08-07', '2025-08-11'),
('WTT Champions Macao 2025', 'Macao', 'Chine', '2025-09-09', '2025-09-14'),
('WTT Champions Frankfurt 2025', 'Frankfurt', 'Allemagne', '2025-11-04', '2025-11-09'),
('WTT Champions Montpellier 2025', 'Montpellier', 'France', '2025-10-28', '2025-11-02'),
('WTT Star Contender Muscat 2025', 'Muscat', 'Oman', '2025-11-17', '2025-11-22');


INSERT INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES
(1, 43, 17, 4, 3, 'SH'),
(1, 35, 23, 4, 1, 'SF'),
(2, 41, 44, 3, 1, 'SH'),
(2, 19, 49, 3, 2, 'SF'),
(4, 32, 39, 4, 2, 'SH'),
(4, 30, 33, 4, 1, 'SF'),
(5, 40, 22, 4, 1, 'SH'),
(5, 19, 25, 4, 3, 'SF'),
(6, 11, 40, 4, 1, 'SH'),
(6, 33, 48, 4, 3, 'SF'),
(7, 36, 37, 3, 1, 'SH'),
(7, 28, 8, 3, 0, 'SF'),
(8, 9, 42, 3, 1, 'SH'),
(8, 53, 52, 3, 2, 'SF'),
(9, 3, 41, 3, 2, 'SH'),
(9, 19, 12, 3, 1, 'SF'),
(10, 32, 43, 4, 3, 'SH'),
(10, 30, 33, 4, 0, 'SF'),
(11, 17, 31, 4, 2, 'SH'),
(11, 56, 55, 4, 3, 'SF'),
(12, 11, 32, 4, 2, 'SH'),
(12, 49, 30, 4, 2, 'SF'),
(13, 39, 40, 4, 1, 'SH'),
(13, 30, 35, 4, 2, 'SF'),
(14, 29, 7, 4, 3, 'SH'),
(14, 12, 24, 4, 3, 'SF'),
(15, 31, 29, 4, 0, 'SH'),
(15, 35, 54, 4, 3, 'SF');




INSERT INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES
(1, 32, 40, 36, 37, 3, 1, 'DH'),
(1, 33, 48, 35, 58, 3, 2, 'DF'),
(1, 32, 30, 43, 50, 3, 0, 'DM'),
(2, 45, 7, 3, 46, 3, 0, 'DH'),
(2, 51, 24, 12, 25, 3, 1, 'DF'),
(2, 11, 60, 59, 50, 3, 2, 'DM'),
(5, 36, 37, 47, 57, 3, 2, 'DH'),
(5, 49, 61, 19, 28, 3, 1, 'DF'),
(5, 40, 25, 37, 38, 3, 0, 'DM'),
(7, 36, 37, 26, 47, 3, 1, 'DH'),
(7, 28, 61, 15, 16, 3, 2, 'DF'),
(7, 43, 58, 37, 38, 3, 1, 'DM'),
(8, 9, 41, 42, 63, 3, 1, 'DH'),
(8, 52, 53, 54, 64, 3, 0, 'DF'),
(8, 9, 52, 41, 53, 3, 2, 'DM'),
(9, 3, 45, 31, 18, 3, 1, 'DH'),
(9, 12, 24, 33, 49, 3, 2, 'DF'),
(9, 7, 54, 45, 61, 3, 0, 'DM'),
(10, 32, 40, 43, 17, 3, 0, 'DH'),
(10, 33, 48, 49, 58, 3, 1, 'DF'),
(10, 32, 30, 40, 25, 3, 1, 'DM'),
(11, 17, 41, 42, 46, 3, 1, 'DH'),
(11, 55, 56, 8, 23, 3, 0, 'DF'),
(11, 17, 55, 31, 54, 3, 2, 'DM');


INSERT INTO P17_Score_MatchSimple (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(1, 11, 9, 9, 11, 11, 7, 10, 12, 11, 8, 9, 11, 11, 9, 4, 3),
(2, 11, 8, 11, 6, 8, 11, 11, 5, 11, 7, NULL, NULL, NULL, NULL, 4, 1),
(3, 11, 7, 11, 8, 9, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(4, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(5, 11, 7, 8, 11, 11, 9, 12, 10, 8, 11, 11, 5, NULL, NULL, 4, 2),
(6, 11, 9, 11, 6, 11, 5, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(7, 11, 8, 11, 7, 11, 9, 7, 11, 11, 6, NULL, NULL, NULL, NULL, 4, 1),
(8, 12, 10, 8, 11, 11, 7, 9, 11, 11, 9, 9, 11, 11, 7, 4, 3),
(9, 11, 9, 11, 6, 11, 5, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(10, 9, 11, 11, 7, 11, 9, 11, 5, 8, 11, 10, 12, 11, 8, 4, 3),
(11, 11, 6, 11, 9, 7, 11, 11, 8, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(12, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(13, 11, 9, 8, 11, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(14, 11, 9, 9, 11, 11, 8, 7, 11, 11, 9, NULL, NULL, NULL, NULL, 3, 2),
(15, 11, 9, 11, 7, 8, 11, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(16, 11, 9, 11, 6, 8, 11, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(17, 11, 9, 10, 12, 11, 8, 11, 5, 9, 11, 11, 13, 11, 9, 4, 3),
(18, 11, 8, 11, 7, 11, 5, 7, 11, 11, 8, 11, 5, NULL, NULL, 4, 2),
(19, 11, 9, 11, 6, 9, 11, 11, 7, 9, 11, 11, 8, NULL, NULL, 4, 2),
(20, 11, 9, 8, 11, 11, 7, 9, 11, 12, 10, 8, 11, 11, 9, 4, 3),
(21, 11, 9, 11, 5, 11, 8, 9, 11, 13, 11, 11, 4, NULL, NULL, 4, 2),
(22, 6, 11, 11, 8, 11, 3, 11, 5, 6, 11, 11, 5, NULL, NULL, 4, 2),
(23, 11, 9, 11, 7, 9, 11, 11, 6, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(24, 11, 7, 8, 11, 11, 9, 11, 6, 9, 11, 11, 5, NULL, NULL, 4, 2),
(25, 11, 8, 15, 13, 11, 13, 18, 16, 11, 9, 9, 11, 11, 9, 4, 3),
(26, 11, 4, 11, 8, 4, 11, 6, 11, 11, 6, 9, 11, 11, 9, 4, 3),
(27, 11, 9, 11, 8, 11, 7, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 4, 0),
(28, 8, 11, 10, 12, 11, 5, 11, 4, 6, 11, 12, 10, 11, 9, 4, 3);


INSERT INTO P17_Score_MatchDouble (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(1, 11, 7, 9, 11, 11, 8, 11, 5, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(2, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(3, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(4, 11, 8, 11, 6, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(5, 11, 9, 8, 11, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(6, 11, 9, 9, 11, 11, 7, 8, 11, 11, 9, NULL, NULL, NULL, NULL, 3, 2),
(7, 11, 9, 11, 8, 8, 11, 9, 11, 11, 7, NULL, NULL, NULL, NULL, 3, 2),
(8, 11, 7, 11, 8, 9, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(9, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(10, 11, 7, 10, 12, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(11, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(12, 11, 9, 11, 6, 7, 11, 11, 8, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(13, 11, 8, 9, 11, 11, 7, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(14, 11, 6, 11, 8, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(15, 9, 11, 11, 9, 11, 7, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(16, 11, 9, 11, 7, 8, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(17, 11, 8, 9, 11, 11, 6, 10, 12, 11, 9, NULL, NULL, NULL, NULL, 3, 2),
(18, 11, 7, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(19, 11, 9, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(20, 11, 8, 11, 6, 9, 11, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(21, 11, 7, 11, 8, 8, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(22, 11, 7, 9, 11, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(23, 11, 9, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(24, 9, 11, 11, 8, 11, 7, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2);






/**--------------------------------------VUES------------------------------------------**/



/** Cette vue affiche la liste des joueurs ayant participé a au moins un match dans un tournoi de catégorie Champions 
    Elle permet d'identifier rapidement les joueurs les plus compétitifs **/

DROP VIEW IF EXISTS P17_Vue_Joueurs_Champions;
CREATE VIEW P17_Vue_Joueurs_Champions AS
SELECT 
    J.IdJoueur,
    J.Jnom,
    J.Jprenom,
    J.Jpays,
    J.Jsexe,
    COUNT(DISTINCT M.IdTournoi) AS NombreTournoisChampions
FROM P17_Joueur J
JOIN P17_MatchSimple M ON J.IdJoueur = M.IdJ1 OR J.IdJoueur = M.IdJ2
JOIN P17_Tournoi T ON M.IdTournoi = T.IdTournoi
WHERE T.Tnom LIKE '%Champions%'
GROUP BY J.IdJoueur
ORDER BY NombreTournoisChampions DESC;


/** Liste tous les joueurs français avec leurs informations de base
    Utile pour les selectionneurs nationaux par exemple **/

DROP VIEW IF EXISTS P17_Vue_Joueurs_Francais;
CREATE VIEW P17_Vue_Joueurs_Francais AS
SELECT 
    Jprenom AS Prénom,
    Jnom AS Nom,
    Jpays AS Pays,
    Jsexe AS Sexe
FROM P17_Joueur
WHERE Jpays = 'France'
ORDER BY Jnom;


/** Affiche tous les matchs simples avec les noms des joueurs et le vainqueur
    Utile si on est interéssé seulement par les résultats des matchs simples **/

DROP VIEW IF EXISTS P17_Vue_Matchs_Simples;
CREATE VIEW P17_Vue_Matchs_Simples AS
SELECT 
    MS.IdMatch,
    T.Tnom AS Tournoi,
    CONCAT(J1.Jprenom, ' ', J1.Jnom) AS Joueur1,
    CONCAT(J2.Jprenom, ' ', J2.Jnom) AS Joueur2,
    CONCAT(MS.ScoreJ1, '-', MS.ScoreJ2) AS Score,
    CASE 
        WHEN MS.ScoreJ1 > MS.ScoreJ2 THEN CONCAT(J1.Jprenom, ' ', J1.Jnom)
        ELSE CONCAT(J2.Jprenom, ' ', J2.Jnom)
    END AS Vainqueur
FROM P17_MatchSimple MS
JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi
JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC;






