
-- Supprimer TOUT en une seule fois
DROP VIEW IF EXISTS P17_Vue_Joueurs_Champions, 
                  P17_Vue_Joueurs_Francais, 
                  P17_Vue_Matchs_Simples;
                  
DROP TABLE IF EXISTS P17_Score_MatchDouble,
                    P17_Score_MatchSimple,
                    P17_MatchDouble,
                    P17_MatchSimple,
                    P17_TOURNOI,
                    P17_Joueur CASCADE;

DROP FUNCTION IF EXISTS P17_NombreMatchsJoueur;
DROP FUNCTION IF EXISTS P17_JoueursParPays;
DROP PROCEDURE IF EXISTS P17_AjouterJoueur;
DROP PROCEDURE IF EXISTS P17_AfficherJoueursPays;

-- Message simple
SELECT 'Base P17 supprimée' AS Message;