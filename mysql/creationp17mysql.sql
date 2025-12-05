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