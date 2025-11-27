--------------------- TABLE JOUEUR ---------------------
CREATE TABLE P17_Joueur(
    IdJoueur INT AUTO_INCREMENT PRIMARY KEY,
    Jnom VARCHAR(50) NOT NULL,
    Jprenom VARCHAR(50) NOT NULL,
    Jpays VARCHAR(50) NOT NULL,
    Jcategorie ENUM('SF','SH','DH','DF') NOT NULL
);

--------------------- TABLE TOURNOI ---------------------
CREATE TABLE P17_Tournoi(
    IdTournoi INT AUTO_INCREMENT PRIMARY KEY,
    Tnom VARCHAR(50) NOT NULL,
    Tlieu VARCHAR(50) NOT NULL,
    Tville VARCHAR(50) NOT NULL,
    Tpays VARCHAR(50) NOT NULL,
    DateDebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

--------------------- TABLE MATCH SIMPLE ---------------------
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

--------------------- TABLE MATCH DOUBLE ---------------------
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

--------------------- TABLE SCORE MATCH SIMPLE ---------------------
CREATE TABLE P17_Score_MatchSimple(
    IdMatch INT PRIMARY KEY,

    ScoreJ1Set1 INT NOT NULL CHECK (ScoreJ1Set1 <= 11),
    ScoreJ2Set1 INT NOT NULL CHECK (ScoreJ2Set1 <= 11),

    ScoreJ1Set2 INT NOT NULL CHECK (ScoreJ1Set2 <= 11),
    ScoreJ2Set2 INT NOT NULL CHECK (ScoreJ2Set2 <= 11),

    ScoreJ1Set3 INT NOT NULL CHECK (ScoreJ1Set3 <= 11),
    ScoreJ2Set3 INT NOT NULL CHECK (ScoreJ2Set3 <= 11),

    ScoreJ1Set4 INT CHECK (ScoreJ1Set4 <= 11),
    ScoreJ2Set4 INT CHECK (ScoreJ2Set4 <= 11),

    ScoreJ1Set5 INT CHECK (ScoreJ1Set5 <= 11),
    ScoreJ2Set5 INT CHECK (ScoreJ2Set5 <= 11),

    ScoreJ1Set6 INT CHECK (ScoreJ1Set6 <= 11),
    ScoreJ2Set6 INT CHECK (ScoreJ2Set6 <= 11),

    ScoreJ1Set7 INT CHECK (ScoreJ1Set7 <= 11),
    ScoreJ2Set7 INT CHECK (ScoreJ2Set7 <= 11),

    ScoreFinalJ1 INT NOT NULL,
    ScoreFinalJ2 INT NOT NULL,

    FOREIGN KEY (IdMatch) REFERENCES P17_MatchSimple(IdMatch) ON DELETE CASCADE
);

--------------------- TABLE SCORE MATCH DOUBLE ---------------------
CREATE TABLE P17_Score_MatchDouble(
    IdMatch INT PRIMARY KEY,

    ScoreEquipeASet1 INT NOT NULL CHECK (ScoreEquipeASet1 <= 11),
    ScoreEquipeBSet1 INT NOT NULL CHECK (ScoreEquipeBSet1 <= 11),

    ScoreEquipeASet2 INT NOT NULL CHECK (ScoreEquipeASet2 <= 11),
    ScoreEquipeBSet2 INT NOT NULL CHECK (ScoreEquipeBSet2 <= 11),

    ScoreEquipeASet3 INT NOT NULL CHECK (ScoreEquipeASet3 <= 11),
    ScoreEquipeBSet3 INT NOT NULL CHECK (ScoreEquipeBSet3 <= 11),

    ScoreEquipeASet4 INT CHECK (ScoreEquipeASet4 <= 11),
    ScoreEquipeBSet4 INT CHECK (ScoreEquipeBSet4 <= 11),

    ScoreEquipeASet5 INT CHECK (ScoreEquipeASet5 <= 11),
    ScoreEquipeBSet5 INT CHECK (ScoreEquipeBSet5 <= 11),

    ScoreEquipeASet6 INT CHECK (ScoreEquipeASet6 <= 11),
    ScoreEquipeBSet6 INT CHECK (ScoreEquipeBSet6 <= 11),

    ScoreEquipeASet7 INT CHECK (ScoreEquipeASet7 <= 11),
    ScoreEquipeBSet7 INT CHECK (ScoreEquipeBSet7 <= 11),

    ScoreFinalEquipeA INT NOT NULL,
    ScoreFinalEquipeB INT NOT NULL,

    FOREIGN KEY (IdMatch) REFERENCES P17_MatchDouble(IdMatch) ON DELETE CASCADE
);
