
/** ------------SCRIPT DE SUPPRESSION----------- **/

--  Désactiver les contraintes
SET FOREIGN_KEY_CHECKS = 0;

--  Suppression des vues

DROP VIEW IF EXISTS 
    P17_Vue_Joueurs_Champions,
    P17_Vue_Statistiques_Joueurs,
    P17_Vue_Matchs_Complets,
    P17_Vue_Statistiques_Simples,
    P17_Vue_Matchs_Recents,
    P17_Vue_Joueurs_Francais,
    P17_Vue_Tournois_2025,
    P17_Vue_Matchs_Simples;

--  Suppression des tables

DROP TABLE IF EXISTS 
    P17_Score_MatchSimple,
    P17_Score_MatchDouble,
    P17_MatchSimple,
    P17_MatchDouble,
    P17_Tournoi,
    P17_Joueur;

--  Réactiver les contraintes
SET FOREIGN_KEY_CHECKS = 1;

--  message de confirmation
SELECT 'Base de données P17 complètement supprimée';