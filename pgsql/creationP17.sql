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







