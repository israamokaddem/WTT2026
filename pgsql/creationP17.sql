---Table Joueur---------
CREATE TABLE P17_Joueur(
    IdJoueur INT AUTO INCREMENT PRIMARY KEY,
    Jnom Varchar NOT NULL,
    Jprenom Varchar NOT NULL,
    Jpays VARCHAR NOT NULL ,
    Jsexe Varchar ENUM('H','F') NOT NULL 
);

CREATE TABLE P17_TOURNOI(
    IdTournoi Int PRIMARY KEY ,
    Tnom varchar NOT NULL,
    Tlieu VARCHAR NOT NULL,
    Tville VARCHAR NOT NULL,
    Tpays VARCHAR NOT NULL,
    Datedebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

CREATE TABLE P17_MatchSimple(
    IdMatch INT PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJ1 INT NOT NULL,
  IdJ2 INT NOT NULL,
    scoreJ1 INT NOT NULL,
    scoreJ2 INT NOT NULL,
     MatchCategorie varchar NOT NULL
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJ1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJ2) references P17_Joueur(IdJoueur)ON DELETE CASCADE 
 

 )

CREATE TABLE P17_MatchDouble(
    IdMatch INT SERIAL PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJoueurA1 INT NOT NULL,
    IdJoueurA2 INT NOT NULL,
    IdJoueurB1 INT NOT NULL,
    IdJoueurB2 INT NOT NULL,
    scoreEquipeA INT NOT NULL,
    scoreEquipeB INT NOT NULL,
    MatchCategorie VARCHAR ENUM('DH','DF','DM') NOT NULL
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
  FOREIGN KEY (IdJoueurB1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurB2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
 

 );

 CREATE TABLE P17_Score_MatchSimple (
    IdMatch INT NOT NULL,
    ScoreJ1Set1 INT NOT NULL CHECK(ScoreJ1Set1 <= 11 OR ScoreJ1Set1 >= 10), -- Ajustement pour les 10-12, 12-10, etc.
    ScoreJ2Set1 INT NOT NULL CHECK(ScoreJ2Set1 <= 11 OR ScoreJ2Set1 >= 10),
    ScoreJ1Set2 INT NOT NULL CHECK(ScoreJ1Set2 <= 11 OR ScoreJ1Set2 >= 10),
    ScoreJ2Set2 INT NOT NULL CHECK(ScoreJ2Set2 <= 11 OR ScoreJ2Set2 >= 10),
    ScoreJ1Set3 INT NOT NULL CHECK(ScoreJ1Set3 <= 11 OR ScoreJ1Set3 >= 10),
    ScoreJ2Set3 INT NOT NULL CHECK(ScoreJ2Set3 <= 11 OR ScoreJ2Set3 >= 10),
    ScoreJ1Set4 INT NOT NULL CHECK(ScoreJ1Set4 <= 11 OR ScoreJ1Set4 >= 10),
    ScoreJ2Set4 INT NOT NULL CHECK(ScoreJ2Set4 <= 11 OR ScoreJ2Set4 >= 10),
    ScoreJ1Set5 INT CHECK(ScoreJ1Set5 <= 11 OR ScoreJ1Set5 >= 10),--SI EGALITE ON CONTINUE A AVANCER DANS LES SETS JUSQU'A UN GAGNANT 
    ScoreJ2Set5 INT CHECK(ScoreJ2Set5 <= 11 OR ScoreJ2Set5 >= 10),
    ScoreJ1Set6 INT CHECK(ScoreJ1Set6 <= 11 OR ScoreJ1Set6 >= 10),
    ScoreJ2Set6 INT CHECK(ScoreJ2Set6 <= 11 OR ScoreJ2Set6 >= 10),
    ScoreJ1Set7 INT CHECK(ScoreJ1Set7 <= 11 OR ScoreJ1Set7 >= 10),
    ScoreJ2Set7 INT CHECK(ScoreJ2Set7 <= 11 OR ScoreJ2Set7 >= 10),
    ScoreFinalJ1 INT NOT NULL,
    ScoreFinalJ2 INT NOT NULL,

    PRIMARY KEY (IdMatch),
    FOREIGN KEY (IdMatch) REFERENCES P17_MatchSimple(IdMatch) ON DELETE CASCADE
);
 
 CREATE TABLE P17_Score_MatchDouble (
    IdMatchDouble INT PRIMARY KEY,
    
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

    ScoreFinalEquipeA INT,
    ScoreFinalEquipeB INT,

    -- Clé étrangère vers la table MatchDouble + suppression en cascade
    FOREIGN KEY (IdMatchDouble)
        REFERENCES P17_MatchDouble(IdMatchDouble)
        ON DELETE CASCADE
);







