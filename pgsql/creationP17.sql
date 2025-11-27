---Table Joueur---------
CREATE TABLE P17_Joueur(
    IdJoueur INT AUTO INCREMENT PRIMARY KEY,
    Jnom Varchar NOT NULL,
    Jprenom Varchar NOT NULL,
    Jpays VARCHAR NOT NULL ,
    Jcategorie Varchar ENUM('SF','SH','DH','DF') NOT NULL 
);

CREATE TABLE P17_TOURNOI(
    IdTournoi INT AUTO INCREMENT PRIMARY KEY ,
    Tnom varchar NOT NULL,
    Tlieu VARCHAR NOT NULL,
    Tville VARCHAR NOT NULL,
    Tpays VARCHAR NOT NULL,
    Datedebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

CREATE TABLE P17_MatchSimple(
    IdMatch INT AUTO INCREMENT PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJ1 INT NOT NULL,
    IdJ2 INT NOT NULL,
    scoreJ1 INT NOT NULL,
    scoreJ2 INT NOT NULL,
    MatchCategorie varchar NOT NULL
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJ1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJ2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
  FOREIGN KEY (scoreJ1) references P17_Score_MatchSimple(scoreFinalJ1) DELETE ON CASCADE ,
  FOREIGN KEY (scoreJ2) references P17_Score_MatchSimple(scoreFinalJ2) DELETE ON CASCADE 

 )
CREATE TABLE P17_MatchDouble(
    IdMatch INT AUTO INCREMENT PRIMARY KEY,
    IdTournoi INT NOT NULL,
    IdJoueurA1 INT NOT NULL,
    IdJoueurA2 INT NOT NULL,
    IdJoueurB1 INT NOT NULL,
    IdJoueurB2 INT NOT NULL,
    scoreEquipeA INT NOT NULL,
    scoreEquipeB INT NOT NULL,
    MatchCategorie varchar NOT NULL
  
  FOREIGN KEY (IdTournoi) references P17_TOURNOI(IdTournoi) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurA2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
  FOREIGN KEY (IdJoueurB1) references P17_Joueur(IdJoueur) ON DELETE CASCADE,
  FOREIGN KEY (IdJoueurB2) references P17_Joueur(IdJoueur)ON DELETE CASCADE ,
  FOREIGN KEY (scoreEquipeA) references P17_Score_MatchDouble(scoreFinalA) DELETE ON CASCADE ,
  FOREIGN KEY (scoreEquipeB) references P17_Score_MatchDouble(scoreFinalA) DELETE ON CASCADE 

 );

 CREATE TABLE P17_Score_MatchSimple(
    IdMatch INT NOT NULL,
    ScoreJ1Set1 INT NOT NULL check(ScoreJ1Set1<=11 ) ,
    ScoreJ1Set2 INT NOT NULL check(ScoreJ1Set2<=11 ),
    ScoreJ2Set2 INT NOT NULL check(ScoreJ2Set2<=11 ),
    ScoreJ1Set3 INT NOT NULL check(ScoreJ1Set3<=11 ),
    ScoreJ2Set3 INT NOT NULL check(ScoreJ2Set3<=11 ),
    ScoreJ1Set4 INT NOT NULL check(ScoreJ1Set4<=11 ),
    ScoreJ2Set4 INT NOT NULL check(ScoreJ2Set4<=11 ), --LE PREMIER JOUEUR AYANT REMPORTE 4SETS GAGNE 
    ScoreJ1Set5 INT check(ScoreJ1Set5<=11 ) ,-- SI EGALITE ON CONTINUE A AVANCER DANS LES SETS JUSQU'A UN GAGNANT 
    ScoreJ2Set5 INT check(ScoreJ2Set5<=11 ),
    ScoreJ1Set6 INT check(ScoreJ1Set6<=11 ), 
    ScoreJ2Set6 INT check(ScoreJ2Set6<=11 ),
    ScoreJ1Set7 INT check(ScoreJ1Set7<=11 ) ,
    ScoreJ2Set7 INT check(ScoreJ2Set7<=11 ) ,
    ScoreFinalJ1 INT NOT NULL,
    ScoreFinalJ2 INT NOT NULL 
   
    FOREIGN KEY (IdMatch) references P17_MatchSimple(IdMatch) ON DELETE CASCADE 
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





