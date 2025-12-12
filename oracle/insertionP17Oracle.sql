TRUNCATE TABLE P17_MatchSimple CASCADE;
TRUNCATE TABLE P17_MatchDouble CASCADE;
TRUNCATE TABLE P17_Joueur CASCADE;
TRUNCATE TABLE P17_Tournoi CASCADE;
COMMIT;


I-- Joueurs
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (1, 'Andre', 'Bertelsmeier', 'Allemagne', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (2, 'Jae-hyun', 'An', 'Corée du Sud', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (3, 'Benedikt', 'Duda', 'Allemagne', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (4, 'Chan', 'Baldwin', 'États-Unis', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (5, 'Yi', 'Chen', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (6, 'Christina', 'Kallberg', 'Suède', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (7, 'Qiu', 'Dang', 'Allemagne', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (8, 'Diya', 'Chitale', 'Inde', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (9, 'Felix', 'Lebrun', 'France', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (10, 'Yi-Hsin', 'Feng', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (11, 'Tomokazu', 'Harimoto', 'Japon', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (12, 'Hina', 'Hayata', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (13, 'Youzheng', 'HUANG', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (14, 'Hiroto', 'SHINOZUKA', 'Japon', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (15, 'Hitomi', 'Satō', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (16, 'Honoka', 'Hashimoto', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (17, 'Hugo', 'Calderano', 'Brésil', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (18, 'Kristian', 'Karlsson', 'Suède', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (19, 'Man', 'Kuai', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (20, 'Guan-Hong', 'Kuo', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (21, 'Jong-hoon', 'Lim', 'Corée du Sud', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (22, 'Shidong', 'Lin', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (23, 'Manush', 'Shah', 'Inde', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (24, 'Miwa', 'Harimoto', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (25, 'Miyuu', 'Kihara', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (26, 'Jun-sung', 'Oh', 'Corée du Sud', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (27, 'Satoshi', 'Aida', 'Japon', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (28, 'Xunyao', 'Shi', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (29, 'Sora', 'Matsushima', 'Japon', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (30, 'Yingsha', 'Sun', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (31, 'Truls', 'Moregard', 'Suède', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (32, 'Chuqin', 'Wang', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (33, 'Manyu', 'Wang', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (34, 'Yidi', 'Wang', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (35, 'Chun Ting', 'Wong', 'Hong Kong', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (36, 'Peng', 'Xiang', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (37, 'Yingbin', 'Xu', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (38, 'Yuling', 'Zhu', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (39, 'Zhendong', 'Fan', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (40, 'Jingkun', 'Liang', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (41, 'Alexis', 'Lebrun', 'France', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (42, 'Simon', 'Gauzy', 'France', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (43, 'Yun-Ju', 'Lin', 'Taipei Chinois', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (44, 'Darko', 'Jorgic', 'Slovénie', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (45, 'Patrick', 'Franziska', 'Allemagne', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (46, 'Anders', 'Lind', 'Danemark', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (47, 'Shunsuke', 'Togami', 'Japon', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (48, 'Meng', 'Chen', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (49, 'Xingtong', 'Chen', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (50, 'Yubin', 'Shin', 'Corée du Sud', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (51, 'Mima', 'Ito', 'Japon', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (52, 'Prithika', 'Pavade', 'France', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (53, 'Jia Nan', 'Yuan', 'France', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (54, 'Sabine', 'Winter', 'Allemagne', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (55, 'Bruna', 'Takahashi', 'Brésil', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (56, 'Adriana', 'Diaz', 'Porto Rico', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (57, 'Cheonhui', 'Joo', 'Corée du Sud', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (58, 'Dingshuo', 'Liu', 'Chine', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (59, 'Tianyi', 'Qian', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (60, 'Ke', 'Chen', 'Chine', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (61, 'Daeseong', 'Cho', 'Corée du Sud', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (62, 'Jihee', 'Jeon', 'Corée du Sud', 'SF');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (63, 'Maciej', 'Kubik', 'Pologne', 'SH');
INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jcategorie) VALUES (64, 'Abe', 'Wang', 'Japon', 'SF');


INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (1, 'WTT Star Contender Doha 2025', 'Doha', 'Qatar', DATE '2025-01-06', DATE '2025-01-11');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (2, 'WTT Contender Muscat 2025', 'Muscat', 'Oman', DATE '2025-01-11', DATE '2025-01-17');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (3, 'WTT Contender San Francisco 2025 Youth', 'San Francisco', 'USA', DATE '2025-01-02', DATE '2025-01-05');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (4, 'WTT Champions Chongqing 2025', 'Chongqing', 'Chine', DATE '2025-03-11', DATE '2025-03-16');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (5, 'WTT Star Contender Chennai 2025', 'Chennai', 'Inde', DATE '2025-03-25', DATE '2025-03-30');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (6, 'WTT Champions Incheon 2025', 'Incheon', 'Corée du Sud', DATE '2025-04-01', DATE '2025-04-06');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (7, 'WTT Contender Taiyuan 2025', 'Taiyuan', 'Chine', DATE '2025-04-08', DATE '2025-04-13');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (8, 'WTT Contender Tunis 2025', 'Tunis', 'Tunisie', DATE '2025-04-22', DATE '2025-04-27');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (9, 'WTT Contender Zagreb 2025', 'Zagreb', 'Croatie', DATE '2025-06-24', DATE '2025-06-29');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (10, 'WTT Star Contender Ljubljana 2025', 'Ljubljana', 'Slovénie', DATE '2025-06-17', DATE '2025-06-22');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (11, 'WTT Star Contender Foz do Iguaçu 2025', 'Foz do Iguaçu', 'Brésil', DATE '2025-07-29', DATE '2025-08-03');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (12, 'WTT Champions Yokohama 2025', 'Yokohama', 'Japon', DATE '2025-08-07', DATE '2025-08-11');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (13, 'WTT Champions Macao 2025', 'Macao', 'Chine', DATE '2025-09-09', DATE '2025-09-14');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (14, 'WTT Champions Montpellier 2025', 'Montpellier', 'France', DATE '2025-10-28', DATE '2025-11-02');

INSERT INTO P17_TOURNOI(IdTournoi, TNom, Tville, Tpays, DateDebut, DateFin) 
VALUES (15, 'WTT Champions Frankfurt 2025', 'Frankfurt', 'Allemagne', DATE '2025-11-04', DATE '2025-11-09');






------------------------------------------------------------
-- 3. Matchs simples
------------------------------------------------------------
IINSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (1, 1, 43, 17, 4, 3, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (2, 1, 35, 23, 4, 1, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (3, 2, 41, 44, 3, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (4, 2, 19, 49, 3, 2, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (5, 4, 32, 39, 4, 2, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (6, 4, 30, 33, 4, 1, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (7, 5, 40, 22, 4, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (8, 5, 19, 25, 4, 3, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (9, 6, 11, 40, 4, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (10, 6, 33, 48, 4, 3, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (11, 7, 36, 37, 3, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (12, 7, 28, 8, 3, 0, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (13, 8, 9, 42, 3, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (14, 8, 53, 52, 3, 2, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (15, 9, 3, 41, 3, 2, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (16, 9, 19, 12, 3, 1, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (17, 10, 32, 43, 4, 3, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (18, 10, 30, 33, 4, 0, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (19, 11, 17, 31, 4, 2, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (20, 11, 56, 55, 4, 3, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (21, 12, 11, 32, 4, 2, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (22, 12, 49, 30, 4, 2, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (23, 13, 39, 40, 4, 1, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (24, 13, 30, 35, 4, 2, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (25, 14, 29, 7, 4, 3, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (26, 14, 12, 24, 4, 3, 'SF');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (27, 15, 31, 29, 4, 0, 'SH');
INSERT INTO P17_MatchSimple (IdMatch, IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES (28, 15, 35, 54, 4, 3, 'SF');

COMMIT;


--4 Match douples 

INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (1, 1, 32, 40, 36, 37, 3, 1, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (2, 1, 33, 48, 35, 58, 3, 2, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (3, 1, 32, 30, 43, 50, 3, 0, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (4, 2, 45, 7, 3, 46, 3, 0, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (5, 2, 51, 24, 12, 25, 3, 1, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (6, 2, 11, 60, 59, 50, 3, 2, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (7, 5, 36, 37, 47, 57, 3, 2, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (8, 5, 49, 61, 19, 28, 3, 1, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (9, 5, 40, 25, 37, 38, 3, 0, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (10, 7, 36, 37, 26, 47, 3, 1, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (11, 7, 28, 61, 15, 16, 3, 2, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (12, 7, 43, 58, 37, 38, 3, 1, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (13, 8, 9, 41, 42, 63, 3, 1, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (14, 8, 52, 53, 54, 64, 3, 0, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (15, 8, 9, 52, 41, 53, 3, 2, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (16, 9, 3, 45, 31, 18, 3, 1, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (17, 9, 12, 24, 33, 49, 3, 2, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (18, 9, 7, 54, 45, 61, 3, 0, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (19, 10, 32, 40, 43, 17, 3, 0, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (20, 10, 33, 48, 49, 58, 3, 1, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (21, 10, 32, 30, 40, 25, 3, 1, 'DM');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (22, 11, 17, 41, 42, 46, 3, 1, 'DH');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (23, 11, 55, 56, 8, 23, 3, 0, 'DF');
INSERT INTO P17_MatchDouble (IdMatch, IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES (24, 11, 17, 55, 31, 54, 3, 2, 'DM');

COMMIT;



-----------------------------------------------------------
-- 4. Scores Match Simple
------------------------------------------------------------
INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (1, 11, 7, 9, 11, 11, 8, 11, 5, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (2, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (3, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (4, 11, 8, 11, 6, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (5, 11, 9, 8, 11, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (6, 11, 9, 9, 11, 11, 7, 8, 11, 11, 9, NULL, NULL, NULL, NULL, 3, 2);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (7, 11, 9, 11, 8, 8, 11, 9, 11, 11, 7, NULL, NULL, NULL, NULL, 3, 2);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (8, 11, 7, 11, 8, 9, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (9, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (10, 11, 7, 10, 12, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1);

INSERT INTO P17_Score_MatchDouble 
(IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreEquipeASet6, ScoreEquipeBSet6, ScoreEquipeASet7, ScoreEquipeBSet7, ScoreFinalEquipeA, ScoreFinalEquipeB) 
VALUES (11, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2);



INSERT INTO P17_Score_MatchSimple
(IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2)
VALUES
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
(20, 11, 8, 11, 6, 9, 11, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(21, 11, 7, 11, 8, 8, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(22, 11, 7, 9, 11, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(23, 11, 9, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(24, 11, 7, 8, 11, 11, 9, 11, 6, 9, 11, 11, 5, NULL, NULL, 4, 2),
(25, 11, 8, 15, 13, 11, 13, 18, 16, 11, 9, 9, 11, 11, 9, 4, 3),
(26, 11, 4, 11, 8, 4, 11, 6, 11, 11, 6, 9, 11, 11, 9, 4, 3),
(27, 11, 9, 11, 8, 11, 7, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 4, 0),






