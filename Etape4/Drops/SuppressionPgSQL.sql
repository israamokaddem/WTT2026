

--------------------------------------------------------------------------------
-- 1. SUPPRESSION DES TRIGGERS
--------------------------------------------------------------------------------

-- Suppression des triggers (doit précéder la suppression des tables et des fonctions trigger)
DROP TRIGGER IF EXISTS P17_set_match_categorie ON P17_MatchSimple;
DROP TRIGGER IF EXISTS P17_trg_Compteur_Matchs ON P17_MatchSimple;


--------------------------------------------------------------------------------
-- 2. SUPPRESSION DES VUES
--------------------------------------------------------------------------------

DROP VIEW IF EXISTS P17_VueDetailMatchS;
DROP VIEW IF EXISTS P17_VueMatchScoreSimples;
DROP VIEW IF EXISTS P17_VueStatJoueurS;


--------------------------------------------------------------------------------
-- 3. SUPPRESSION DES FONCTIONS ET PROCÉDURES
-- 
--------------------------------------------------------------------------------

-- Procédures et Fonctions principales
DROP PROCEDURE IF EXISTS P17_OrigineJoueur(INTEGER, VARCHAR);
DROP FUNCTION IF EXISTS P17_VainqueurDuMatchS(INTEGER);
DROP FUNCTION IF EXISTS P17_JoueursFemmes();
DROP FUNCTION IF EXISTS P17_AfficherJoueursParPays(VARCHAR);

-- Fonctions utilisées par les triggers (Fonctions Trigger)
DROP FUNCTION IF EXISTS P17_trg_set_match_categorie();
DROP FUNCTION IF EXISTS P17_MettreAJourNbMatchs();


--------------------------------------------------------------------------------
-- 4. SUPPRESSION DES TABLES
-- (Ordre crucial : Tables Filles avant Tables Mères pour les clés étrangères)
--------------------------------------------------------------------------------

-- Tables de scores (dépendent des matchs)
DROP TABLE IF EXISTS P17_Score_MatchSimple CASCADE;
DROP TABLE IF EXISTS P17_Score_MatchDouble CASCADE;

-- Note : J'ajoute la table P17_StatistiquesJoueur qui est référencée par votre trigger,
-- même si elle n'est pas dans votre script de création.
DROP TABLE IF EXISTS P17_StatistiquesJoueur CASCADE;

-- Tables de matchs (dépendent des joueurs et des tournois)
DROP TABLE IF EXISTS P17_MatchSimple CASCADE;
DROP TABLE IF EXISTS P17_MatchDouble CASCADE;

-- Tables Mères (Joueur et Tournoi)
DROP TABLE IF EXISTS P17_TOURNOI CASCADE;
DROP TABLE IF EXISTS P17_Joueur CASCADE;