--Afficher les matchs simples avec le nom des deux joueurs 
---------1----------------------------



-------2-----------
--1/ Afficher les matchs simples avec le nom des deux joueurs

--Jointure interne avec where
SELECT MS.IdMatch ,MS.MatchCategorie ,Ms.Datedebut, J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS , P17_Joueur J1, P17_Joueur J2  
WHERE MS.IdJ1=J1.IdJoueur AND MS.IdJ2=J2.IdJoueur ;

 -- Jointure  interne  explicite 
SELECT MS.IdMatch ,MS.MatchCategorie ,Ms.Datedebut, J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
JOIN P17_Joueur ON MS.IdJ1=J1.IdJoueur ;

--Jointure Externe left join 
SELECT MS.IdMatch ,MS.MatchCategorie ,Ms.Datedebut, J1.Jnom , J2.Jnom 
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 on MS.IdJ1=J1.IdJoueur 
LEFT JOIN P17_Joueur ON MS.IdJ2=J2.IdJoueur ;

-- Produit cartesien + restriction 
-- la meme chose que jointure interne avec where mais c'est MatchSimple x Joueur x joueur 
SELECT MS.IdMatch, MS.DateMatch, J1.JNom, J2.JNom
FROM MatchSimple MS
     , Joueur J1
     , Joueur J2
WHERE MS.IdJ1 = J1.IdJoueur 
  AND MS.IdJ2 = J2.IdJoueur;



--2/ Afficher les matchs simples avec le score détaillé

--Jointure interne avec where
SELECT SM.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
FROM  P17_MatchSimple MS, P17_Joueur J1 ,P17_Joueur J2 , P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
AND MS.IdJ1 = J1.IdJoueur
AND MS.IdJ2 = J2.IdJoueur;

--Jointure  interne  explicite 
SELECT  SM.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
FROM  P17_MatchSimple MS
JOIN P17_Score_MatchSimple SMS ON MS.IdMatch = SMS.IdMatch
JOIN P17_Joueur J1 ON MS.IdJ1=J1.IdJoueur
JOIN P17_Joueur J2 ON MS.IdJ2.IdJoueur;

--Jointure Externe left join 
SELECT MS.IdMatch, J1.JNom, J2.JNom, SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM P17_MatchSimple MS
LEFT JOIN P17_Joueur J1 ON MS.IdJ1 = J1.IdJoueur
LEFT JOIN P17_Joueur J2 ON MS.IdJ2 = J2.IdJoueur
LEFT JOIN P17_Score_MatchSimple SMS ON SMS.IdMatch = MS.IdMatch;

--Produit cartesien + restriction
SELECT MS.IdMatch, J1.JNom, J2.JNom,
       SMS.ScoreFinalJ1, SMS.ScoreFinalJ2
FROM MatchSimple MS, Joueur J1, Joueur J2, ScoreMatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
  AND MS.IdJ1 = J1.IdJoueur
  AND MS.IdJ2 = J2.IdJoueur;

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
    SELECT IdJ2 FROM P17_MatchSimple MS JOIN P17_TOURNOITournoi T ON T.IdTournoi = MS.IdTournoi
    WHERE T.TPays = 'France'
);

--C/ Compter le nombre total de matchs simples par joueur
SELECT 
    J.IdJoueur,
    J.JNom,
    J.JPrenom,
    (SELECT COUNT(*)
        FROM P17_MatchSimple MS
        WHERE MS.IdJ1 = J.IdJoueur
    ) AS NbMatchs
FROM P17_Joueur J;

--D/ Trouver le nom et prénom du joueur ayant le plus grand nombre de victoires en match simple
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
            MatchSimple ms
        INNER JOIN
            ScoreMatchSimple sms ON ms.IdMatch = sms.IdMatch
        WHERE
            sms.ScoreFinalJ1 = (
                -- Sous trouve le score final maximal 
                SELECT
                    MAX(ScoreFinalJ1)
                FROM
                    ScoreMatchSimple
            )
   );

--E/


--/F Trouver les matchs où le score du joueur 1 est supérieur à n’importe quel score de joueur 2.
SELECT IdMatch, IdJ1, ScoreJ1
FROM MatchSimple
WHERE ScoreJ1 > ANY (
    SELECT ScoreJ2 FROM MatchSimple
);

--/G Trouver le joueur qui a gagne le plus grand score de match simples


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
    Joueur
WHERE
    IdJoueur IN (
        -- Liste de tous les joueurs (J1 et J2) des matchs à Paris
        SELECT
            IdJ1
        FROM
            MatchSimple
        WHERE
            IdTournoi IN (
                SELECT
                    IdTournoi
                FROM
                    Tournoi
                WHERE
                    TVille = 'Paris'
            )
        UNION
        SELECT
            IdJ2
        FROM
            MatchSimple
        WHERE
            IdTournoi IN (
                SELECT
                    IdTournoi
                FROM
                    Tournoi
                WHERE
                    TVille = 'Paris'
            )
    );


