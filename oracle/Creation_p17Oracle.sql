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
