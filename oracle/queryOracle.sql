-----------------FICHIERS DE REQUETTES ORACLE ------------------------------------------------------------------------------------------------

--Afficher les Tournois appartenant aux types de tournois "Contender"
---------1----------------------------
SELECT
    TNom,
    Tville
FROM
    P17_Tournoi
WHERE
    REGEXP_LIKE(TNom, 'Contender', 'i'); -- Oracle : REGEXP_LIKE avec option 'i' pour insensible à la casse


-------2-----------
--1/ Afficher les matchs simples avec le nom des deux joueurs

--Jointure interne avec where (ANSI Historique)
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS , P17_Joueur J1, P17_Joueur J2  
WHERE MS.IdJ1=J1.IdJoueur AND MS.IdJ2=J2.IdJoueur ;

 -- Jointure interne explicite (ANSI Moderne - CORRIGÉE)
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
JOIN P17_Joueur J2 ON MS.IdJ2=J2.IdJoueur ; -- CORRECTION : Utilisation de MS.IdJ2 pour joindre J2

--Jointure Externe left join 
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
LEFT JOIN P17_Joueur J2 ON MS.IdJ2=J2.IdJoueur ;

-- Produit cartesien + restriction 
SELECT MS.IdMatch,J1.JNom, J2.JNom
FROM P17_MatchSimple MS
     , P17_Joueur J1
     , P17_Joueur J2
WHERE MS.IdJ1 = J1.IdJoueur 
  AND MS.IdJ2 = J2.IdJoueur;


--2/ Afficher les matchs simples avec le score détaillé

--Jointure interne avec where
SELECT MS.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
FROM  P17_MatchSimple MS, P17_Joueur J1 ,P17_Joueur J2 , P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
AND MS.IdJ1 = J1.IdJoueur
AND MS.IdJ2 = J2.IdJoueur;

--Jointure  interne  explicite 
SELECT  MS.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
FROM  P17_MatchSimple MS
JOIN P17_Score_MatchSimple SMS ON MS.IdMatch = SMS.IdMatch
JOIN P17_Joueur J1 ON MS.IdJ1=J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2=J2.IdJoueur;

--Jointure Externe left join 
SELECT MS.IdMatch, J1.JNom, J2.JNom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
LEFT JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
LEFT JOIN P17_Score_MatchSimple SMS ON SMS.IdMatch = MS.IdMatch;

--Produit cartesien + restriction
SELECT MS.IdMatch, J1.JNom, J2.JNom,
       SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM P17_MatchSimple MS, P17_Joueur J1, P17_Joueur J2, P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
  AND MS.IdJ1 = J1.IdJoueur
  AND MS.IdJ2 = J2.IdJoueur;


-------3-----------
--Opérateurs ensemblistes

--UNION: Récupérer la liste distincte de tous les joueurs ayant participé à au moins un match simple ou un match double.
SELECT *
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple
    UNION
    SELECT IdJ2 FROM P17_MatchSimple
    UNION
    SELECT IdJoueurA1 FROM P17_MatchDouble
    UNION
    SELECT IdJoueurA2 FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB1 FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB2 FROM P17_MatchDouble
);

--INTERSECT — Joueurs ayant participé à la fois en simple ET en double
(
    SELECT IdJ1 AS IdJoueur FROM P17_MatchSimple
    UNION
    SELECT IdJ2 AS IdJoueur FROM P17_MatchSimple
)
INTERSECT
(
    SELECT IdJoueurA1 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurA2 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB1 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB2 AS IdJoueur FROM P17_MatchDouble
);

--EXCEPT — Joueurs ayant fait du simple mais jamais du double
(
    SELECT IdJ1 AS IdJoueur FROM P17_MatchSimple
    UNION
    SELECT IdJ2 AS IdJoueur FROM P17_MatchSimple
)
MINUS -- Oracle : l'opérateur de différence ensembliste est MINUS
(
    SELECT IdJoueurA1 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurA2 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB1 AS IdJoueur FROM P17_MatchDouble
    UNION
    SELECT IdJoueurB2 AS IdJoueur FROM P17_MatchDouble
);


-------4-----------
--Sous-requêtes et Opérateurs

--A/ Trouver le tournoi le plus long (durée max)
SELECT
    TNom,
    (DateFin - DateDebut) AS Duree
FROM
    P17_Tournoi
WHERE
    (DateFin - DateDebut) = (SELECT MAX(DateFin - DateDebut) FROM P17_Tournoi);


--B/ Trouver les joueurs ayant joué dans un tournoi en France.
SELECT Jnom, Jprenom, Jpays
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi WHERE T.TPays = 'France'
    UNION
    SELECT IdJ2 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi WHERE T.TPays = 'France'
);


--C/ Compter le nombre total de matchs simples par joueur (Requête originale, non corrigée pour l'incomplétude du comptage J1/J2)
SELECT
    J.IdJoueur,
    J.JNom,
    J.JPrenom,
    (SELECT COUNT(*)
        FROM P17_MatchSimple MS
        WHERE MS.IdJ1 = J.IdJoueur
    ) AS NbMatchs
FROM P17_Joueur J;


--D/ Trouver le nom et prénom du joueur ayant le plus grand nombre de victoires en match simple (Traduction de la logique originale avec LIMIT)
SELECT JNom, JPrenom
FROM P17_Joueur J, P17_MatchSimple MS
WHERE J.IdJoueur = MS.IdJ1
  AND MS.scoreJ1 = (SELECT MAX(scoreJ1) FROM P17_MatchSimple)
  AND ROWNUM = 1; -- Oracle : Simule LIMIT 1 pour la première ligne trouvée


--E/ Afficher le nom et prénom de tous les joueurs qui ont participé à au moins un match simple dans le tournoi (spécifique, ici IdTournoi = 10)
SELECT JNom, Jprenom
FROM P17_Joueur J
WHERE EXISTS (
    SELECT 1
    FROM P17_MatchSimple MS
    WHERE (MS.IdJ1 = J.IdJoueur OR MS.IdJ2 = J.IdJoueur)
    AND MS.IdTournoi = 10
);


--F/ Trouver les matchs où le score du joueur 1 est supérieur à n’importe quel score de joueur 2. (Opérateur ANY)
SELECT IdMatch, IdJ1, scoreJ1
FROM P17_MatchSimple
WHERE scoreJ1 > ANY (
    SELECT scoreJ2 FROM P17_MatchSimple
);


--G/ Trouver les tournois se finissent apres date de debut des tournoi de chine (Opérateur ANY)
SELECT TNom, DateFin
FROM P17_Tournoi
WHERE DateFin > ANY (
    SELECT DateDebut FROM P17_Tournoi WHERE TPays = 'Chine'
);


-------5-----------
--Exemple de requête pouvant être réalisé avec une jointure ou avec une sous-requête.

--Version Jointure
SELECT J.JNom, J.JPrenom
FROM P17_Joueur J
JOIN P17_MatchSimple MS ON J.IdJoueur = MS.IdJ1 OR J.IdJoueur = MS.IdJ2
JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi
WHERE T.Tville = 'Paris';

--Version Sous-requête
SELECT JNom, JPrenom
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi WHERE T.Tville = 'Paris'
    UNION
    SELECT IdJ2 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON MS.IdTournoi = T.IdTournoi WHERE T.Tville = 'Paris'
);


-------6-----------
--Fonctions d'agrégation SQL

-- 1. Calculer le nombre total de tournois enregistrés dans la base de données.
SELECT COUNT(*) AS NombreTotalTournois
FROM P17_Tournoi;

-- 2. Calculer la durée maximale d'un match (ScoreJ1+ScoreJ2)
SELECT MAX(scoreJ1 + scoreJ2) AS DureeMaxMatchSets
FROM P17_MatchSimple;


-------7-----------
--Agrégation avec GROUP BY

-- 1. Afficher le nombre de matchs simples joués par catégorie homme et femme
SELECT MatchCategorie, COUNT(IdMatch) AS NbMatchs
FROM P17_MatchSimple
GROUP BY MatchCategorie;

-- 2. Calculer le nombre total de joueurs par pays.
SELECT JPays, COUNT(IdJoueur) AS NbJoueurs
FROM P17_Joueur
GROUP BY JPays;


-------8-----------
--Agrégation avec HAVING

-- 1. Afficher les pays qui comptent plus de 5 joueurs enregistrés.
SELECT JPays, COUNT(IdJoueur) AS NbJoueurs
FROM P17_Joueur
GROUP BY JPays
HAVING COUNT(IdJoueur) > 5;

-- 2. Afficher les identifiants des tournois pour lesquels au moins 5 matchs simples ont été joués.
SELECT IdTournoi, COUNT(IdMatch) AS NbMatchs
FROM P17_MatchSimple
GROUP BY IdTournoi
HAVING COUNT(IdMatch) >= 5;


-------9-----------
--Auto-jointure et Opérateur UNION ALL

-- Trouver toutes les paires de joueurs qui ont formé une équipe de double
SELECT
    MD.IdMatchDouble,
    JA1.JNom AS EquipeA_Joueur1,
    JA2.JNom AS EquipeA_Joueur2
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JA1 ON MD.IdJoueurA1 = JA1.IdJoueur
INNER JOIN
    P17_Joueur JA2 ON MD.IdJoueurA2 = JA2.IdJoueur

UNION ALL

SELECT
    MD.IdMatchDouble,
    JB1.JNom AS EquipeB_Joueur1,
    JB2.JNom AS EquipeB_Joueur2
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JB1 ON MD.IdJoueurB1 = JB1.IdJoueur
INNER JOIN
    P17_Joueur JB2 ON MD.IdJoueurB2 = JB2.IdJoueur
ORDER BY
    IdMatchDouble;


-----------10-------------------------------

-- 1. Afficher le score final des sets du Joueur 1 pour chaque match, et la moyenne des scores de J1 uniquement pour les matchs de la même catégorie
SELECT
    ms.IdMatch,
    ms.MatchCategorie,
    sms.ScoreFinalJ1,
    
    AVG(sms.ScoreFinalJ1) OVER (
        PARTITION BY ms.MatchCategorie 
    ) AS ScoreMoyenParCategorie
FROM
    P17_MatchSimple ms
INNER JOIN P17_Score_MatchSimple sms ON ms.IdMatch = sms.IdMatch;


-- 2. Afficher, pour chaque tournoi, le nom du tournoi qui a eu lieu immédiatement avant lui
SELECT
    TNom AS TournoiActuel,
    DateDebut,
  
    LAG(TNom, 1) OVER (
        ORDER BY DateDebut ASC 
    ) AS TournoiPrecedent
FROM
    P17_Tournoi
ORDER BY
    DateDebut;


-- 3. Fournir une liste complète de tous les joueurs, chaque joueur ayant un numéro de classement...
SELECT
    JNom,
    JPrenom,
    Jcategorie, -- Remplace Jsexe par Jcategorie
    
    DENSE_RANK() OVER (
        PARTITION BY Jcategorie -- Remplace Jsexe par Jcategorie
        ORDER BY JNom ASC
    ) AS ClassementParSexe
FROM
    P17_Joueur
ORDER BY
    Jcategorie DESC, ClassementParSexe ASC;