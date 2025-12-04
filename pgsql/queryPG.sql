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