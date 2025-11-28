--------------------------------------------------------------------------------
--                   INSTRUCTIONS D'INSERTION DE DONNÉES MYSQL                  --
--------------------------------------------------------------------------------

-- 1. Insertion des Joueurs (IdJoueur est auto-incrémenté)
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

---
-- 2. Insertion des Tournois (IdTournoi est auto-incrémenté)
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

---
-- 3. Insertion des Matchs Simples (IdMatch auto-incrémenté)
INSERT INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, ScoreJ1, ScoreJ2, MatchCategorie) VALUES
(1, 43, 17, 4, 3, 'SH'),  -- 1. Lin, Yun-Ju (V) vs Calderano, Hugo (IDs mis à jour, 43 et 17)
(1, 35, 23, 4, 1, 'SF'),  -- 2. Wang, Yidi (V) vs Shin, Yubin (IDs mis à jour, 35 et 23)
(2, 41, 44, 3, 1, 'SH'),  -- 3. Lebrun, Alexis (V) vs Jorgic, Darko (IDs mis à jour, 41 et 44)
(2, 19, 49, 3, 2, 'SF'),  -- 4. Kuai, Man (V) vs Chen, Xingtong (IDs mis à jour, 19 et 49)
(4, 32, 39, 4, 2, 'SH'),  -- 5. Wang, Chuqin (V) vs Fan, Zhendong (IDs mis à jour, 32 et 39)
(4, 30, 33, 4, 1, 'SF'),  -- 6. Sun, Yingsha (V) vs Wang, Manyu (IDs mis à jour, 30 et 33)
(5, 40, 22, 4, 1, 'SH'),  -- 7. Liang, Jingkun (V) vs Lin, Shidong (IDs mis à jour, 40 et 22)
(5, 19, 25, 4, 3, 'SF'),  -- 8. Kuai, Man (V) vs Kihara, Miyuu (IDs mis à jour, 19 et 25)
(6, 11, 40, 4, 1, 'SH'),  -- 9. Harimoto, Tomokazu (V) vs Liang, Jingkun (IDs mis à jour, 11 et 40)
(6, 33, 48, 4, 3, 'SF'),  -- 10. Wang, Manyu (V) vs Chen, Meng (IDs mis à jour, 33 et 48)
(7, 36, 37, 3, 1, 'SH'),  -- 11. Xiang, Peng (V) vs Xu, Yingbin (IDs mis à jour, 36 et 37)
(7, 28, 8, 3, 0, 'SF'),   -- 12. Shi, Xunyao (V) vs Chitale, Diya (IDs mis à jour, 28 et 8)
(8, 9, 42, 3, 1, 'SH'),   -- 13. Lebrun, Felix (V) vs Gauzy, Simon (IDs mis à jour, 9 et 42)
(8, 53, 52, 3, 2, 'SF'),  -- 14. Yuan, Jia Nan (V) vs Pavade, Prithika (IDs mis à jour, 53 et 52)
(9, 3, 41, 3, 2, 'SH'),   -- 15. Duda, Benedikt (V) vs Lebrun, Alexis (IDs mis à jour, 3 et 41)
(9, 19, 12, 3, 1, 'SF'),  -- 16. Kuai, Man (V) vs Hayata, Hina (IDs mis à jour, 19 et 12)
(10, 32, 43, 4, 3, 'SH'), -- 17. Wang, Chuqin (V) vs Lin, Yun-Ju (IDs mis à jour, 32 et 43)
(10, 30, 33, 4, 0, 'SF'), -- 18. Sun, Yingsha (V) vs Wang, Manyu (IDs mis à jour, 30 et 33)
(11, 17, 31, 4, 2, 'SH'), -- 19. Calderano, Hugo (V) vs Moregard, Truls (IDs mis à jour, 17 et 31)
(11, 56, 55, 4, 3, 'SF'), -- 20. Diaz, Adriana (V) vs Takahashi, Bruna (IDs mis à jour, 56 et 55)
(12, 11, 32, 4, 2, 'SH'), -- 21. Harimoto, Tomokazu (V) vs Wang, Chuqin (IDs mis à jour, 11 et 32)
(12, 49, 30, 4, 2, 'SF'), -- 22. Chen, Xingtong (V) vs Sun, Yingsha (IDs mis à jour, 49 et 30)
(13, 39, 40, 4, 1, 'SH'), -- 23. Fan, Zhendong (V) vs Liang, Jingkun (IDs mis à jour, 39 et 40)
(13, 30, 35, 4, 2, 'SF'), -- 24. Sun, Yingsha (V) vs Wang, Yidi (IDs mis à jour, 30 et 35)
(14, 29, 7, 4, 3, 'SH'),  -- 25. Matsushima, Sora (V) vs Dang, Qiu (IDs mis à jour, 29 et 7)
(14, 12, 24, 4, 3, 'SF'), -- 26. Hayata, Hina (V) vs Harimoto, Miwa (IDs mis à jour, 12 et 24)
(15, 31, 29, 4, 0, 'SH'), -- 27. Moregard, Truls (V) vs Matsushima, Sora (IDs mis à jour, 31 et 29)
(15, 35, 54, 4, 3, 'SF'); -- 28. Wang, Yidi (V) vs Winter, Sabine (IDs mis à jour, 35 et 54)

---
-- 4. Insertion des Matchs Doubles (IdMatch auto-incrémenté)
INSERT INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, ScoreEquipeA, ScoreEquipeB, MatchCategorie) VALUES
(1, 32, 40, 36, 37, 3, 1, 'DH'),  -- Match ID 1
(1, 33, 48, 35, 58, 3, 2, 'DF'),  -- Match ID 2
(1, 32, 30, 43, 50, 3, 0, 'DM'),  -- Match ID 3
(2, 45, 7, 3, 46, 3, 0, 'DH'),    -- Match ID 4
(2, 51, 24, 12, 25, 3, 1, 'DF'),  -- Match ID 5
(2, 11, 60, 59, 50, 3, 2, 'DM'),  -- Match ID 6
(5, 36, 37, 47, 57, 3, 2, 'DH'),  -- Match ID 7
(5, 49, 61, 19, 28, 3, 1, 'DF'),  -- Match ID 8
(5, 40, 25, 37, 38, 3, 0, 'DM'),  -- Match ID 9
(7, 36, 37, 26, 47, 3, 1, 'DH'),  -- Match ID 10
(7, 28, 61, 15, 16, 3, 2, 'DF'),  -- Match ID 11
(7, 43, 58, 37, 38, 3, 1, 'DM'),  -- Match ID 12
(8, 9, 41, 42, 63, 3, 1, 'DH'),   -- Match ID 13
(8, 52, 53, 54, 64, 3, 0, 'DF'),  -- Match ID 14
(8, 9, 52, 41, 53, 3, 2, 'DM'),   -- Match ID 15
(9, 3, 45, 31, 18, 3, 1, 'DH'),   -- Match ID 16
(9, 12, 24, 33, 49, 3, 2, 'DF'),  -- Match ID 17
(9, 7, 54, 45, 61, 3, 0, 'DM'),   -- Match ID 18
(10, 32, 40, 43, 17, 3, 0, 'DH'), -- Match ID 19
(10, 33, 48, 49, 58, 3, 1, 'DF'), -- Match ID 20
(10, 32, 30, 40, 25, 3, 1, 'DM'), -- Match ID 21
(11, 17, 41, 42, 46, 3, 1, 'DH'), -- Match ID 22
(11, 55, 56, 8, 23, 3, 0, 'DF'),  -- Match ID 23
(11, 17, 55, 31, 54, 3, 2, 'DM'); -- Match ID 24

---
-- 5. Insertion des Scores Détaillés Match Simple
-
INSERT INTO P17_Score_MatchSimple (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(1, 11, 9, 9, 11, 11, 7, 10, 12, 11, 8, 9, 11, 11, 9, 4, 3), -- Set 4 (12) ne respecte pas <= 11
(2, 11, 8, 11, 6, 8, 11, 11, 5, 11, 7, NULL, NULL, NULL, NULL, 4, 1),
(3, 11, 7, 11, 8, 9, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(4, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(5, 11, 7, 8, 11, 11, 9, 12, 10, 8, 11, 11, 5, NULL, NULL, 4, 2), -- Set 4 (12) ne respecte pas <= 11
(6, 11, 9, 11, 6, 11, 5, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(7, 11, 8, 11, 7, 11, 9, 7, 11, 11, 6, NULL, NULL, NULL, NULL, 4, 1),
(8, 12, 10, 8, 11, 11, 7, 9, 11, 11, 9, 9, 11, 11, 7, 4, 3), -- Set 1 (12) ne respecte pas <= 11
(9, 11, 9, 11, 6, 11, 5, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(10, 9, 11, 11, 7, 11, 9, 11, 5, 8, 11, 10, 12, 11, 8, 4, 3), -- Set 6 (12) ne respecte pas <= 11
(11, 11, 6, 11, 9, 7, 11, 11, 8, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(12, 11, 5, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(13, 11, 9, 8, 11, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(14, 11, 9, 9, 11, 11, 8, 7, 11, 11, 9, NULL, NULL, NULL, NULL, 3, 2),
(15, 11, 9, 11, 7, 8, 11, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(16, 11, 9, 11, 6, 8, 11, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(17, 11, 9, 10, 12, 11, 8, 11, 5, 9, 11, 11, 13, 11, 9, 4, 3), -- Set 2 (12), Set 6 (13) ne respectent pas <= 11
(18, 11, 8, 11, 7, 11, 6, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 4, 0),
(19, 11, 9, 11, 6, 9, 11, 11, 7, 9, 11, 11, 8, NULL, NULL, 4, 2),
(20, 11, 9, 8, 11, 11, 7, 9, 11, 12, 10, 8, 11, 11, 9, 4, 3), -- Set 5 (12) ne respecte pas <= 11
(21, 11, 9, 11, 5, 11, 8, 9, 11, 13, 11, 11, 4, NULL, NULL, 4, 2), -- Set 5 (13) ne respecte pas <= 11
(22, 6, 11, 11, 8, 11, 3, 11, 5, 6, 11, 11, 5, NULL, NULL, 4, 2),
(23, 11, 9, 11, 7, 9, 11, 11, 6, 11, 8, NULL, NULL, NULL, NULL, 4, 1),
(24, 11, 7, 8, 11, 11, 9, 11, 6, 9, 11, 11, 5, NULL, NULL, 4, 2),
(25, 11, 8, 15, 13, 11, 13, 18, 16, 11, 9, 9, 11, 11, 9, 4, 3), -- Sets 2, 3, 4 (15, 13, 18, 16) ne respectent pas <= 11
(26, 11, 4, 11, 8, 4, 11, 6, 11, 11, 6, 9, 11, 11, 9, 4, 3),
(27, 11, 9, 11, 8, 11, 7, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 4, 0),
(28, 8, 11, 10, 12, 11, 5, 11, 4, 6, 11, 12, 10, 11, 9, 4, 3); -- Set 2 (12), Set 6 (12) ne respectent pas <= 11

---
-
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
(10, 11, 7, 10, 12, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1), -- Set 2 (12) ne respecte pas <= 11
(11, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(12, 11, 9, 11, 6, 7, 11, 11, 8, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(13, 11, 8, 9, 11, 11, 7, 11, 9, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(14, 11, 6, 11, 8, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(15, 9, 11, 11, 9, 11, 7, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2),
(16, 11, 9, 11, 7, 8, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(17, 11, 8, 9, 11, 11, 6, 10, 12, 11, 9, NULL, NULL, NULL, NULL, 3, 2), -- Set 4 (12) ne respecte pas <= 11
(18, 11, 7, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(19, 11, 9, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(20, 11, 8, 11, 6, 9, 11, 11, 7, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(21, 11, 7, 11, 8, 8, 11, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(22, 11, 7, 9, 11, 11, 8, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(23, 11, 9, 11, 7, 11, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0),
(24, 9, 11, 11, 8, 11, 7, 7, 11, 11, 8, NULL, NULL, NULL, NULL, 3, 2);