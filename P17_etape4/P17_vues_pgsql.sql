/** Cette vue affiche la liste des joueurs ayant participé a au moins un match dans un tournoi de catégorie Champions 
    Elle permet d'identifier rapidement les joueurs les plus compétitifs **/

DROP VIEW IF EXISTS P17_Vue_Joueurs_Champions CASCADE;
CREATE VIEW P17_Vue_Joueurs_Champions AS
SELECT 
    J.IdJoueur,
    J.Jnom,
    J.Jprenom,
    J.Jpays,
    J.Jsexe,
    COUNT(DISTINCT M.IdTournoi) AS NombreTournoisChampions
FROM P17_Joueur J
JOIN P17_MatchSimple M ON J.IdJoueur = M.IdJ1 OR J.IdJoueur = M.IdJ2
JOIN P17_TOURNOI T ON M.IdTournoi = T.IdTournoi
WHERE T.Tnom LIKE '%Champions%'
GROUP BY J.IdJoueur
ORDER BY NombreTournoisChampions DESC;


/** Liste tous les joueurs français avec leurs informations de base
    Utile pour les selectionneurs nationaux par exemple **/

DROP VIEW IF EXISTS P17_Vue_Joueurs_Francais CASCADE;
CREATE VIEW P17_Vue_Joueurs_Francais AS
SELECT 
    Jprenom AS "Prénom",
    Jnom AS "Nom",
    Jpays AS "Pays",
    Jsexe AS "Sexe"
FROM P17_Joueur
WHERE Jpays = 'France'
ORDER BY Jnom;


/** Affiche tous les matchs simples avec les noms des joueurs et le vainqueur
    Utile si on est interéssé seulement par les résultats des matchs simples **/

DROP VIEW IF EXISTS P17_Vue_Matchs_Simples CASCADE;
CREATE VIEW P17_Vue_Matchs_Simples AS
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
FROM P17_MatchSimple MS
JOIN P17_TOURNOI T ON MS.IdTournoi = T.IdTournoi
JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
ORDER BY T.DateDebut DESC;