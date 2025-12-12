

-- COMMANDE UTILE POUR IGNORER LES ERREURS LORS DES DROP (car l'objet pourrait ne pas exister)
WHENEVER SQLERROR CONTINUE;

--------------------------------------------------------------------------------
-- 1. SUPPRESSION DES VUES
--------------------------------------------------------------------------------

DROP VIEW P17_VueDetailMatchS;
DROP VIEW P17_VueMatchScoreSimples;
DROP VIEW P17_VueStatJoueurS;


--------------------------------------------------------------------------------
-- 2. SUPPRESSION DES TRIGGERS
--------------------------------------------------------------------------------

DROP TRIGGER P17_SET_MATCH_CATEGORIE;
DROP TRIGGER P17_TRG_COMPTEUR_MATCHS;


--------------------------------------------------------------------------------
-- 3. SUPPRESSION DES FONCTIONS ET PROCÉDURES (Packages)
--------------------------------------------------------------------------------
-- Supprimer toutes les fonctions et procédures par leur nom.

DROP FUNCTION P17_VainqueurDuMatchS;
DROP PROCEDURE P17_OrigineJoueur;

-- Fonctions/procédures converties 
DROP PROCEDURE P17_JoueursFemmes;
DROP PROCEDURE P17_AfficherJoueursParPays;

-- Logique des triggers 
DROP FUNCTION P17_TRG_SET_MATCH_CATEGORIE;
DROP PROCEDURE P17_METTREAJOURNBMATCHS;


--------------------------------------------------------------------------------
-- 4. SUPPRESSION DES TABLES
--------------------------------------------------------------------------------

-- Suppression des tables dépendantes en premier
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

-- REVENIR AU MODE STRICT (important pour le script d'initialisation)
WHENEVER SQLERROR EXIT FAILURE;