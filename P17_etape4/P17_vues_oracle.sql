/** Cette vue affiche la liste des joueurs ayant participé a au moins un match dans un tournoi de catégorie Champions 
    Elle permet d'identifier rapidement les joueurs les plus compétitifs **/

CREATE OR REPLACE VIEW P17_Vue_Joueurs_Champions AS
SELECT 
    J.IdJoueur,
    J.Jnom,
    J.Jprenom,
    J.Jpays,
    J.Jcategorie,
    COUNT(DISTINCT M.IdTournoi) AS NombreTournoisChampions
FROM P17_JOUEUR J
JOIN P17_MATCHSIMPLE M ON J.IdJoueur = M.IdJ1 OR J.IdJoueur = M.IdJ2
JOIN P17_TOURNOI T ON M.IdTournoi = T.IdTournoi
WHERE T.Tnom LIKE '%Champions%'
GROUP BY J.IdJoueur, J.Jnom, J.Jprenom, J.Jpays, J.Jcategorie
ORDER BY NombreTournoisChampions DESC;


/** Liste tous les joueurs français avec leurs informations de base
    Utile pour les selectionneurs nationaux par exemple **/

CREATE OR REPLACE VIEW P17_Vue_Joueurs_Francais AS
SELECT 
    Jprenom AS "Prénom",
    Jnom AS "Nom",
    Jpays AS "Pays",
    Jcategorie AS "Catégorie"
FROM P17_JOUEUR
WHERE UPPER(Jpays) = 'FRANCE'
ORDER BY Jnom;


/** Affiche tous les matchs simples avec les noms des joueurs et le vainqueur
    Utile si on est interéssé seulement par les résultats des matchs simples **/

CREATE OR REPLACE VIEW P17_Vue_Matchs_Simples AS
SELECT 
    MS.IdMatch,
    T.Tnom AS "Tournoi",
    J1.Jprenom || ' ' || J1.Jnom AS "Joueur1",
    J2.Jprenom || ' ' || J2.Jnom AS "Joueur2",
    MS.ScoreJ1 || '-' || MS.ScoreJ2 AS "Score",
    CASE 
        WHEN MS.ScoreJ1 > MS.ScoreJ2 THEN J1.Jprenom || ' ' || J1.Jnom
        ELSE J2.Jprenom || ' ' || J2.Jnom
    END AS "Vainqueur"
FROM P17_MATCHSIMPLE MS
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_JOUEUR J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_JOUEUR J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC;


/** Vue supplémentaire : Résultats détaillés des matchs simples avec scores par set **/

CREATE OR REPLACE VIEW P17_Vue_Scores_Detailles AS
SELECT 
    MS.IdMatch,
    T.Tnom AS Tournoi,
    J1.Jprenom || ' ' || J1.Jnom AS Joueur1,
    J2.Jprenom || ' ' || J2.Jnom AS Joueur2,
    SMS.ScoreFinalJ1 || '-' || SMS.ScoreFinalJ2 AS Score_Final,
    SMS.ScoreJ1Set1 || '-' || SMS.ScoreJ2Set1 AS Set1,
    SMS.ScoreJ1Set2 || '-' || SMS.ScoreJ2Set2 AS Set2,
    SMS.ScoreJ1Set3 || '-' || SMS.ScoreJ2Set3 AS Set3,
    SMS.ScoreJ1Set4 || '-' || SMS.ScoreJ2Set4 AS Set4,
    SMS.ScoreJ1Set5 || '-' || SMS.ScoreJ2Set5 AS Set5,
    SMS.ScoreJ1Set6 || '-' || SMS.ScoreJ2Set6 AS Set6,
    SMS.ScoreJ1Set7 || '-' || SMS.ScoreJ2Set7 AS Set7
FROM P17_MATCHSIMPLE MS
JOIN P17_SCORE_MATCHSIMPLE SMS ON MS.IdMatch = SMS.IdMatch
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_JOUEUR J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_JOUEUR J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC, MS.IdMatch;

