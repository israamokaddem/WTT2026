--une vue qui recupere les matchs simples  ,leurs infos ,le nom des joueurs , et les vainqueurs 
CREATE VIEW P17_VueDetailMatchS AS
SELECT 
    ms.IdMatch ,
    ms.MatchCategorie AS Categorie,
    T.TNom AS Tournoi ,
    T.Tville AS Ville ,
    T.Tpays As Pays ,
    J1.JNom || '' '' || J1.JPrenom AS Joueur1 ,
    J2.JNom || '' '' ||   J2.JPrenom AS Joueur2 
FROM P17_MatchSimple ms 
JOIN P17_Tournoi T ON T.IdMatch = ms.IdMatch
JOIN P17_Joueur J1 ON J1.IdJoueur = ms.IdJ1
JOIN P17_Joueur J2 ON J2.IdJoueur = ms.IdJ2 ;
   

--Une vue qui recupere les scores des matchs simples , leurs joueurs par le nom et prenom .
--Cette vue permet a l'utilisateur de savoir qui joue dans un match par le nom plutot que le Id vu qu' il a pas acces au tableau jouer il ne saura 
--pas qui joue 
CREATE VIEW P17_VueMatchScoreSimples AS
SELECT 
    ms.IdMatch,
    J1.JNom || '' '' ||  J1.JPrenom AS Joueur1 ,
    J2.JNom || '' '' ||   J2.JPrenom AS Joueur2 
    sms.ScoreJ1Set1, sms.ScoreJ2Set1,
    sms.ScoreJ1Set2, sms.ScoreJ2Set2,
    sms.ScoreJ1Set3, sms.ScoreJ2Set3,
    sms.ScoreJ1Set4, sms.ScoreJ2Set4,
    sms.ScoreJ1Set5, sms.ScoreJ2Set5,
    sms.ScoreJ1Set6, sms.ScoreJ2Set6,
    sms.ScoreJ1Set7, sms.ScoreJ2Set7,
    sms.ScoreFinalJ1,
    sms.ScoreFinalJ2
FROM MatchSimple ms
JOIN P17_Joueur J1 ON J1.IdJoueur = ms.IdJ1
JOIN P17_Joueur J2 ON J2.IdJoueur = ms.IdJ2
JOIN P17_Score_MatchSimple sms ON sms.IdMatch = ms.IdMatch;

--le nombre de match jouees par chaque joueur  et gagnes 
CREATE VIEW P17_VueStatJoueurS AS
SELECT 
    j.IdJoueur,
    j.JNom,
    j.JPrenom,
    j.JPays,
    COUNT(ms.IdMatch) AS NbMatchs,
    SUM(
        CASE 
            WHEN (ms.IdJ1 = j.IdJoueur AND ms.ScoreJ1 > ms.ScoreJ2)
              OR (ms.IdJ2 = j.IdJoueur AND ms.ScoreJ2 > ms.ScoreJ1)
            THEN 1 ELSE 0 
        END
    ) AS NbVictoires
FROM P17_Joueur j
LEFT JOIN P17_MatchSimple ms 
    ON j.IdJoueur = ms.IdJ1 OR j.IdJoueur = ms.IdJ2 ;

