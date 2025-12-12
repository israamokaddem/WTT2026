-- ***************************************************************
-- FICHIER 1 : SCRIPT DE SUPPRESSION (drop.sql) pour MySQL
-- ***************************************************************

-- Désactive temporairement la vérification des clés étrangères.
-- Ceci permet de supprimer les tables dans n'importe quel ordre sans erreur de dépendance.
SET FOREIGN_KEY_CHECKS = 0;

--------------------------------------------------------------------------------
-- 1. SUPPRESSION DES TRIGGERS
--------------------------------------------------------------------------------

DROP TRIGGER IF EXISTS P17_set_match_categorie;
DROP TRIGGER IF EXISTS P17_trg_Compteur_Matchs;

--------------------------------------------------------------------------------
-- 2. SUPPRESSION DES VUES
--------------------------------------------------------------------------------

DROP VIEW IF EXISTS P17_VueDetailMatchS;
DROP VIEW IF EXISTS P17_VueMatchScoreSimples;
DROP VIEW IF EXISTS P17_VueStatJoueurS;

--------------------------------------------------------------------------------
-- 3. SUPPRESSION DES FONCTIONS ET PROCÉDURES
-- (La syntaxe MySQL n'exige pas de spécifier les paramètres pour les DROP)
--------------------------------------------------------------------------------

DROP FUNCTION IF EXISTS P17_VainqueurDuMatchS;
DROP PROCEDURE IF EXISTS P17_OrigineJoueur;

-- Les fonctions/procédures qui retournaient des TABLE/SETOF sont supprimées comme fonctions
-- ou procédures selon leur définition.
DROP FUNCTION IF EXISTS P17_JoueursFemmes; 
DROP FUNCTION IF EXISTS P17_AfficherJoueursParPays;

-- Fonctions utilisées par les triggers (corps de code)
DROP FUNCTION IF EXISTS P17_trg_set_match_categorie;
DROP PROCEDURE IF EXISTS P17_MettreAJourNbMatchs;


--------------------------------------------------------------------------------
-- 4. SUPPRESSION DES TABLES
--------------------------------------------------------------------------------

-- Tables de scores
DROP TABLE IF EXISTS P17_Score_MatchSimple;
DROP TABLE IF EXISTS P17_Score_MatchDouble;

-- Tables de matchs
DROP TABLE IF EXISTS P17_MatchSimple;
DROP TABLE IF EXISTS P17_MatchDouble;

-- Table de statistiques (ajoutée pour la cohérence du trigger)
DROP TABLE IF EXISTS P17_StatistiquesJoueur;

-- Tables Mères
DROP TABLE IF EXISTS P17_Tournoi;
DROP TABLE IF EXISTS P17_Joueur;


-- Réactive la vérification des clés étrangères.
SET FOREIGN_KEY_CHECKS = 1;