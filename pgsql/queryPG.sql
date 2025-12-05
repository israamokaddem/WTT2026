--Afficher les Tournois appartenant aux types de tournois contenders
---------1----------------------------
SELECT
    TNom,
    Tville
FROM
    P17_Tournoi
WHERE
    TNom ~* 'Contender';


-------2-----------
--1/ Afficher les matchs simples avec le nom des deux joueurs

--Jointure interne avec where
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS , P17_Joueur J1, P17_Joueur J2  
WHERE MS.IdJ1=J1.IdJoueur AND MS.IdJ2=J2.IdJoueur ;

 -- Jointure  interne  explicite 
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
JOIN P17_Joueur J2 ON MS.IdJ1=J2.IdJoueur ;

--Jointure Externe left join 
SELECT MS.IdMatch ,MS.MatchCategorie , J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
LEFT JOIN P17_Joueur J2 ON MS.IdJ2=J2.IdJoueur ;

-- Produit cartesien + restriction 
-- la meme chose que jointure interne avec where mais c'est MatchSimple x Joueur x joueur 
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

  /* Les quatre syntaxes (Jointure interne WHERE, JOIN...ON, Produit Cartésien + restriction, et LEFT JOIN) 
  aboutissent à des plans d'exécution qui sont, pour l'essentiel, équivalents en performance dans le cas de 
  jointures internes basées sur des clés étrangères bien indexées. L'Optimiseur de Requête réécrit généralement 
  es syntaxes archaïques (WHERE) et le Produit Cartésien en l'équivalent JOIN...ON pour appliquer des algorithmes
   rapides (comme le Hash Join). Par conséquent, il n'y a pas de différence de temps significative. La Jointure Externe 
   (LEFT JOIN) est techniquement légèrement plus coûteuse car l'optimiseur doit garantir que toutes les lignes de la 
   table de gauche sont conservées, impliquant une surcharge pour insérer des valeurs NULL là où les correspondances 
   manquent. En conclusion, la syntaxe JOIN...ON est la meilleure pratique car elle est la plus lisible, maintient les 
   conditions de jointure et de filtrage séparées, et garantit l'accès aux algorithmes d'optimisation sans risque d'erreurs d'exécution.
   */

--------------3--------------------------------------
---- UNION: Récupérer la liste distincte de tous les joueurs ayant participé à au moins un match simple ou un match double.
SELECT DISTINCT Jnom ,Jprenom 
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 From P17_MatchSimple
UNION
    SELECT IdJ2 From P17_MatchSimple
UNION
    SELECT IdJoueurA1 FROM P17_MatchDouble
UNION 
    SELECT IdJoueurA2 FROM P17_MatchDouble
UNION
    SELECT IdJoueurB1 FROM P17_MatchDouble
UNION 
    SELECT IdJoueurB2 FROM P17_MatchDouble) ;

----INTERSECT — Joueurs ayant participé à la fois en simple ET en double
SELECT DISTINCT Jnom ,Jprenom 
FROM P17_Joueur
WHERE IdJoueur IN (
   (SELECT IdJ1 From P17_MatchSimple
UNION 
    SELECT IdJ2 From P17_MatchSimple )
INTERSECT
    (SELECT IdJoueurA1 FROM P17_MatchDouble 
UNION
    SELECT IdJoueurA2 FROM P17_MatchDouble
UNION
    SELECT IdJoueurB1 FROM P17_MatchDouble
UNION 
    SELECT IdJoueurB2 FROM P17_MatchDouble)
 ) ;

----EXCEPT — Joueurs ayant fait du simple mais jamais du double
SELECT DISTINCT Jnom ,Jprenom 
FROM P17_Joueur
WHERE IdJoueur IN (
   (SELECT IdJ1 From P17_MatchSimple
UNION 
    SELECT IdJ2 From P17_MatchSimple )
EXCEPT
    (SELECT IdJoueurA1 FROM P17_MatchDouble 
UNION
    SELECT IdJoueurA2 FROM P17_MatchDouble
UNION
    SELECT IdJoueurB1 FROM P17_MatchDouble
UNION 
    SELECT IdJoueurB2 FROM P17_MatchDouble)
 ) ;


------------4----------------------------

---A/ Trouver le tournoi le plus long (durée max)
SELECT TNom, DateDebut, DateFin 
FROM P17_TOURNOI
WHERE (DateFin-DateDebut) =
    (SELECT MAX(DateFin-DateDebut) FROM P17_TOURNOI)
;

--B/ Trouver les joueurs ayant joué dans un tournoi en France.
SELECT JNom, JPrenom
FROM P17_Joueur
WHERE IdJoueur IN (
    SELECT IdJ1 FROM P17_MatchSimple MS JOIN P17_TOURNOI T ON T.IdTournoi = MS.IdTournoi
    WHERE T.TPays = 'France'
    UNION
    SELECT IdJ2 FROM P17_MatchSimple MS JOIN P17_Tournoi T ON T.IdTournoi = MS.IdTournoi
    WHERE T.TPays = 'France'
);

--C/ Compter le nombre total de matchs simples par joueur
SELECT 
    J.IdJoueur,
    J.JNom,
    J.JPrenom,
    (SELECT COUNT(*)
        FROM P17_MatchSimple MS
        WHERE MS.IdJ1 = J.IdJoueur OR MS.IdJ2 = J.IdJoueur
    ) AS NbMatchs
FROM P17_Joueur J;

--D/ Trouver le nom et prénom du joueur ayant le score maximal de sets en match simple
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
                -- Sous trouve le score final maximal 
                SELECT
                    MAX(ScoreFinalJ1)
                FROM
                   P17_Score_MatchSimple
            )
   );

--E/ Afficher le nom et le prénom de tous les joueurs qui ont participé à au moins un match simple dans le tournoi 
SELECT
    j.JNom,
    j.JPrenom
FROM
    P17_Joueur j
WHERE
    EXISTS (
        -- La sous-requête vérifie, pour chaque joueur 'j', s'il existe un matchqui remplit les deux conditions ci-dessous.
        SELECT
            1
        FROM
            P17_MatchSimple ms
        WHERE
            -- 1.Le match appartient au tournoi donné 
            ms.IdTournoi = 10
            
            -- 2. Le joueur 'j' est impliqué dans ce match
            AND (ms.IdJ1 = j.IdJoueur OR ms.IdJ2 = j.IdJoueur) 
            
    );

--/F Trouver les matchs où le score du joueur 1 est supérieur à n’importe quel score de joueur 2.
SELECT IdMatch, IdJ1, ScoreJ1
FROM P17_MatchSimple
WHERE ScoreJ1 > ALL (
    SELECT ScoreJ2 FROM P17_MatchSimple
);

--/G Trouver les tournois se finissent apres date de debut des tournoi de chine 
SELECT
    TNom,
    DateFin
FROM
    P17_Tournoi
WHERE
    DateFin > ANY (
        -- Sous-requête : Récupère la liste des dates de début des tournois en France
        SELECT
            DateDebut
        FROM
            P17_Tournoi
        WHERE
            TPays = 'Chine'
    )
ORDER BY
    DateFin DESC;



-------5---------------------
--Lister le nom et prénom des joueurs qui ont participé à des matchs simples ayant eu lieu dans la ville de 'Paris'.

--VERSION JOINTURE 
SELECT DISTINCT
    j.JNom,
    j.JPrenom
FROM
    P17_Joueur j
INNER JOIN
    P17_MatchSimple ms ON j.IdJoueur = ms.IdJ1 OR j.IdJoueur = ms.IdJ2
INNER JOIN
    P17_TOURNOI t ON ms.IdTournoi = t.IdTournoi
WHERE
    t.TVille = 'Paris';


--VERSION SOUS REQUETTE 
SELECT
    JNom,
    JPrenom
FROM
    P17_Joueur
WHERE
    IdJoueur IN (
        -- Liste de tous les joueurs  des matchs à Paris
        SELECT
            IdJ1
        FROM
            P17_MatchSimple
        WHERE
            IdTournoi IN (
                SELECT
                    IdTournoi
                FROM
                    P17_Tournoi
                WHERE
                    TVille = 'Chine'
            )
        UNION
        SELECT
            IdJ2
        FROM
            P17_MatchSimple
        WHERE
            IdTournoi IN (
                SELECT
                    IdTournoi
                FROM
                    P17_Tournoi
                WHERE
                    TVille = 'Chine'
            )
    );

--Le JOIN est plus efficace car il permet à l'optimiseur du SGBD de minimiser le coût I/O en utilisant des algorithmes spécialisés (comme le Hash Join)
-- pour lier directement les tables, tandis que le IN risque de générer une liste intermédiaire coûteuse 
--en mémoire de travail et en temps CPU pour la vérification d'appartenance.

----------6--------------
----\A Calculer le nombre total de tournois enregistrés dans la base de données.
SELECT
    COUNT(*) AS NombreTotalTournois
FROM
    P17_Tournoi;

--\B Déterminer le score maximal de points obtenu par le joueur dont l'ID est 10
SELECT
    -- Utilise la fonction MAX pour trouver la valeur maximale parmi tous les scores de sets
    MAX(
        
        (
            SELECT MAX(Score)
            FROM (
                SELECT sms.ScoreJ1Set1 AS Score FROM P17_Score_MatchSimple sms WHERE ms.IdJ1 = 1
                UNION ALL
                SELECT sms.ScoreJ1Set2 AS Score FROM P17_Score_MatchSimple sms WHERE ms.IdJ1 =1
                UNION ALL
                SELECT sms.ScoreJ1Set3 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ1 =1
                UNION ALL
                SELECT sms.ScoreJ1Set4 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ1 =1
                UNION ALL
                SELECT sms.ScoreJ1Set5 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ1 =1
                UNION ALL
                SELECT sms.ScoreJ2Set1 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ2 =1
                UNION ALL
                SELECT sms.ScoreJ2Set2 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ2=1
                UNION ALL
                SELECT sms.ScoreJ2Set3 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ2 = 1
                UNION ALL
                SELECT sms.ScoreJ2Set4 AS Score FROM P17_Score_MatchSimple sms WHERE ms.IdJ2 =1
                UNION ALL
                SELECT sms.ScoreJ2Set5 AS Score FROM P17_Score_MatchSimple  sms WHERE ms.IdJ2 =1
            ) AS TousLesScoresSets
        )
    ) AS ScoreMaximalSet
FROM
    P17_MatchSimple ms
WHERE
    ms.IdJ1 =1 OR ms.IdJ2 = 1;





----------------7----------------

--Afficher le nombre de matchs simples joués par catégorie homme et femme 
SELECT
    MatchCategorie,
    COUNT(IdMatch) AS NombreDeMatchs
FROM
    P17_MatchSimple
GROUP BY
    MatchCategorie;

--Calculer le nombre total de joueurs par pays.
SELECT
    JPays,
    COUNT(IdJoueur) AS NombreDeJoueurs
FROM
    P17_Joueur
GROUP BY
    JPays
ORDER BY
    NombreDeJoueurs DESC;


-------------8---------------
--Afficher les pays qui comptent plus de 5 joueurs enregistrés.
SELECT
    JPays,
    COUNT(IdJoueur) AS NombreDeJoueurs
FROM
    P17_Joueur
GROUP BY
    JPays
HAVING
    COUNT(IdJoueur) > 5; -- Le filtre est appliqué après l'agrégation


--Afficher les identifiants des tournois pour lesquels au moins 5 matchs simples ont été joués.
SELECT
    IdTournoi,
    COUNT(IdMatch) AS NombreDeMatchs
FROM
    P17_MatchSimple
GROUP BY
    IdTournoi
HAVING
    COUNT(IdMatch) >= 2; 

-------------9-----------------

--Trouver toutes les paires de joueurs qui ont formé une équipe de double (Équipe A ou Équipe B) dans un match donnéSELECT DISTINCT
SELECT DISTINCT
    MD.IdMatch,
    JA1.JNom AS NomJoueurA1,
    JA1.JPrenom AS PrenomJoueurA1,
    JA2.JNom AS NomJoueurA2,
    JA2.JPrenom AS PrenomJoueurA2,
    'Equipe A' AS Role
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JA1 ON MD.IdJoueurA1 = JA1.IdJoueur -- Auto-jointure 1 : Récupérer le nom du Joueur A1
INNER JOIN
    P17_Joueur  JA2 ON MD.IdJoueurA2 = JA2.IdJoueur -- Auto-jointure 2 : Récupérer le nom du Joueur A2
UNION ALL 
-- Ajoutez l'équipe B de la même manière pour lister toutes les paires
SELECT DISTINCT
    MD.IdMatch,
    JB1.JNom AS NomJoueurB1,
    JB1.JPrenom AS PrenomJoueurB1,
    JB2.JNom AS NomJoueurB2,
    JB2.JPrenom AS PrenomJoueurB2,
    'Equipe B' AS Role
FROM
    P17_MatchDouble MD
INNER JOIN
    P17_Joueur JB1 ON MD.IdJoueurB1 = JB1.IdJoueur --Récupérer le nom du Joueur B1
INNER JOIN
    P17_Joueur JB2 ON MD.IdJoueurB2 = JB2.IdJoueur --Récupérer le nom du Joueur B2
ORDER BY
    IdMatch ;


-----------10-------------------------------

--Afficher le score final des sets du Joueur 1 pour chaque match, et la moyenne des scores de J1 uniquement pour les matchs de la même catégorie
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


--Afficher, pour chaque tournoi, le nom du tournoi qui a eu lieu immédiatement avant lui
SELECT
    TNom AS TournoiActuel,
    DateDebut,
    
  
    LAG(TNom, 1) OVER (
        ORDER BY DateDebut ASC -- L'ordre est obligatoire pour savoir quelle ligne est "la précédente"
    ) AS TournoiPrecedent
FROM
    P17_Tournoi
ORDER BY
    DateDebut;


--Fournir une liste complète de tous les joueurs, chaque joueur ayant un numéro de classement  qui reflète sa position dans l'ordre alphabétique global de la table.
SELECT
    JNom,
    JPrenom,
    Jsexe,
    
    -- DENSE_RANK attribue un rang, sans sauter de numéro en cas d'égalité
    DENSE_RANK() OVER (
        PARTITION BY JSEXE -- Le rang est réinitialisé pour chaque catégorie (DH, DF)
        ORDER BY JNom ASC       --  Le classement se fait par ordre alphabétique du nom
    ) AS RangAlphabetique
FROM
    P17_Joueur
ORDER BY
    Jsexe, RangAlphabetique;