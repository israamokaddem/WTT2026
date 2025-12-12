


/*----------------CREATION--------------------**/



DROP TABLE IF EXISTS  P17_Score_MatchDouble CASCADE;
DROP TABLE IF EXISTS P17_Score_MatchSimple CASCADE;
DROP TABLE IF EXISTS P17_MatchDouble CASCADE;
DROP TABLE IF EXISTS P17_MatchSimple CASCADE;
DROP TABLE IF EXISTS P17_TOURNOI CASCADE;
DROP TABLE IF EXISTS P17_Joueur CASCADE;

---Table Joueur---------
CREATE TABLE P17_Joueur(
    IdJoueur INT PRIMARY KEY,
    Jnom Varchar(50) NOT NULL,
    Jprenom Varchar(50) NOT NULL,
    Jpays VARCHAR(50) NOT NULL ,
    Jsexe CHAR(1) NOT NULL CHECK (Jsexe IN ('h', 'f'))
);

CREATE TABLE P17_TOURNOI(
    IdTournoi Int PRIMARY KEY ,
    Tnom varchar(100) NOT NULL,
    Tville VARCHAR(50) NOT NULL,
    Tpays VARCHAR(50) NOT NULL,
    Datedebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

CREATE TABLE P17_MatchSimple(
    IdMatch  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    IdTournoi INT NOT NULL,
    -- Tous les matchs d'un tournoi se font dans au meme endroit ,on peut recuperer l'addresse du match par son tournoi 
    IdJ1 INT NOT NULL,
    IdJ2 INT NOT NULL,
    scoreJ1 INT NOT NULL,
    scoreJ2 INT NOT NULL,
    MatchCategorie VARCHAR(5) NOT NULL,
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJ1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJ2) references P17_Joueur(IdJoueur)ON DELETE CASCADE 
 
);

CREATE TABLE P17_MatchDouble(
    IdMatch INT GENERATED ALWAYS AS IDENTITY  PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJoueurA1 INT NOT NULL,
    IdJoueurA2 INT NOT NULL,
    IdJoueurB1 INT NOT NULL,
    IdJoueurB2 INT NOT NULL,
    scoreEquipeA INT NOT NULL,
    scoreEquipeB INT NOT NULL,
    MatchCategorie VARCHAR(2) NOT NULL CHECK (MatchCategorie IN ('DH', 'DF', 'DM')), 
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
  FOREIGN KEY (IdJoueurB1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurB2) references P17_Joueur(IdJoueur)ON DELETE CASCADE 
 

 );

 CREATE TABLE P17_Score_MatchSimple (
    IdMatch INT  PRIMARY KEY,
    -- Matchs au meilleur des 7 sets (Contender est souvent meilleur des 5, mais on garde 7 pour les Champions)
    ScoreJ1Set1 INT NOT NULL CHECK(ScoreJ1Set1 <= 11 OR ScoreJ1Set1 >= 10), -- Ajustement pour les 10-12, 12-10, etc.
    ScoreJ2Set1 INT NOT NULL CHECK(ScoreJ2Set1 <= 11 OR ScoreJ2Set1 >= 10),
    ScoreJ1Set2 INT NOT NULL CHECK(ScoreJ1Set2 <= 11 OR ScoreJ1Set2 >= 10),
    ScoreJ2Set2 INT NOT NULL CHECK(ScoreJ2Set2 <= 11 OR ScoreJ2Set2 >= 10),
    ScoreJ1Set3 INT NOT NULL CHECK(ScoreJ1Set3 <= 11 OR ScoreJ1Set3 >= 10),
    ScoreJ2Set3 INT NOT NULL CHECK(ScoreJ2Set3 <= 11 OR ScoreJ2Set3 >= 10),
    ScoreJ1Set4 INT CHECK(ScoreJ1Set4 <= 11 OR ScoreJ1Set4 >= 10),
    ScoreJ2Set4 INT CHECK(ScoreJ2Set4 <= 11 OR ScoreJ2Set4 >= 10),
    ScoreJ1Set5 INT CHECK(ScoreJ1Set5 <= 11 OR ScoreJ1Set5 >= 10),--SI EGALITE ON CONTINUE A AVANCER DANS LES SETS JUSQU'A UN GAGNANT 
    ScoreJ2Set5 INT CHECK(ScoreJ2Set5 <= 11 OR ScoreJ2Set5 >= 10),
    ScoreJ1Set6 INT CHECK(ScoreJ1Set6 <= 11 OR ScoreJ1Set6 >= 10),
    ScoreJ2Set6 INT CHECK(ScoreJ2Set6 <= 11 OR ScoreJ2Set6 >= 10),
    ScoreJ1Set7 INT CHECK(ScoreJ1Set7 <= 11 OR ScoreJ1Set7 >= 10),
    ScoreJ2Set7 INT CHECK(ScoreJ2Set7 <= 11 OR ScoreJ2Set7 >= 10),
    ScoreFinalJ1 INT NOT NULL,
    ScoreFinalJ2 INT NOT NULL,

     FOREIGN KEY (IdMatch) REFERENCES P17_MatchSimple(IdMatch) ON DELETE CASCADE
);
 
 CREATE TABLE P17_Score_MatchDouble (
    IdMatchDouble INT  PRIMARY KEY, 

    -- Les scores de set peuvent dépasser 11 si égalité (12-10, 13-11, etc.)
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

    ScoreFinalEquipeA INT NOT NULL, -- Correction: ajout de NOT NULL
    ScoreFinalEquipeB INT NOT NULL, -- Correction: ajout de NOT NULL

    FOREIGN KEY (IdMatchDouble) REFERENCES P17_MatchDouble(IdMatch) ON DELETE CASCADE -- Correction: Référence à IdMatch de la table P17_MatchDouble
);





/**--------------------ALIMENTATION-------------------------**/





INSERT INTO P17_Joueur(IdJoueur ,Jprenom,Jnom,Jpays,Jsexe) values 
(10, 'Andre', 'Bertelsmeier', 'Allemagne', 'h'),
(11, 'Jae-hyun', 'An', 'Corée du Sud', 'h'),
(12, 'Benedikt', 'Duda', 'Allemagne', 'h'),
(13, 'Chan', 'Baldwin', 'États-Unis', 'h'),
(14, 'Yi', 'Chen', 'Chine', 'h'),
(15, 'Christina', 'Kallberg', 'Suède', 'f'),
(16, 'Qiu', 'Dang', 'Allemagne', 'h'),
(17, 'Diya', 'Chitale', 'Inde', 'f'),
(18, 'Felix', 'Lebrun', 'France', 'h'),
(19, 'Yi-Hsin', 'Feng', 'Chine', 'h'),
(20, 'Tomokazu', 'Harimoto', 'Japon', 'h'),
(21, 'Hina', 'Hayata', 'Japon', 'f'),
(22, 'Youzheng', 'HUANG', 'Chine', 'h'),
(23, 'Hiroto', 'SHINOZUKA', 'Japon', 'h'),
(24, 'Hitomi', 'Satō', 'Japon', 'f'),
(25, 'Honoka', 'Hashimoto', 'Japon', 'f'),
(26, 'Hugo', 'Calderano', 'Brésil', 'h'),
(27, 'Kristian', 'Karlsson', 'Suède', 'h'),
(28, 'Man', 'Kuai', 'Chine', 'f'),
(29, 'Guan-Hong', 'Kuo', 'Chine', 'h'),
(30, 'Jong-hoon', 'Lim', 'Corée du Sud', 'h'),
(31, 'Shidong', 'Lin', 'Chine', 'h'),
(32, 'Manush', 'Shah', 'Inde', 'h'),
(33, 'Miwa', 'Harimoto', 'Japon', 'f'),
(34, 'Miyuu', 'Kihara', 'Japon', 'f'),
(35, 'Jun-sung', 'Oh', 'Corée du Sud', 'h'),
(36, 'Satoshi', 'Aida', 'Japon', 'h'),
(37, 'Xunyao', 'Shi', 'Chine', 'f'),
(38, 'Sora', 'Matsushima', 'Japon', 'f'),
(39, 'Yingsha', 'Sun', 'Chine', 'f'),
(40, 'Truls', 'Moregard', 'Suède', 'h'),
(41, 'Chuqin', 'Wang', 'Chine', 'h'),
(42, 'Manyu', 'Wang', 'Chine', 'f'),
(43, 'Yidi', 'Wang', 'Chine', 'f'),
(44, 'Chun Ting', 'Wong', 'Hong Kong', 'h'),
(45, 'Peng', 'Xiang', 'Chine', 'h'),
(46, 'Yingbin', 'Xu', 'Chine', 'h'),
(47, 'Yuling', 'Zhu', 'Chine', 'f'),
(48, 'Zhendong', 'Fan', 'Chine', 'h'),
(49, 'Jingkun', 'Liang', 'Chine', 'h'),
(50, 'Alexis', 'Lebrun', 'France', 'h'),
(51, 'Simon', 'Gauzy', 'France', 'h'),
(52, 'Yun-Ju', 'Lin', 'Taipei Chinois', 'h'),
(53, 'Darko', 'Jorgic', 'Slovénie', 'h'),
(54, 'Patrick', 'Franziska', 'Allemagne', 'h'),
(55, 'Anders', 'Lind', 'Danemark', 'h'),
(56, 'Shunsuke', 'Togami', 'Japon', 'h'),
(57, 'Meng', 'Chen', 'Chine', 'f'),
(58, 'Xingtong', 'Chen', 'Chine', 'f'),
(59, 'Yubin', 'Shin', 'Corée du Sud', 'f'),
(60, 'Mima', 'Ito', 'Japon', 'f'),
(61, 'Prithika', 'Pavade', 'France', 'f'),
(62, 'Jia Nan', 'Yuan', 'France', 'f'),
(63, 'Sabine', 'Winter', 'Allemagne', 'f'),
(64, 'Bruna', 'Takahashi', 'Brésil', 'f'),
(65, 'Adriana', 'Diaz', 'Porto Rico', 'f'),
(66, 'Cheonhui', 'Joo', 'Corée du Sud', 'f'),
(67, 'Dingshuo', 'Liu', 'Chine', 'h'),
(68, 'Tianyi', 'Qian', 'Chine', 'f'),
(69, 'Ke', 'Chen', 'Chine', 'f'),
(70, 'Daeseong', 'Cho', 'Corée du Sud', 'h'),
(71, 'Jihee', 'Jeon', 'Corée du Sud', 'f'),
(72, 'Maciej', 'Kubik', 'Pologne', 'h'),
(73, 'Abe', 'Wang', 'Japon', 'f');



INSERT INTO P17_TOURNOI(idTournoi, TNom, TVille, TPays, DateDebut, DateFin) VALUES 
(1, 'WTT Star Contender Doha 2025', 'Doha', 'Qatar', '2025-01-06', '2025-01-11'),
(2, 'WTT Contender Muscat 2025', 'Muscat', 'Oman', '2025-01-11', '2025-01-17'),
(3, 'WTT Contender San Francisco 2025 – Youth', 'San Francisco', 'USA', '2025-01-02', '2025-01-05'),
(4, 'WTT Champions Chongqing 2025', 'Chongqing', 'Chine', '2025-03-11', '2025-03-16'),
(5, 'WTT Star Contender Chennai 2025', 'Chennai', 'Inde', '2025-03-25', '2025-03-30'),
(6, 'WTT Champions Incheon 2025', 'Incheon', 'Corée du Sud', '2025-04-01', '2025-04-06'),
(7, 'WTT Contender Taiyuan 2025', 'Taiyuan', 'Chine', '2025-04-08', '2025-04-13'),
(8,  'WTT Contender Tunis 2025', 'Tunis', 'Tunisie', '2025-04-22', '2025-04-27'),
(9, 'WTT Contender Zagreb 2025', 'Zagreb', 'Croatie', '2025-06-24', '2025-06-29'),
(10,  'WTT Star Contender Ljubljana 2025', 'Ljubljana', 'Slovénie', '2025-06-17', '2025-06-22'),
(11,  'WTT Star Contender Foz do Iguaçu 2025', 'Foz do Iguaçu', 'Brésil', '2025-07-29', '2025-08-03'),
(12, 'WTT Champions Yokohama 2025', 'Yokohama', 'Japon', '2025-08-07', '2025-08-11'),
(13, 'WTT Champions Macao 2025', 'Macao', 'Chine', '2025-09-09', '2025-09-14'),
(14,'WTT Champions Frankfurt 2025', 'Frankfurt', 'Allemagne', '2025-11-04', '2025-11-09'),
(15, 'WTT Champions Montpellier 2025', 'Montpellier', 'France', '2025-10-28', '2025-11-02'),
(16, 'WTT Star Contender Muscat 2025', 'Muscat', 'Oman', '2025-11-17', '2025-11-22');

INSERT INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES
-- WTT Star Contender Doha 2025 
(1, 52, 26, 4, 3, 'SH'), -- Lin, Yun-Ju (V) vs Calderano, Hugo
(1, 43, 59, 4, 1, 'SF'), -- Wang, Yidi (V) vs Shin, Yubin

-- WTT Contender Muscat 2025
(2, 50, 53, 3, 1, 'SH'), -- Lebrun, Alexis (V) vs Jorgic, Darko
(2, 28, 58, 3, 2, 'SF'), -- Kuai, Man (V) vs Chen, Xingtong

-- WTT Champions Chongqing 2025
(4, 41, 48, 4, 2, 'SH'), -- Wang, Chuqin (V) vs Fan, Zhendong
(4, 39, 42, 4, 1, 'SF'), -- Sun, Yingsha (V) vs Wang, Manyu

-- WTT Star Contender Chennai 2025
(5, 49, 31, 4, 1, 'SH'), -- Liang, Jingkun (V) vs Lin, Shidong
(5, 28, 34, 4, 3, 'SF'), -- Kuai, Man (V) vs Kihara, Miyuu

-- WTT Champions Incheon 2025 
(6, 20, 49, 4, 1, 'SH'), -- Harimoto, Tomokazu (V) vs Liang, Jingkun
(6, 42, 57, 4, 3, 'SF'), -- Wang, Manyu (V) vs Chen, Meng

-- WTT Contender Taiyuan 2025 
(7, 45, 46, 3, 1, 'SH'), -- Xiang, Peng (V) vs Xu, Yingbin
(7, 37, 17, 3, 0, 'SF'), -- Shi, Xunyao (V) vs Chitale, Diya

-- WTT Contender Tunis 2025 (IdTournoi: 8)
(8, 18, 51, 3, 1, 'SH'), -- Lebrun, Felix (V) vs Gauzy, Simon
(8, 62, 61, 3, 2, 'SF'), -- Yuan, Jia Nan (V) vs Pavade, Prithika

-- WTT Contender Zagreb 2025 
(9, 12, 50, 3, 2, 'SH'), -- Duda, Benedikt (V) vs Lebrun, Alexis
(9, 28, 21, 3, 1, 'SF'), -- Kuai, Man (V) vs Hayata, Hina

-- WTT Star Contender Ljubljana 2025 
(10, 41, 52, 4, 3, 'SH'), -- Wang, Chuqin (V) vs Lin, Yun-Ju
(10, 39, 42, 4, 0, 'SF'), -- Sun, Yingsha (V) vs Wang, Manyu

-- WTT Star Contender Fozo Iguaçu 2025 
(11, 26, 40, 4, 2, 'SH'), -- Calderano, Hugo (V) vs Moregard, Truls
(11, 65, 64, 4, 3, 'SF'), -- Diaz, Adriana (V) vs Takahashi, Bruna

-- WTT Champions Yokohama 2025
(12, 20, 41, 4, 2, 'SH'), -- Harimoto, Tomokazu (V) vs Wang, Chuqin
(12, 58, 39, 4, 2, 'SF'), -- Chen, Xingtong (V) vs Sun, Yingsha

-- WTT Champions Macao 2025 
(13, 48, 49, 4, 1, 'SH'), -- Fan, Zhendong (V) vs Liang, Jingkun
(13, 39, 43, 4, 2, 'SF'), -- Sun, Yingsha (V) vs Wang, Yidi

-- WTT Champions Frankfurt 2025 
(14, 38, 16, 4, 3, 'SH'), -- Matsushima, Sora (V) vs Dang, Qiu
(14, 21, 33, 4, 3, 'SF'), -- Hayata, Hina (V) vs Harimoto, Miwa

-- WTT Champions Montpellier 2025
(15, 40, 38, 4, 0, 'SH'), -- Moregard, Truls (V) vs Matsushima, Sora
(15, 43, 63, 4, 3, 'SF'); -- Wang, Yidi (V) vs Winter, Sabine


INSERT INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES
-- WTT Star Contender Doha 2025 (Tournoi 1)
(1, 41, 49, 45, 46, 3, 1, 'DH'), -- Wang Chuqin/Liang Jingkun (V)
(1, 42, 57, 43, 68, 3, 2, 'DF'), -- Wang Manyu/Chen Meng (V)
(1, 41, 39, 52, 59, 3, 0, 'DM'), -- Wang Chuqin/Sun Yingsha (V)

-- WTT Contender Muscat 2025 (Tournoi 2)
(2, 54, 16, 12, 55, 3, 0, 'DH'), -- Franziska/Dang Qiu (V)
(2, 60, 33, 21, 34, 3, 1, 'DF'), -- Ito/Harimoto Miwa (V)
(2, 11, 71, 70, 59, 3, 2, 'DM'), -- An Jae-hyun/Jeon Jihee (V)

-- WTT Star Contender Chennai 2025 (Tournoi 5)
(5, 45, 46, 56, 67, 3, 2, 'DH'), -- Xiang Peng/Xu Yingbin (V)
(5, 58, 69, 28, 37, 3, 1, 'DF'), -- Chen Xingtong/Chen Ke (V)
(5, 49, 34, 46, 47, 3, 0, 'DM'), -- Liang Jingkun/Kihara (V)

-- WTT Contender Taiyuan 2025 (Tournoi 7)
(7, 45, 46, 23, 56, 3, 1, 'DH'), -- Xiang Peng/Xu Yingbin (V)
(7, 37, 69, 24, 25, 3, 2, 'DF'), -- Shi Xunyao/Chen Ke (V)
(7, 52, 68, 46, 47, 3, 1, 'DM'), -- Lin Yun-Ju/Qian Tianyi (V)

-- WTT Contender Tunis 2025 (Tournoi 8)
(8, 18, 50, 51, 72, 3, 1, 'DH'), -- Lebrun F./Lebrun A. (V)
(8, 61, 62, 63, 73, 3, 0, 'DF'), -- Pavade/Yuan (V)
(8, 18, 61, 50, 62, 3, 2, 'DM'), -- Lebrun F./Pavade (V)

-- WTT Contender Zagreb 2025 (Tournoi 9)
(9, 12, 54, 40, 27, 3, 1, 'DH'), -- Duda/Franziska (V)
(9, 21, 33, 42, 58, 3, 2, 'DF'), -- Hayata/Harimoto M. (V)
(9, 16, 63, 54, 69, 3, 0, 'DM'), -- Dang Qiu/Winter (V)

-- WTT Star Contender Ljubljana 2025 (Tournoi 10)
(10, 41, 49, 52, 26, 3, 0, 'DH'), -- Wang Chuqin/Liang Jingkun (V)
(10, 42, 57, 58, 68, 3, 1, 'DF'), -- Wang Manyu/Chen Meng (V)
(10, 41, 39, 49, 34, 3, 1, 'DM'), -- Wang Chuqin/Sun Yingsha (V)

-- WTT Star Contender Foz do Iguaçu 2025 (Tournoi 11)
(11, 26, 50, 51, 55, 3, 1, 'DH'), -- Calderano/Lebrun A. (V)
(11, 64, 65, 17, 32, 3, 0, 'DF'), -- Takahashi/Diaz (V)
(11, 26, 64, 40, 63, 3, 2, 'DM'); -- Calderano/Takahashi (V)

-- --------------------------------------------------------------------------------------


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
(18, 11, 8, 11, 7, 11, 6, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 4, 0),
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



INSERT INTO P17_Score_MatchDouble (IdMatchDouble, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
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

DROP VIEW IF EXISTS P17_Vue_Joueurs_Champions CASCADE;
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
JOIN P17_TOURNOI T ON M.IdTournoi = T.IdTournoi
WHERE T.Tnom LIKE '%Champions%'
GROUP BY J.IdJoueur
ORDER BY NombreTournoisChampions DESC;


/** Liste tous les joueurs français avec leurs informations de base
    Utile pour les selectionneurs nationaux par exemple **/

DROP VIEW IF EXISTS P17_Vue_Joueurs_Francais CASCADE;
CREATE VIEW P17_Vue_Joueurs_Francais AS
SELECT 
    Jprenom AS "Prénom",
    Jnom AS "Nom",
    Jpays AS "Pays",
    Jsexe AS "Sexe"
FROM P17_Joueur
WHERE Jpays = 'France'
ORDER BY Jnom;


/** Affiche tous les matchs simples avec les noms des joueurs et le vainqueur
    Utile si on est interéssé seulement par les résultats des matchs simples **/

DROP VIEW IF EXISTS P17_Vue_Matchs_Simples CASCADE;
CREATE VIEW P17_Vue_Matchs_Simples AS
SELECT 
    MS.IdMatch,
    T.Tnom AS "Tournoi",
    J1.Jprenom || ' ' || J1.Jnom AS "Joueur1",
    J2.Jprenom || ' ' || J2.Jnom AS "Joueur2",
    MS.ScoreJ1 || '-' || MS.ScoreJ2 AS "Score",
    CASE 
        WHEN MS.ScoreJ1 > MS.ScoreJ2 THEN J1.Jprenom || ' ' || J1.Jnom
        ELSE J2.Jprenom || ' ' || J2.Jnom
    END AS "Vainqueur"
FROM P17_MatchSimple MS
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC;





/**--------------------------------------PL/PGSQL------------------------------------------**/




-- Procédure pour ajouter un joueur
CREATE OR REPLACE PROCEDURE P17_AjouterJoueur(
    p_Jprenom VARCHAR(50),
    p_Jnom VARCHAR(50),
    p_Jpays VARCHAR(50),
    p_Jsexe CHAR(1)
)
AS $$
DECLARE
    v_max_id INT;
    v_error_message TEXT;
BEGIN
    -- Validation des paramètres d'entrée
    IF p_Jprenom IS NULL OR p_Jprenom = '' THEN
        RAISE EXCEPTION 'Le prénom ne peut pas être vide';
    END IF;
    
    IF p_Jnom IS NULL OR p_Jnom = '' THEN
        RAISE EXCEPTION 'Le nom ne peut pas être vide';
    END IF;
    
    IF p_Jsexe NOT IN ('h', 'f') THEN
        RAISE EXCEPTION 'Le sexe doit être "h" ou "f" (valeur reçue: %)', p_Jsexe;
    END IF;
    
    -- Trouver le prochain ID disponible
    BEGIN
        SELECT COALESCE(MAX(IdJoueur), 0) + 1 INTO v_max_id
        FROM P17_Joueur;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de la recherche du prochain ID: %', SQLERRM;
    END;
    
    -- Insertion du joueur
    BEGIN
        INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jsexe)
        VALUES (v_max_id, p_Jprenom, p_Jnom, p_Jpays, p_Jsexe);
        
        RAISE NOTICE 'Joueur ajouté avec succès: % % (ID: %)', p_Jprenom, p_Jnom, v_max_id;
        
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
    END;
    
END;
$$ LANGUAGE plpgsql;


-- Fonction qui compte les matchs d'un joueur

CREATE OR REPLACE FUNCTION P17_NombreMatchsJoueur(p_IdJoueur INT)
RETURNS INT
AS $$
DECLARE
    v_nombre INT;
    v_error_message TEXT;
BEGIN
    -- Validation du paramètre
    IF p_IdJoueur IS NULL OR p_IdJoueur <= 0 THEN
        RAISE EXCEPTION 'L''ID joueur doit être un nombre positif';
    END IF;
    
    -- Vérifier si le joueur existe
    IF NOT EXISTS (SELECT 1 FROM P17_Joueur WHERE IdJoueur = p_IdJoueur) THEN
        RAISE WARNING 'Joueur avec ID % non trouvé', p_IdJoueur;
        RETURN 0;
    END IF;
    
    -- Compter les matchs
    BEGIN
        SELECT COUNT(*)
        INTO v_nombre
        FROM P17_MatchSimple
        WHERE IdJ1 = p_IdJoueur OR IdJ2 = p_IdJoueur;
        
        RETURN COALESCE(v_nombre, 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
    END;
    
END;
$$ LANGUAGE plpgsql;


-- Fonction qui retourne les joueurs d'un pays

CREATE OR REPLACE FUNCTION P17_JoueursParPays(p_Pays VARCHAR(50))
RETURNS TABLE(
    Id INT,
    NomComplet VARCHAR(101),
    Sexe CHAR(1)
)
AS $$
BEGIN
    
    -- Validation du paramètre
    IF p_Pays IS NULL OR p_Pays = '' THEN
        RAISE EXCEPTION 'Le pays ne peut pas être vide';
    END IF;

BEGIN    
    RETURN QUERY
    SELECT 
        IdJoueur,
        (Jprenom || ' ' || Jnom)::VARCHAR(101) AS NomComplet,
        Jsexe
    FROM P17_Joueur
    WHERE Jpays = p_Pays
    ORDER BY Jnom;

    -- Si aucun résultat
    IF NOT FOUND THEN
        RAISE NOTICE 'Aucun joueur trouvé pour le pays: %', p_Pays;
    END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
END;
$$ LANGUAGE plpgsql;


-- Procédure avec curseur qui affiche les joueurs d'un pays

CREATE OR REPLACE PROCEDURE P17_AfficherJoueursPays(
    p_Pays VARCHAR
)
AS $$
DECLARE
    v_joueur RECORD;
    -- Curseur pour les joueurs d'un pays
    cur_joueurs CURSOR(p_p VARCHAR) FOR
        SELECT IdJoueur, Jprenom, Jnom
        FROM P17_Joueur
        WHERE Jpays = p_p
        ORDER BY Jnom;
BEGIN
    RAISE NOTICE 'Joueurs du pays "%" :', p_Pays;
    OPEN cur_joueurs(p_Pays);
    LOOP
        FETCH cur_joueurs INTO v_joueur;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE '  % % (ID: %)',
            v_joueur.Jprenom,
            v_joueur.Jnom,
            v_joueur.IdJoueur;
    END LOOP;
    CLOSE cur_joueurs;
END;
$$ LANGUAGE plpgsql;


-- Trigger qui vérifie les scores

CREATE OR REPLACE FUNCTION P17_VerifierScores()
RETURNS TRIGGER
AS $$
BEGIN
    -- Vérifier que le score n'est pas négatif
    IF NEW.ScoreJ1 < 0 OR NEW.ScoreJ2 < 0 THEN
        RAISE EXCEPTION 'Les scores ne peuvent pas être négatifs';
    END IF;
    -- Vérifier qu'un joueur ne joue pas contre lui-même
    IF NEW.IdJ1 = NEW.IdJ2 THEN
        RAISE EXCEPTION 'Un joueur ne peut pas jouer contre lui-même';
    END IF;
    RAISE NOTICE 'Match validé : % vs %', NEW.IdJ1, NEW.IdJ2;
    RETURN NEW;
END;
$$LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS P17_Trigger_Verif_Scores ON P17_MatchSimple;
CREATE TRIGGER P17_Trigger_Verif_Scores
BEFORE INSERT ON P17_MatchSimple
FOR EACH ROW
EXECUTE FUNCTION P17_VerifierScores();


-- Trigger qui calcule le nombre de matchs

CREATE OR REPLACE FUNCTION P17_AfficherNombreMatchs()
RETURNS TRIGGER
AS $$
DECLARE
    v_nb_matchs INT;
BEGIN
    -- Compter tous les matchs
    SELECT COUNT(*) INTO v_nb_matchs FROM P17_MatchSimple;
    -- Afficher l'information calculée
    RAISE NOTICE 'Il y a maintenant % match(s) simple(s) dans la base', v_nb_matchs;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Créer le trigger
DROP TRIGGER IF EXISTS P17_Trigger_Nombre_Matchs ON P17_MatchSimple;
CREATE TRIGGER P17_Trigger_Nombre_Matchs
AFTER INSERT OR DELETE ON P17_MatchSimple
FOR EACH STATEMENT
EXECUTE FUNCTION P17_AfficherNombreMatchs();


