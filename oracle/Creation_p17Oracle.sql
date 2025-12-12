
--- Suppression des tables dépendantes en premier
DROP TABLE P17_SCORE_MATCHDOUBLE CASCADE CONSTRAINTS;
DROP TABLE P17_SCORE_MATCHSIMPLE CASCADE CONSTRAINTS;

-- Table de statistiques (nécessaire au trigger)
DROP TABLE P17_STATISTIQUESJOUEUR CASCADE CONSTRAINTS;

-- Suppression des tables de matchs
DROP TABLE P17_MATCHDOUBLE CASCADE CONSTRAINTS;
DROP TABLE P17_MATCHSIMPLE CASCADE CONSTRAINTS;

-- Suppression des tables mères
DROP TABLE P17_TOURNOI CASCADE CONSTRAINTS;
DROP TABLE P17_JOUEUR CASCADE CONSTRAINTS;

WHENEVER SQLERROR CONTINUE;

-- REVENIR AU MODE STRICT
WHENEVER SQLERROR EXIT FAILURE;

---------------------------------------------------------------
-- TABLE JOUEUR
---------------------------------------------------------------
CREATE TABLE P17_JOUEUR (
    IdJoueur NUMBER PRIMARY KEY,
    Jnom VARCHAR2(50) NOT NULL,
    Jprenom VARCHAR2(50) NOT NULL,
    Jpays VARCHAR2(50) NOT NULL,
    Jcategorie VARCHAR2(5) NOT NULL
        CHECK (Jcategorie IN ('SF','SH','DH','DF'))
);

---------------------------------------------------------------
-- TABLE TOURNOI
---------------------------------------------------------------
CREATE TABLE P17_TOURNOI (
    IdTournoi NUMBER  PRIMARY KEY,
    Tnom VARCHAR2(50) NOT NULL,
    Tville VARCHAR2(50) NOT NULL,
    Tpays VARCHAR2(50) NOT NULL,
    DateDebut DATE NOT NULL,
    DateFin DATE NOT NULL
);

---------------------------------------------------------------
-- MATCH SIMPLE
---------------------------------------------------------------
CREATE TABLE P17_MATCHSIMPLE (
    IdMatch NUMBER  PRIMARY KEY,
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

---------------------------------------------------------------
-- MATCH DOUBLE
---------------------------------------------------------------
CREATE TABLE P17_MATCHDOUBLE (
    IdMatch NUMBER  PRIMARY KEY,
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

---------------------------------------------------------------
-- SCORE MATCH SIMPLE
---------------------------------------------------------------
CREATE TABLE P17_SCORE_MATCHSIMPLE (
    IdMatch NUMBER PRIMARY KEY,
    ScoreJ1Set1 NUMBER,
    ScoreJ2Set1 NUMBER,
    ScoreJ1Set2 NUMBER,
    ScoreJ2Set2 NUMBER,
    ScoreJ1Set3 NUMBER,
    ScoreJ2Set3 NUMBER,
    ScoreJ1Set4 NUMBER,
    ScoreJ2Set4 NUMBER,
    ScoreJ1Set5 NUMBER,
    ScoreJ2Set5 NUMBER,
    ScoreJ1Set6 NUMBER,
    ScoreJ2Set6 NUMBER,
    ScoreJ1Set7 NUMBER,
    ScoreJ2Set7 NUMBER,
    ScoreFinalJ1 NUMBER NOT NULL,
    ScoreFinalJ2 NUMBER NOT NULL,
    CONSTRAINT fk_sms FOREIGN KEY (IdMatch)
        REFERENCES P17_MATCHSIMPLE(IdMatch) ON DELETE CASCADE
);

---------------------------------------------------------------
-- SCORE MATCH DOUBLE
---------------------------------------------------------------
CREATE TABLE P17_SCORE_MATCHDOUBLE (
    IdMatch NUMBER PRIMARY KEY,
    ScoreEquipeASet1 NUMBER,
    ScoreEquipeBSet1 NUMBER,
    ScoreEquipeASet2 NUMBER,
    ScoreEquipeBSet2 NUMBER,
    ScoreEquipeASet3 NUMBER,
    ScoreEquipeBSet3 NUMBER,
    ScoreEquipeASet4 NUMBER,
    ScoreEquipeBSet4 NUMBER,
    ScoreEquipeASet5 NUMBER,
    ScoreEquipeBSet5 NUMBER,
    ScoreEquipeASet6 NUMBER,
    ScoreEquipeBSet6 NUMBER,
    ScoreEquipeASet7 NUMBER,
    ScoreEquipeBSet7 NUMBER,
    ScoreFinalEquipeA NUMBER NOT NULL,
    ScoreFinalEquipeB NUMBER NOT NULL,
    CONSTRAINT fk_smd FOREIGN KEY (IdMatch)
        REFERENCES P17_MATCHDOUBLE(IdMatch) ON DELETE CASCADE
);
