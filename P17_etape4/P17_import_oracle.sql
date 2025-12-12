
/*----------------CREATION--------------------**/



---------------------- TABLE JOUEUR ----------------------
CREATE TABLE P17_JOUEUR (
    IdJoueur NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Jnom VARCHAR2(50) NOT NULL,
    Jprenom VARCHAR2(50) NOT NULL,
    Jpays VARCHAR2(50) NOT NULL,
    Jcategorie VARCHAR2(5) NOT NULL
        CHECK (Jcategorie IN ('SF','SH','DH','DF'))
);

---------------------- TABLE TOURNOI ----------------------
CREATE TABLE P17_TOURNOI (
    IdTournoi NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Tnom VARCHAR2(30) NOT NULL,
    Tlieu VARCHAR2(50) NOT NULL,
    Tville VARCHAR2(50) NOT NULL,
    Tpays VARCHAR2(50) NOT NULL,
    DateDebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

---------------------- TABLE MATCH SIMPLE ----------------------
CREATE TABLE P17_MATCHSIMPLE (
    IdMatch NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    IdTournoi NUMBER NOT NULL,
    IdJ1 NUMBER NOT NULL,
    IdJ2 NUMBER NOT NULL,
    ScoreJ1 NUMBER NOT NULL,
    ScoreJ2 NUMBER NOT NULL,
    MatchCategorie VARCHAR2(10) NOT NULL,

    CONSTRAINT fk_ms_tournoi FOREIGN KEY (IdTournoi)
        REFERENCES P17_TOURNOI(IdTournoi) ON DELETE CASCADE,

    CONSTRAINT fk_ms_j1 FOREIGN KEY (IdJ1)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE,

    CONSTRAINT fk_ms_j2 FOREIGN KEY (IdJ2)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE
);

---------------------- TABLE MATCH DOUBLE ----------------------
CREATE TABLE P17_MATCHDOUBLE (
    IdMatch NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    IdTournoi NUMBER NOT NULL,
    IdJoueurA1 NUMBER NOT NULL,
    IdJoueurA2 NUMBER NOT NULL,
    IdJoueurB1 NUMBER NOT NULL,
    IdJoueurB2 NUMBER NOT NULL,
    ScoreEquipeA NUMBER NOT NULL,
    ScoreEquipeB NUMBER NOT NULL,
    MatchCategorie VARCHAR2(10) NOT NULL,

    CONSTRAINT fk_md_tournoi FOREIGN KEY (IdTournoi)
        REFERENCES P17_TOURNOI(IdTournoi) ON DELETE CASCADE,

    CONSTRAINT fk_md_a1 FOREIGN KEY (IdJoueurA1)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE,

    CONSTRAINT fk_md_a2 FOREIGN KEY (IdJoueurA2)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE,

    CONSTRAINT fk_md_b1 FOREIGN KEY (IdJoueurB1)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE,

    CONSTRAINT fk_md_b2 FOREIGN KEY (IdJoueurB2)
        REFERENCES P17_JOUEUR(IdJoueur) ON DELETE CASCADE
);

---------------------- TABLE SCORE MATCH SIMPLE ----------------------
CREATE TABLE P17_SCORE_MATCHSIMPLE (
    IdMatch NUMBER PRIMARY KEY,

    ScoreJ1Set1 NUMBER CHECK (ScoreJ1Set1 <= 11),
    ScoreJ2Set1 NUMBER CHECK (ScoreJ2Set1 <= 11),

    ScoreJ1Set2 NUMBER CHECK (ScoreJ1Set2 <= 11),
    ScoreJ2Set2 NUMBER CHECK (ScoreJ2Set2 <= 11),

    ScoreJ1Set3 NUMBER CHECK (ScoreJ1Set3 <= 11),
    ScoreJ2Set3 NUMBER CHECK (ScoreJ2Set3 <= 11),

    ScoreJ1Set4 NUMBER CHECK (ScoreJ1Set4 <= 11),
    ScoreJ2Set4 NUMBER CHECK (ScoreJ2Set4 <= 11),

    ScoreJ1Set5 NUMBER CHECK (ScoreJ1Set5 <= 11),
    ScoreJ2Set5 NUMBER CHECK (ScoreJ2Set5 <= 11),

    ScoreJ1Set6 NUMBER CHECK (ScoreJ1Set6 <= 11),
    ScoreJ2Set6 NUMBER CHECK (ScoreJ2Set6 <= 11),

    ScoreJ1Set7 NUMBER CHECK (ScoreJ1Set7 <= 11),
    ScoreJ2Set7 NUMBER CHECK (ScoreJ2Set7 <= 11),

    ScoreFinalJ1 NUMBER NOT NULL,
    ScoreFinalJ2 NUMBER NOT NULL,

    CONSTRAINT fk_sms FOREIGN KEY (IdMatch)
        REFERENCES P17_MATCHSIMPLE(IdMatch) ON DELETE CASCADE
);

---------------------- TABLE SCORE MATCH DOUBLE ----------------------
CREATE TABLE P17_SCORE_MATCHDOUBLE (
    IdMatch NUMBER PRIMARY KEY,

    ScoreEquipeASet1 NUMBER CHECK (ScoreEquipeASet1 <= 11),
    ScoreEquipeBSet1 NUMBER CHECK (ScoreEquipeBSet1 <= 11),

    ScoreEquipeASet2 NUMBER CHECK (ScoreEquipeASet2 <= 11),
    ScoreEquipeBSet2 NUMBER CHECK (ScoreEquipeBSet2 <= 11),

    ScoreEquipeASet3 NUMBER CHECK (ScoreEquipeASet3 <= 11),
    ScoreEquipeBSet3 NUMBER CHECK (ScoreEquipeBSet3 <= 11),

    ScoreEquipeASet4 NUMBER CHECK (ScoreEquipeASet4 <= 11),
    ScoreEquipeBSet4 NUMBER CHECK (ScoreEquipeBSet4 <= 11),

    ScoreEquipeASet5 NUMBER CHECK (ScoreEquipeASet5 <= 11),
    ScoreEquipeBSet5 NUMBER CHECK (ScoreEquipeBSet5 <= 11),

    ScoreEquipeASet6 NUMBER CHECK (ScoreEquipeASet6 <= 11),
    ScoreEquipeBSet6 NUMBER CHECK (ScoreEquipeBSet6 <= 11),

    ScoreEquipeASet7 NUMBER CHECK (ScoreEquipeASet7 <= 11),
    ScoreEquipeBSet7 NUMBER CHECK (ScoreEquipeBSet7 <= 11),

    ScoreFinalEquipeA NUMBER NOT NULL,
    ScoreFinalEquipeB NUMBER NOT NULL,

    CONSTRAINT fk_smd FOREIGN KEY (IdMatch)
        REFERENCES P17_MATCHDOUBLE(IdMatch) ON DELETE CASCADE
);



/**--------------------ALIMENTATION-------------------------**/



-- 1. Insertion des Joueurs (IdJoueur auto-incrémenté)
-- NOTE: La colonne Jsexe a été convertie en Jcategorie ('SH' pour homme, 'SF' pour femme)
INSERT ALL
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Andre', 'Bertelsmeier', 'Allemagne', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jae-hyun', 'An', 'Corée du Sud', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Benedikt', 'Duda', 'Allemagne', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Chan', 'Baldwin', 'États-Unis', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yi', 'Chen', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Christina', 'Kallberg', 'Suède', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Qiu', 'Dang', 'Allemagne', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Diya', 'Chitale', 'Inde', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Felix', 'Lebrun', 'France', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yi-Hsin', 'Feng', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Tomokazu', 'Harimoto', 'Japon', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Hina', 'Hayata', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Youzheng', 'HUANG', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Hiroto', 'SHINOZUKA', 'Japon', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Hitomi', 'Satō', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Honoka', 'Hashimoto', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Hugo', 'Calderano', 'Brésil', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Kristian', 'Karlsson', 'Suède', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Man', 'Kuai', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Guan-Hong', 'Kuo', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jong-hoon', 'Lim', 'Corée du Sud', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Shidong', 'Lin', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Manush', 'Shah', 'Inde', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Miwa', 'Harimoto', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Miyuu', 'Kihara', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jun-sung', 'Oh', 'Corée du Sud', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Satoshi', 'Aida', 'Japon', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Xunyao', 'Shi', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Sora', 'Matsushima', 'Japon', 'SH') -- Note: Matsushima (M) joue en simple homme (SH) dans le dataset
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yingsha', 'Sun', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Truls', 'Moregard', 'Suède', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Chuqin', 'Wang', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Manyu', 'Wang', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yidi', 'Wang', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Chun Ting', 'Wong', 'Hong Kong', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Peng', 'Xiang', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yingbin', 'Xu', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yuling', 'Zhu', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Zhendong', 'Fan', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jingkun', 'Liang', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Alexis', 'Lebrun', 'France', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Simon', 'Gauzy', 'France', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yun-Ju', 'Lin', 'Taipei Chinois', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Darko', 'Jorgic', 'Slovénie', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Patrick', 'Franziska', 'Allemagne', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Anders', 'Lind', 'Danemark', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Shunsuke', 'Togami', 'Japon', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Meng', 'Chen', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Xingtong', 'Chen', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Yubin', 'Shin', 'Corée du Sud', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Mima', 'Ito', 'Japon', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Prithika', 'Pavade', 'France', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jia Nan', 'Yuan', 'France', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Sabine', 'Winter', 'Allemagne', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Bruna', 'Takahashi', 'Brésil', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Adriana', 'Diaz', 'Porto Rico', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Cheonhui', 'Joo', 'Corée du Sud', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Dingshuo', 'Liu', 'Chine', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Tianyi', 'Qian', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Ke', 'Chen', 'Chine', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Daeseong', 'Cho', 'Corée du Sud', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Jihee', 'Jeon', 'Corée du Sud', 'SF')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Maciej', 'Kubik', 'Pologne', 'SH')
INTO P17_Joueur (Jprenom, Jnom, Jpays, Jcategorie) VALUES ('Abe', 'Wang', 'Japon', 'SF')
SELECT 1 FROM DUAL;

COMMIT;

-- 2. Insertion des Tournois (IdTournoi auto-incrémenté)
-- Format de date: TO_DATE('YYYY-MM-DD', 'YYYY-MM-DD')
INSERT ALL
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Star Contender Doha 2025', 'Doha', 'Qatar', TO_DATE('2025-01-06', 'YYYY-MM-DD'), TO_DATE('2025-01-11', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Contender Muscat 2025', 'Muscat', 'Oman', TO_DATE('2025-01-11', 'YYYY-MM-DD'), TO_DATE('2025-01-17', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Contender San Francisco 2025 – Youth', 'San Francisco', 'USA', TO_DATE('2025-01-02', 'YYYY-MM-DD'), TO_DATE('2025-01-05', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Chongqing 2025', 'Chongqing', 'Chine', TO_DATE('2025-03-11', 'YYYY-MM-DD'), TO_DATE('2025-03-16', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Star Contender Chennai 2025', 'Chennai', 'Inde', TO_DATE('2025-03-25', 'YYYY-MM-DD'), TO_DATE('2025-03-30', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Incheon 2025', 'Incheon', 'Corée du Sud', TO_DATE('2025-04-01', 'YYYY-MM-DD'), TO_DATE('2025-04-06', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Contender Taiyuan 2025', 'Taiyuan', 'Chine', TO_DATE('2025-04-08', 'YYYY-MM-DD'), TO_DATE('2025-04-13', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Contender Tunis 2025', 'Tunis', 'Tunisie', TO_DATE('2025-04-22', 'YYYY-MM-DD'), TO_DATE('2025-04-27', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Contender Zagreb 2025', 'Zagreb', 'Croatie', TO_DATE('2025-06-24', 'YYYY-MM-DD'), TO_DATE('2025-06-29', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Star Contender Ljubljana 2025', 'Ljubljana', 'Slovénie', TO_DATE('2025-06-17', 'YYYY-MM-DD'), TO_DATE('2025-06-22', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Star Contender Foz do Iguaçu 2025', 'Foz do Iguaçu', 'Brésil', TO_DATE('2025-07-29', 'YYYY-MM-DD'), TO_DATE('2025-08-03', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Yokohama 2025', 'Yokohama', 'Japon', TO_DATE('2025-08-07', 'YYYY-MM-DD'), TO_DATE('2025-08-11', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Macao 2025', 'Macao', 'Chine', TO_DATE('2025-09-09', 'YYYY-MM-DD'), TO_DATE('2025-09-14', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Frankfurt 2025', 'Frankfurt', 'Allemagne', TO_DATE('2025-11-04', 'YYYY-MM-DD'), TO_DATE('2025-11-09', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Champions Montpellier 2025', 'Montpellier', 'France', TO_DATE('2025-10-28', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'))
INTO P17_TOURNOI(TNom, Tville, Tpays, DateDebut, DateFin) VALUES ('WTT Star Contender Muscat 2025', 'Muscat', 'Oman', TO_DATE('2025-11-17', 'YYYY-MM-DD'), TO_DATE('2025-11-22', 'YYYY-MM-DD'))
SELECT 1 FROM DUAL;

COMMIT;

-- 3. Insertion des Matchs Simples (IdMatch auto-incrémenté)
INSERT ALL
-- WTT Star Contender Doha 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (1, 52, 26, 4, 3, 'SH') -- Lin, Yun-Ju (V) vs Calderano, Hugo (Match ID 1)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (1, 43, 59, 4, 1, 'SF') -- Wang, Yidi (V) vs Shin, Yubin (Match ID 2)
-- WTT Contender Muscat 2025
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (2, 50, 53, 3, 1, 'SH') -- Lebrun, Alexis (V) vs Jorgic, Darko (Match ID 3)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (2, 28, 58, 3, 2, 'SF') -- Kuai, Man (V) vs Chen, Xingtong (Match ID 4)
-- WTT Champions Chongqing 2025
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (4, 41, 48, 4, 2, 'SH') -- Wang, Chuqin (V) vs Fan, Zhendong (Match ID 5)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (4, 39, 42, 4, 1, 'SF') -- Sun, Yingsha (V) vs Wang, Manyu (Match ID 6)
-- WTT Star Contender Chennai 2025
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (5, 49, 31, 4, 1, 'SH') -- Liang, Jingkun (V) vs Lin, Shidong (Match ID 7)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (5, 28, 34, 4, 3, 'SF') -- Kuai, Man (V) vs Kihara, Miyuu (Match ID 8)
-- WTT Champions Incheon 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (6, 20, 49, 4, 1, 'SH') -- Harimoto, Tomokazu (V) vs Liang, Jingkun (Match ID 9)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (6, 42, 57, 4, 3, 'SF') -- Wang, Manyu (V) vs Chen, Meng (Match ID 10)
-- WTT Contender Taiyuan 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (7, 45, 46, 3, 1, 'SH') -- Xiang, Peng (V) vs Xu, Yingbin (Match ID 11)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (7, 37, 17, 3, 0, 'SF') -- Shi, Xunyao (V) vs Chitale, Diya (Match ID 12)
-- WTT Contender Tunis 2025 (IdTournoi: 8)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (8, 18, 51, 3, 1, 'SH') -- Lebrun, Felix (V) vs Gauzy, Simon (Match ID 13)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (8, 62, 61, 3, 2, 'SF') -- Yuan, Jia Nan (V) vs Pavade, Prithika (Match ID 14)
-- WTT Contender Zagreb 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (9, 12, 50, 3, 2, 'SH') -- Duda, Benedikt (V) vs Lebrun, Alexis (Match ID 15)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (9, 28, 21, 3, 1, 'SF') -- Kuai, Man (V) vs Hayata, Hina (Match ID 16)
-- WTT Star Contender Ljubljana 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (10, 41, 52, 4, 3, 'SH') -- Wang, Chuqin (V) vs Lin, Yun-Ju (Match ID 17)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (10, 39, 42, 4, 0, 'SF') -- Sun, Yingsha (V) vs Wang, Manyu (Match ID 18)
-- WTT Star Contender Fozo Iguaçu 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (11, 26, 40, 4, 2, 'SH') -- Calderano, Hugo (V) vs Moregard, Truls (Match ID 19)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (11, 65, 64, 4, 3, 'SF') -- Diaz, Adriana (V) vs Takahashi, Bruna (Match ID 20)
-- WTT Champions Yokohama 2025
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (12, 20, 41, 4, 2, 'SH') -- Harimoto, Tomokazu (V) vs Wang, Chuqin (Match ID 21)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (12, 58, 39, 4, 2, 'SF') -- Chen, Xingtong (V) vs Sun, Yingsha (Match ID 22)
-- WTT Champions Macao 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (13, 48, 49, 4, 1, 'SH') -- Fan, Zhendong (V) vs Liang, Jingkun (Match ID 23)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (13, 39, 43, 4, 2, 'SF') -- Sun, Yingsha (V) vs Wang, Yidi (Match ID 24)
-- WTT Champions Frankfurt 2025 
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (14, 38, 16, 4, 3, 'SH') -- Matsushima, Sora (V) vs Dang, Qiu (Match ID 25)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (14, 21, 33, 4, 3, 'SF') -- Hayata, Hina (V) vs Harimoto, Miwa (Match ID 26)
-- WTT Champions Montpellier 2025
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (15, 40, 38, 4, 0, 'SH') -- Moregard, Truls (V) vs Matsushima, Sora (Match ID 27)
INTO P17_MatchSimple (IdTournoi, IdJ1, IdJ2, scoreJ1, scoreJ2, MatchCategorie) VALUES (15, 43, 63, 4, 3, 'SF') -- Wang, Yidi (V) vs Winter, Sabine (Match ID 28)
SELECT 1 FROM DUAL;

COMMIT;

-- 4. Insertion des Matchs Doubles (IdMatch auto-incrémenté)
INSERT ALL
-- WTT Star Contender Doha 2025 (Tournoi 1)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (1, 41, 49, 45, 46, 3, 1, 'DH') -- Match ID 1
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (1, 42, 57, 43, 68, 3, 2, 'DF') -- Match ID 2
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (1, 41, 39, 52, 59, 3, 0, 'DM') -- Match ID 3
-- WTT Contender Muscat 2025 (Tournoi 2)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (2, 54, 16, 12, 55, 3, 0, 'DH') -- Match ID 4
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (2, 60, 33, 21, 34, 3, 1, 'DF') -- Match ID 5
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (2, 11, 71, 70, 59, 3, 2, 'DM') -- Match ID 6
-- WTT Star Contender Chennai 2025 (Tournoi 5)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (5, 45, 46, 56, 67, 3, 2, 'DH') -- Match ID 7
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (5, 58, 69, 28, 37, 3, 1, 'DF') -- Match ID 8
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (5, 49, 34, 46, 47, 3, 0, 'DM') -- Match ID 9
-- WTT Contender Taiyuan 2025 (Tournoi 7)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (7, 45, 46, 23, 56, 3, 1, 'DH') -- Match ID 10
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (7, 37, 69, 24, 25, 3, 2, 'DF') -- Match ID 11
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (7, 52, 68, 46, 47, 3, 1, 'DM') -- Match ID 12
-- WTT Contender Tunis 2025 (Tournoi 8)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (8, 18, 50, 51, 72, 3, 1, 'DH') -- Match ID 13
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (8, 61, 62, 63, 73, 3, 0, 'DF') -- Match ID 14
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (8, 18, 61, 50, 62, 3, 2, 'DM') -- Match ID 15
-- WTT Contender Zagreb 2025 (Tournoi 9)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (9, 12, 54, 40, 27, 3, 1, 'DH') -- Match ID 16
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (9, 21, 33, 42, 58, 3, 2, 'DF') -- Match ID 17
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (9, 16, 63, 54, 69, 3, 0, 'DM') -- Match ID 18
-- WTT Star Contender Ljubljana 2025 (Tournoi 10)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (10, 41, 49, 52, 26, 3, 0, 'DH') -- Match ID 19
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (10, 42, 57, 58, 68, 3, 1, 'DF') -- Match ID 20
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (10, 41, 39, 49, 34, 3, 1, 'DM') -- Match ID 21
-- WTT Star Contender Foz do Iguaçu 2025 (Tournoi 11)
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (11, 26, 50, 51, 55, 3, 1, 'DH') -- Match ID 22
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (11, 64, 65, 17, 32, 3, 0, 'DF') -- Match ID 23
INTO P17_MatchDouble (IdTournoi, IdJoueurA1, IdJoueurA2, IdJoueurB1, IdJoueurB2, scoreEquipeA, scoreEquipeB, MatchCategorie) VALUES (11, 26, 64, 40, 63, 3, 2, 'DM') -- Match ID 24
SELECT 1 FROM DUAL;

COMMIT;

-- 5. Insertion des Scores Détaillés Match Simple
-- Les colonnes de sets non joués sont omises (NULL par défaut).
INSERT ALL
-- Match ID 1: Lin (4) vs Calderano (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(1, 11, 9, 9, 11, 11, 7, 10, 12, 11, 8, 9, 11, 11, 9, 4, 3)
-- Match ID 2: Wang Yidi (4) vs Shin (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(2, 11, 8, 11, 6, 8, 11, 11, 5, 11, 7, 4, 1)
-- Match ID 3: Lebrun A (3) vs Jorgic (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(3, 11, 7, 11, 8, 9, 11, 11, 6, 3, 1)
-- Match ID 4: Kuai (3) vs Chen X (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(4, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, 3, 2)
-- Match ID 5: Wang C (4) vs Fan (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreFinalJ1, ScoreFinalJ2) VALUES
(5, 11, 7, 8, 11, 11, 9, 12, 10, 8, 11, 11, 5, 4, 2)
-- Match ID 6: Sun (4) vs Wang M (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(6, 11, 9, 11, 6, 11, 5, 9, 11, 11, 8, 4, 1)
-- Match ID 7: Liang (4) vs Lin Sh (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(7, 11, 8, 11, 7, 11, 9, 7, 11, 11, 6, 4, 1)
-- Match ID 8: Kuai (4) vs Kihara (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(8, 12, 10, 8, 11, 11, 7, 9, 11, 11, 9, 9, 11, 11, 7, 4, 3)
-- Match ID 9: Harimoto T (4) vs Liang (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(9, 11, 9, 11, 6, 11, 5, 7, 11, 11, 8, 4, 1)
-- Match ID 10: Wang M (4) vs Chen M (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(10, 9, 11, 11, 7, 11, 9, 11, 5, 8, 11, 10, 12, 11, 8, 4, 3)
-- Match ID 11: Xiang (3) vs Xu (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(11, 11, 6, 11, 9, 7, 11, 11, 8, 3, 1)
-- Match ID 12: Shi (3) vs Chitale (0)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreFinalJ1, ScoreFinalJ2) VALUES
(12, 11, 5, 11, 7, 11, 6, 3, 0)
-- Match ID 13: Lebrun F (3) vs Gauzy (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(13, 11, 9, 8, 11, 11, 7, 11, 6, 3, 1)
-- Match ID 14: Yuan (3) vs Pavade (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(14, 11, 9, 9, 11, 11, 8, 7, 11, 11, 9, 3, 2)
-- Match ID 15: Duda (3) vs Lebrun A (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(15, 11, 9, 11, 7, 8, 11, 7, 11, 11, 8, 3, 2)
-- Match ID 16: Kuai (3) vs Hayata (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(16, 11, 9, 11, 6, 8, 11, 11, 7, 3, 1)
-- Match ID 17: Wang C (4) vs Lin YJ (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(17, 11, 9, 10, 12, 11, 8, 11, 5, 9, 11, 11, 13, 11, 9, 4, 3)
-- Match ID 18: Sun (4) vs Wang M (0)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(18, 11, 8, 11, 7, 11, 6, 11, 9, 4, 0)
-- Match ID 19: Calderano (4) vs Moregard (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreFinalJ1, ScoreFinalJ2) VALUES
(19, 11, 9, 11, 6, 9, 11, 11, 7, 9, 11, 11, 8, 4, 2)
-- Match ID 20: Diaz (4) vs Takahashi (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(20, 11, 9, 8, 11, 11, 7, 9, 11, 12, 10, 8, 11, 11, 9, 4, 3)
-- Match ID 21: Harimoto T (4) vs Wang C (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreFinalJ1, ScoreFinalJ2) VALUES
(21, 11, 9, 11, 5, 11, 8, 9, 11, 13, 11, 11, 4, 4, 2)
-- Match ID 22: Chen X (4) vs Sun (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreFinalJ1, ScoreFinalJ2) VALUES
(22, 6, 11, 11, 8, 11, 3, 11, 5, 6, 11, 11, 5, 4, 2)
-- Match ID 23: Fan (4) vs Liang (1)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreFinalJ1, ScoreFinalJ2) VALUES
(23, 11, 9, 11, 7, 9, 11, 11, 6, 11, 8, 4, 1)
-- Match ID 24: Sun (4) vs Wang Y (2)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreFinalJ1, ScoreFinalJ2) VALUES
(24, 11, 7, 8, 11, 11, 9, 11, 6, 9, 11, 11, 5, 4, 2)
-- Match ID 25: Matsushima (4) vs Dang (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(25, 11, 8, 15, 13, 11, 13, 18, 16, 11, 9, 9, 11, 11, 9, 4, 3)
-- Match ID 26: Hayata (4) vs Harimoto M (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(26, 11, 4, 11, 8, 4, 11, 6, 11, 11, 6, 9, 11, 11, 9, 4, 3)
-- Match ID 27: Moregard (4) vs Matsushima (0)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreFinalJ1, ScoreFinalJ2) VALUES
(27, 11, 9, 11, 8, 11, 7, 11, 9, 4, 0)
-- Match ID 28: Wang Y (4) vs Winter (3)
INTO P17_SCORE_MATCHSIMPLE (IdMatch, ScoreJ1Set1, ScoreJ2Set1, ScoreJ1Set2, ScoreJ2Set2, ScoreJ1Set3, ScoreJ2Set3, ScoreJ1Set4, ScoreJ2Set4, ScoreJ1Set5, ScoreJ2Set5, ScoreJ1Set6, ScoreJ2Set6, ScoreJ1Set7, ScoreJ2Set7, ScoreFinalJ1, ScoreFinalJ2) VALUES
(28, 8, 11, 10, 12, 11, 5, 11, 4, 6, 11, 12, 10, 11, 9, 4, 3)
SELECT 1 FROM DUAL;

COMMIT;

-- 6. Insertion des Scores Détaillés Match Double
-- NOTE: IdMatchDouble renommé en IdMatch pour respecter la FK du schéma
INSERT ALL
-- Match ID 1: Doha DH (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(1, 11, 7, 9, 11, 11, 8, 11, 5, 3, 1)
-- Match ID 2: Doha DF (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(2, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, 3, 2)
-- Match ID 3: Doha DM (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(3, 11, 5, 11, 7, 11, 6, 3, 0)
-- Match ID 4: Muscat DH (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(4, 11, 8, 11, 6, 11, 9, 3, 0)
-- Match ID 5: Muscat DF (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(5, 11, 9, 8, 11, 11, 7, 11, 6, 3, 1)
-- Match ID 6: Muscat DM (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(6, 11, 9, 9, 11, 11, 7, 8, 11, 11, 9, 3, 2)
-- Match ID 7: Chennai DH (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(7, 11, 9, 11, 8, 8, 11, 9, 11, 11, 7, 3, 2)
-- Match ID 8: Chennai DF (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(8, 11, 7, 11, 8, 9, 11, 11, 6, 3, 1)
-- Match ID 9: Chennai DM (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(9, 11, 5, 11, 7, 11, 6, 3, 0)
-- Match ID 10: Taiyuan DH (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(10, 11, 7, 10, 12, 11, 8, 11, 6, 3, 1)
-- Match ID 11: Taiyuan DF (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(11, 11, 9, 7, 11, 11, 6, 9, 11, 11, 8, 3, 2)
-- Match ID 12: Taiyuan DM (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(12, 11, 9, 11, 6, 7, 11, 11, 8, 3, 1)
-- Match ID 13: Tunis DH (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(13, 11, 8, 9, 11, 11, 7, 11, 9, 3, 1)
-- Match ID 14: Tunis DF (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(14, 11, 6, 11, 8, 11, 7, 3, 0)
-- Match ID 15: Tunis DM (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(15, 9, 11, 11, 9, 11, 7, 7, 11, 11, 8, 3, 2)
-- Match ID 16: Zagreb DH (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(16, 11, 9, 11, 7, 8, 11, 11, 6, 3, 1)
-- Match ID 17: Zagreb DF (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(17, 11, 8, 9, 11, 11, 6, 10, 12, 11, 9, 3, 2)
-- Match ID 18: Zagreb DM (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(18, 11, 7, 11, 8, 11, 6, 3, 0)
-- Match ID 19: Ljubljana DH (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(19, 11, 9, 11, 7, 11, 6, 3, 0)
-- Match ID 20: Ljubljana DF (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(20, 11, 8, 11, 6, 9, 11, 11, 7, 3, 1)
-- Match ID 21: Ljubljana DM (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(21, 11, 7, 11, 8, 8, 11, 11, 6, 3, 1)
-- Match ID 22: Foz do Iguaçu DH (3-1)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(22, 11, 7, 9, 11, 11, 8, 11, 6, 3, 1)
-- Match ID 23: Foz do Iguaçu DF (3-0)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(23, 11, 9, 11, 7, 11, 6, 3, 0)
-- Match ID 24: Foz do Iguaçu DM (3-2)
INTO P17_SCORE_MATCHDOUBLE (IdMatch, ScoreEquipeASet1, ScoreEquipeBSet1, ScoreEquipeASet2, ScoreEquipeBSet2, ScoreEquipeASet3, ScoreEquipeBSet3, ScoreEquipeASet4, ScoreEquipeBSet4, ScoreEquipeASet5, ScoreEquipeBSet5, ScoreFinalEquipeA, ScoreFinalEquipeB) VALUES
(24, 9, 11, 11, 8, 11, 7, 7, 11, 11, 8, 3, 2)
SELECT 1 FROM DUAL;

COMMIT;





/**--------------------------------------VUES------------------------------------------**/


/** Cette vue affiche la liste des joueurs ayant participé a au moins un match dans un tournoi de catégorie Champions 
    Elle permet d'identifier rapidement les joueurs les plus compétitifs **/

CREATE OR REPLACE VIEW P17_Vue_Joueurs_Champions AS
SELECT 
    J.IdJoueur,
    J.Jnom,
    J.Jprenom,
    J.Jpays,
    J.Jcategorie,
    COUNT(DISTINCT M.IdTournoi) AS NombreTournoisChampions
FROM P17_JOUEUR J
JOIN P17_MATCHSIMPLE M ON J.IdJoueur = M.IdJ1 OR J.IdJoueur = M.IdJ2
JOIN P17_TOURNOI T ON M.IdTournoi = T.IdTournoi
WHERE T.Tnom LIKE '%Champions%'
GROUP BY J.IdJoueur, J.Jnom, J.Jprenom, J.Jpays, J.Jcategorie
ORDER BY NombreTournoisChampions DESC;


/** Liste tous les joueurs français avec leurs informations de base
    Utile pour les selectionneurs nationaux par exemple **/

CREATE OR REPLACE VIEW P17_Vue_Joueurs_Francais AS
SELECT 
    Jprenom AS "Prénom",
    Jnom AS "Nom",
    Jpays AS "Pays",
    Jcategorie AS "Catégorie"
FROM P17_JOUEUR
WHERE UPPER(Jpays) = 'FRANCE'
ORDER BY Jnom;


/** Affiche tous les matchs simples avec les noms des joueurs et le vainqueur
    Utile si on est interéssé seulement par les résultats des matchs simples **/

CREATE OR REPLACE VIEW P17_Vue_Matchs_Simples AS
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
FROM P17_MATCHSIMPLE MS
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_JOUEUR J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_JOUEUR J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC;


/** Vue supplémentaire : Résultats détaillés des matchs simples avec scores par set **/

CREATE OR REPLACE VIEW P17_Vue_Scores_Detailles AS
SELECT 
    MS.IdMatch,
    T.Tnom AS Tournoi,
    J1.Jprenom || ' ' || J1.Jnom AS Joueur1,
    J2.Jprenom || ' ' || J2.Jnom AS Joueur2,
    SMS.ScoreFinalJ1 || '-' || SMS.ScoreFinalJ2 AS Score_Final,
    SMS.ScoreJ1Set1 || '-' || SMS.ScoreJ2Set1 AS Set1,
    SMS.ScoreJ1Set2 || '-' || SMS.ScoreJ2Set2 AS Set2,
    SMS.ScoreJ1Set3 || '-' || SMS.ScoreJ2Set3 AS Set3,
    SMS.ScoreJ1Set4 || '-' || SMS.ScoreJ2Set4 AS Set4,
    SMS.ScoreJ1Set5 || '-' || SMS.ScoreJ2Set5 AS Set5,
    SMS.ScoreJ1Set6 || '-' || SMS.ScoreJ2Set6 AS Set6,
    SMS.ScoreJ1Set7 || '-' || SMS.ScoreJ2Set7 AS Set7
FROM P17_MATCHSIMPLE MS
JOIN P17_SCORE_MATCHSIMPLE SMS ON MS.IdMatch = SMS.IdMatch
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_JOUEUR J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_JOUEUR J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC, MS.IdMatch;




/**--------------------------------------PL/PGSQL------------------------------------------**/



-- Procédure pour ajouter un joueur
CREATE OR REPLACE PROCEDURE P17_AjouterJoueur(
    p_Jprenom IN VARCHAR2,
    p_Jnom IN VARCHAR2,
    p_Jpays IN VARCHAR2,
    p_Jcategorie IN VARCHAR2
)
IS
    v_new_id NUMBER;
    v_categorie_valid VARCHAR2(5);
BEGIN
    -- Validation des paramètres d'entrée
    IF p_Jprenom IS NULL OR LTRIM(p_Jprenom) = '' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Le prénom ne peut pas être vide');
    END IF;
    
    IF p_Jnom IS NULL OR LTRIM(p_Jnom) = '' THEN
        RAISE_APPLICATION_ERROR(-20002, 'Le nom ne peut pas être vide');
    END IF;
    
    -- Valider la catégorie
    v_categorie_valid := UPPER(p_Jcategorie);
    IF v_categorie_valid NOT IN ('SF', 'SH', 'DH', 'DF') THEN
        RAISE_APPLICATION_ERROR(-20003, 'La catégorie doit être SF, SH, DH ou DF');
    END IF;
    
    -- Insertion du joueur (IdJoueur est auto-incrémenté)
    INSERT INTO P17_JOUEUR (Jprenom, Jnom, Jpays, Jcategorie)
    VALUES (p_Jprenom, p_Jnom, p_Jpays, v_categorie_valid)
    RETURNING IdJoueur INTO v_new_id;
    
    DBMS_OUTPUT.PUT_LINE('Joueur ajouté avec succès: ' || p_Jprenom || ' ' || 
                         p_Jnom || ' (ID: ' || v_new_id || ')');
    
    COMMIT;
    
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erreur: ' || SQLERRM);
        RAISE;
END P17_AjouterJoueur;
/


-- Fonction qui compte les matchs d'un joueur
CREATE OR REPLACE FUNCTION P17_NombreMatchsJoueur(
    p_IdJoueur IN NUMBER
)
RETURN NUMBER
IS
    v_nombre NUMBER;
BEGIN
    -- Validation du paramètre
    IF p_IdJoueur IS NULL OR p_IdJoueur <= 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'L''ID joueur doit être un nombre positif');
    END IF;
    
    -- Vérifier si le joueur existe
    DECLARE
        v_exists NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_exists
        FROM P17_JOUEUR
        WHERE IdJoueur = p_IdJoueur;
        
        IF v_exists = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Avertissement: Joueur avec ID ' || p_IdJoueur || ' non trouvé');
            RETURN 0;
        END IF;
    END;
    
    -- Compter les matchs simples
    SELECT COUNT(*) INTO v_nombre
    FROM P17_MATCHSIMPLE
    WHERE IdJ1 = p_IdJoueur OR IdJ2 = p_IdJoueur;
    
    RETURN NVL(v_nombre, 0);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur dans P17_NombreMatchsJoueur: ' || SQLERRM);
        RETURN NULL;
END P17_NombreMatchsJoueur;
/


-- Fonction qui retourne les joueurs d'un pays (utilisant REF CURSOR)
CREATE OR REPLACE FUNCTION P17_JoueursParPays(
    p_Pays IN VARCHAR2
)
RETURN SYS_REFCURSOR
IS
    v_cursor SYS_REFCURSOR;
BEGIN
    -- Validation du paramètre
    IF p_Pays IS NULL OR LTRIM(p_Pays) = '' THEN
        RAISE_APPLICATION_ERROR(-20005, 'Le pays ne peut pas être vide');
    END IF;
    
    OPEN v_cursor FOR
    SELECT 
        IdJoueur AS Id,
        Jprenom || ' ' || Jnom AS NomComplet,
        Jcategorie AS Categorie
    FROM P17_JOUEUR
    WHERE UPPER(Jpays) = UPPER(p_Pays)
    ORDER BY Jnom;
    
    RETURN v_cursor;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Aucun joueur trouvé pour le pays: ' || p_Pays);
        OPEN v_cursor FOR SELECT NULL AS Id, NULL AS NomComplet, NULL AS Categorie FROM DUAL WHERE 1=0;
        RETURN v_cursor;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur dans P17_JoueursParPays: ' || SQLERRM);
        RAISE;
END P17_JoueursParPays;
/


-- Procédure qui affiche les joueurs d'un pays (sans curseur explicite)
CREATE OR REPLACE PROCEDURE P17_AfficherJoueursPays(
    p_Pays IN VARCHAR2
)
IS
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Joueurs du pays "' || p_Pays || '" :');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    
    FOR joueur IN (
        SELECT IdJoueur, Jprenom, Jnom, Jcategorie
        FROM P17_JOUEUR
        WHERE UPPER(Jpays) = UPPER(p_Pays)
        ORDER BY Jnom
    ) LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(v_count || '. ' || joueur.Jprenom || ' ' || 
                            joueur.Jnom || ' (ID: ' || joueur.IdJoueur || 
                            ', Catégorie: ' || joueur.Jcategorie || ')');
    END LOOP;
    
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Aucun joueur trouvé.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Total: ' || v_count || ' joueur(s)');
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur: ' || SQLERRM);
END P17_AfficherJoueursPays;
/


-- Trigger qui vérifie les scores (BEFORE INSERT OR UPDATE)
CREATE OR REPLACE TRIGGER P17_Trigger_Verif_Scores
BEFORE INSERT OR UPDATE ON P17_MATCHSIMPLE
FOR EACH ROW
DECLARE
    v_message VARCHAR2(200);
BEGIN
    -- Vérifier que le score n'est pas négatif
    IF :NEW.ScoreJ1 < 0 OR :NEW.ScoreJ2 < 0 THEN
        RAISE_APPLICATION_ERROR(-20006, 'Les scores ne peuvent pas être négatifs');
    END IF;
    
    -- Vérifier qu'un joueur ne joue pas contre lui-même
    IF :NEW.IdJ1 = :NEW.IdJ2 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Un joueur ne peut pas jouer contre lui-même');
    END IF;
    
    -- Vérifier la validité de la catégorie
    IF :NEW.MatchCategorie NOT IN ('SF', 'SH', 'DH', 'DF', 'DM') THEN
        RAISE_APPLICATION_ERROR(-20008, 'Catégorie de match invalide');
    END IF;
    
    v_message := 'Match validé : Joueur ' || :NEW.IdJ1 || ' vs Joueur ' || :NEW.IdJ2;
    DBMS_OUTPUT.PUT_LINE(v_message);
    
END P17_Trigger_Verif_Scores;
/


-- Trigger qui calcule et affiche le nombre de matchs (AFTER INSERT OR DELETE)
CREATE OR REPLACE TRIGGER P17_Trigger_Nombre_Matchs
AFTER INSERT OR DELETE ON P17_MATCHSIMPLE
DECLARE
    v_nb_matchs NUMBER;
    v_action VARCHAR2(10);
BEGIN
    -- Déterminer l'action
    IF INSERTING THEN
        v_action := 'ajouté';
    ELSIF DELETING THEN
        v_action := 'supprimé';
    ELSE
        v_action := 'modifié';
    END IF;
    
    -- Compter tous les matchs simples
    SELECT COUNT(*) INTO v_nb_matchs FROM P17_MATCHSIMPLE;
    
    -- Afficher l'information
    DBMS_OUTPUT.PUT_LINE('Un match a été ' || v_action || 
                        '. Il y a maintenant ' || v_nb_matchs || 
                        ' match(s) simple(s) dans la base');
    
END P17_Trigger_Nombre_Matchs;
/


-- Fonction supplémentaire : Statistiques d'un tournoi
CREATE OR REPLACE FUNCTION P17_StatistiquesTournoi(
    p_IdTournoi IN NUMBER
)
RETURN VARCHAR2
IS
    v_nombre_matchs NUMBER;
    v_nombre_joueurs NUMBER;
    v_resultat VARCHAR2(500);
BEGIN
    -- Compter les matchs du tournoi
    SELECT COUNT(*) INTO v_nombre_matchs
    FROM P17_MATCHSIMPLE
    WHERE IdTournoi = p_IdTournoi;
    
    -- Compter les joueurs distincts du tournoi
    SELECT COUNT(DISTINCT joueur_id) INTO v_nombre_joueurs
    FROM (
        SELECT IdJ1 AS joueur_id FROM P17_MATCHSIMPLE WHERE IdTournoi = p_IdTournoi
        UNION
        SELECT IdJ2 AS joueur_id FROM P17_MATCHSIMPLE WHERE IdTournoi = p_IdTournoi
    );
    
    v_resultat := 'Tournoi ID ' || p_IdTournoi || 
                  ' : ' || v_nombre_matchs || ' match(s), ' || 
                  v_nombre_joueurs || ' joueur(s) distinct(s)';
    
    RETURN v_resultat;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Tournoi non trouvé';
    WHEN OTHERS THEN
        RETURN 'Erreur: ' || SQLERRM;
END P17_StatistiquesTournoi;
/

