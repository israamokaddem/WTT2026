--Afficher les matchs simples avec le nom des deux joueurs 
---------1----------------------------



-------2-----------
--Afficher les matchs simples avec le nom des deux joueurs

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


--Afficher les matchs simples avec le score détaillé

--Jointure interne avec where
SELECT SM.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
FROM  P17_MatchSimple MS, P17_Joueur J1 ,P17_Joueur J2 , P17_Score_MatchSimple SMS
WHERE MS.IdMatch = SMS.IdMatch
AND SMS.IdJ1 = J1.IdJoueur
AND SMS.IdJ2 = J2.IdJoueur;

--Jointure  interne  explicite 
SELECT  SM.IdMatch ,J1.Jnom , J2.Jnom , SMS.ScoreFinalJ1 ,SMS.ScoreFinalJ2 
JOIN P17_MatchSimple MS 