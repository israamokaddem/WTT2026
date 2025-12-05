-- Afficher les Tournois appartenant aux types de tournois contenders
-- 1
SELECT
    TNom,
    Tville
FROM
    P17_Tournoi
WHERE
    TNom REGEXP 'Contender'; 
    -- Note : REGEXP est insensible à la casse par défaut en MySQL sauf si collation binaire


-- 2
-- 1/ Afficher les matchs simples avec le nom des deux joueurs

-- Jointure interne avec where
SELECT MS.IdMatch, MS.MatchCategorie, J1.Jnom, J2.Jnom 
FROM P17_MatchSimple MS, P17_Joueur J1, P17_Joueur J2  
WHERE MS.IdJ1 = J1.IdJoueur AND MS.IdJ2 = J2.IdJoueur;

 -- Jointure interne explicite 
SELECT MS.IdMatch, MS.MatchCategorie, J1.Jnom, J2.Jnom 
FROM P17_MatchSimple MS
JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur 
JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur;

-- Jointure Externe left join 
SELECT MS.IdMatch, MS.MatchCategorie, J1.Jnom, J2.Jnom 
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur 
LEFT JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur;

-- Produit cartesien + restriction 
SELECT MS.IdMatch, J1.JNom, J2.JNom
FROM P17_MatchSimple MS, P17_Joueur J1, P17_Joueur J2
WHERE MS.IdJ1 = J1.IdJoueur 
  AND MS.IdJ2 = J2.IdJoueur;


-- 2/ Afficher les matchs simples avec le score détaillé

-- Jointure interne avec where
SELECT MS.IdMatch, J1.Jnom, J2.Jnom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2 
FROM P17_MatchSimple MS, P17_Joueur J1, P17_Joueur J2, P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
AND MS.IdJ1 = J1.IdJoueur
AND MS.IdJ2 = J2.IdJoueur;

-- Jointure interne explicite 
SELECT MS.IdMatch, J1.Jnom, J2.Jnom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2 
FROM P17_MatchSimple MS
JOIN P17_Score_MatchSimple SMS ON MS.IdMatch = SMS.IdMatch
JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur;

-- Jointure Externe left join 
SELECT MS.IdMatch, J1.JNom, J2.JNom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
LEFT JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
LEFT JOIN P17_Score_MatchSimple SMS ON SMS.IdMatch = MS.IdMatch;

-- Produit cartesien + restriction (déjà correct)
SELECT MS.IdMatch, J1.JNom, J2.JNom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM P17_MatchSimple MS, P17_Joueur J1, P17_Joueur J2, P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
  AND MS.IdJ1 = J1.IdJoueur
  AND MS.IdJ2 = J2.IdJoueur;


-- 3
---- UNION: Récupérer la liste distincte de tous les joueurs ayant participé à au moins un match simple ou un match double.
SELECT DISTINCT Jnom, Jprenom 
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

-- INTERSECT Simulation (MySQL n'a pas INTERSECT standard avant v8.0.31)
--Joueurs ayant participé à la fois en simple ET en double
SELECT DISTINCT Jnom, Jprenom 
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple UNION SELECT IdJ2 FROM P17_MatchSimple
)
AND IdJoueur IN (
    SELECT IdJoueurA1 FROM P17_MatchDouble 
    UNION SELECT IdJoueurA2 FROM P17_MatchDouble
    UNION SELECT IdJoueurB1 FROM P17_MatchDouble 
    UNION SELECT IdJoueurB2 FROM P17_MatchDouble
);

--EXCEPT Simulation (MySQL n'a pas EXCEPT standard avant v8.0.31)
--Joueurs ayant fait du simple mais JAMAIS du double
SELECT DISTINCT Jnom, Jprenom 
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple UNION SELECT IdJ2 FROM P17_MatchSimple
)
AND IdJoueur NOT IN (
    SELECT IdJoueurA1 FROM P17_MatchDouble 
    UNION SELECT IdJoueurA2 FROM P17_MatchDouble
    UNION SELECT IdJoueurB1 FROM P17_MatchDouble 
    UNION SELECT IdJoueurB2 FROM P17_MatchDouble
);


-- 4

--A/ Trouver le tournoi le plus long (durée max)
-- MySQL utilise DATEDIFF pour la soustraction de dates
SELECT TNom, DateDebut, DateFin 
FROM P17_Tournoi
WHERE DATEDIFF(DateFin, DateDebut) = (
    SELECT MAX(DATEDIFF(DateFin, DateDebut)) FROM P17_Tournoi
);

-- B/ Trouver les joueurs ayant joué dans un tournoi en France.
SELECT JNom, JPrenom
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON T.IdTournoi = MS.IdTournoi
    WHERE T.TPays = 'France'
    UNION
    SELECT IdJ2 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON T.IdTournoi = MS.IdTournoi
    WHERE T.TPays = 'France'
);

-- C/ Compter le nombre total de matchs simples par joueur
SELECT 
    J.IdJoueur,
    J.JNom,
    J.JPrenom,
    (SELECT COUNT(*)
        FROM P17_MatchSimple MS
        WHERE MS.IdJ1 = J.IdJoueur OR MS.IdJ2 = J.IdJoueur
    ) AS NbMatchs
FROM P17_Joueur J;

-- D/ Trouver le nom et prénom du joueur ayant le score maximal de sets en match simple
SELECT
    JNom,
    JPrenom
FROM
    P17_Joueur
WHERE
    IdJoueur = (
        SELECT
            ms.IdJ1
        FROM
            P17_MatchSimple ms
        INNER JOIN
           P17_Score_MatchSimple sms ON ms.IdMatch = sms.IdMatch
        WHERE
            sms.ScoreFinalJ1 = (
                SELECT MAX(ScoreFinalJ1) FROM P17_Score_MatchSimple
            )
        LIMIT 1 -- Ajout de sécurité au cas où il y a plusieurs matchs ex aequo
   );

-- E/ Afficher le nom et le prénom de tous les joueurs qui ont participé à au moins un match simple dans le tournoi 10
SELECT
    j.JNom,
    j.JPrenom
FROM
    P17_Joueur j
WHERE
    EXISTS (
        SELECT 1
        FROM P17_MatchSimple ms
        WHERE ms.IdTournoi = 10
          AND (ms.IdJ1 = j.IdJoueur OR ms.IdJ2 = j.IdJoueur)
    );

-- F/ Trouver les matchs où le score du joueur 1 est supérieur à n’importe quel score de joueur 2.
SELECT IdMatch, IdJ1, ScoreJ1
FROM P17_MatchSimple
WHERE ScoreJ1 > ALL (
    SELECT ScoreJ2 FROM P17_MatchSimple
);

-- G/ Trouver les tournois se finissant après la date de début des tournois de Chine 
SELECT
    TNom,
    DateFin
FROM
    P17_Tournoi
WHERE
    DateFin > ANY (
        SELECT DateDebut
        FROM P17_Tournoi
        WHERE TPays = 'Chine'
    )
ORDER BY
    DateFin DESC;


-- 5
-- Lister le nom et prénom des joueurs qui ont participé à des matchs simples ayant eu lieu dans la ville de 'Paris'.

-- VERSION JOINTURE 
SELECT DISTINCT
    j.JNom,
    j.JPrenom
FROM
    P17_Joueur j
INNER JOIN
    P17_MatchSimple ms ON (j.IdJoueur = ms.IdJ1 OR j.IdJoueur = ms.IdJ2)
INNER JOIN
    P17_Tournoi t ON ms.IdTournoi = t.IdTournoi
WHERE
    t.TVille = 'Paris';

-- VERSION SOUS REQUETE (Correction : Changement de 'Chine' à 'Paris' pour la ville)
SELECT
    JNom,
    JPrenom
FROM
    P17_Joueur
WHERE
    IdJoueur IN (
        SELECT IdJ1 FROM P17_MatchSimple
        WHERE IdTournoi IN (SELECT IdTournoi FROM P17_Tournoi WHERE TVille = 'Paris')
        UNION
        SELECT IdJ2 FROM P17_MatchSimple
        WHERE IdTournoi IN (SELECT IdTournoi FROM P17_Tournoi WHERE TVille = 'Paris')
    );


-- 6
-- \A Calculer le nombre total de tournois enregistrés dans la base de données.
SELECT
    COUNT(*) AS NombreTotalTournois
FROM
    P17_Tournoi;

-- \B Déterminer le score maximal de points obtenu par le joueur dont l'ID est 10 (ou 1 selon le code original)
-- Traduction MySQL : utilisation d'une table dérivée pour éviter les limitations de sous-requêtes scalaires complexes
SELECT 
    MAX(Score) AS ScoreMaximalSet
FROM (
    -- Scores du Joueur 1 (quand il est IdJ1)
    SELECT sms.ScoreJ1Set1 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ1 = 1
    UNION ALL
    SELECT sms.ScoreJ1Set2 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ1 = 1
    UNION ALL
    SELECT sms.ScoreJ1Set3 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ1 = 1
    UNION ALL
    SELECT sms.ScoreJ1Set4 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ1 = 1
    UNION ALL
    SELECT sms.ScoreJ1Set5 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ1 = 1
    -- Scores du Joueur 1 (quand il est IdJ2)
    UNION ALL
    SELECT sms.ScoreJ2Set1 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ2 = 1
    UNION ALL
    SELECT sms.ScoreJ2Set2 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ2 = 1
    UNION ALL
    SELECT sms.ScoreJ2Set3 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ2 = 1
    UNION ALL
    SELECT sms.ScoreJ2Set4 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ2 = 1
    UNION ALL
    SELECT sms.ScoreJ2Set5 AS Score FROM P17_Score_MatchSimple sms JOIN P17_MatchSimple ms ON sms.IdMatch = ms.IdMatch WHERE ms.IdJ2 = 1
) AS TousLesScoresSets;


-- 7

-- Afficher le nombre de matchs simples joués par catégorie homme et femme 
SELECT
    MatchCategorie,
    COUNT(IdMatch) AS NombreDeMatchs
FROM
    P17_MatchSimple
GROUP BY
    MatchCategorie;

-- Calculer le nombre total de joueurs par pays.
SELECT
    JPays,
    COUNT(IdJoueur) AS NombreDeJoueurs
FROM
    P17_Joueur
GROUP BY
    JPays
ORDER BY
    NombreDeJoueurs DESC;


-- 8
-- Afficher les pays qui comptent plus de 5 joueurs enregistrés.
SELECT
    JPays,
    COUNT(IdJoueur) AS NombreDeJoueurs
FROM
    P17_Joueur
GROUP BY
    JPays
HAVING
    COUNT(IdJoueur) > 5;

-- Afficher les identifiants des tournois pour lesquels au moins 2 (ou 5) matchs simples ont été joués.
SELECT
    IdTournoi,
    COUNT(IdMatch) AS NombreDeMatchs
FROM
    P17_MatchSimple
GROUP BY
    IdTournoi
HAVING
    COUNT(IdMatch) >= 2; 


-- 9

-- Trouver toutes les paires de joueurs qui ont formé une équipe de double (Correction: Uniformisation des alias dans le SELECT principal pour la clause UNION)
SELECT DISTINCT
    MD.IdMatch,
    JA1.JNom AS NomJoueur1,
    JA1.JPrenom AS PrenomJoueur1,
    JA2.JNom AS NomJoueur2,
    JA2.JPrenom AS PrenomJoueur2,
    'Equipe A' AS Role
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JA1 ON MD.IdJoueurA1 = JA1.IdJoueur 
INNER JOIN
    P17_Joueur JA2 ON MD.IdJoueurA2 = JA2.IdJoueur 
UNION ALL 
SELECT DISTINCT
    MD.IdMatch,
    JB1.JNom AS NomJoueur1, -- Uniformisé
    JB1.JPrenom AS PrenomJoueur1, -- Uniformisé
    JB2.JNom AS NomJoueur2, -- Uniformisé
    JB2.JPrenom AS PrenomJoueur2, -- Uniformisé
    'Equipe B' AS Role
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JB1 ON MD.IdJoueurB1 = JB1.IdJoueur 
INNER JOIN
    P17_Joueur JB2 ON MD.IdJoueurB2 = JB2.IdJoueur 
ORDER BY
    IdMatch;


-- 10
-- IMPORTANT : Les requêtes suivantes nécessitent MySQL 8.0 ou supérieur pour les fonctions de fenêtrage (OVER, PARTITION BY, etc.)

-- Afficher le score final des sets du Joueur 1 pour chaque match, et la moyenne des scores de J1 par catégorie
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


-- Afficher, pour chaque tournoi, le nom du tournoi qui a eu lieu immédiatement avant lui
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


-- Fournir une liste complète de tous les joueurs avec un classement dense par ordre alphabétique
SELECT
    JNom,
    JPrenom,
    Jsexe,
    DENSE_RANK() OVER (
        PARTITION BY Jsexe 
        ORDER BY JNom ASC
    ) AS RangAlphabetique
FROM
    P17_Joueur
ORDER BY
    Jsexe, RangAlphabetique;