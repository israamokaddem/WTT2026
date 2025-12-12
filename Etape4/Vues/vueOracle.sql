/*
--------------------------------------------------------------------------------
Vue 1 : P17_VueDetailMatchS
Cette vue récupère les informations des matchs simples, 
le nom des joueurs et les informations du tournoi.
--------------------------------------------------------------------------------
*/
CREATE OR REPLACE VIEW P17_VueDetailMatchS AS
SELECT 
    ms.IdMatch,
    ms.MatchCategorie AS Categorie,
    T.TNom AS Tournoi,
    T.Tville AS Ville,
    T.Tpays AS Pays,
    J1.JNom || ' ' || J1.JPrenom AS Joueur1,
    J2.JNom || ' ' || J2.JPrenom AS Joueur2
FROM P17_MatchSimple ms
JOIN P17_Tournoi T ON T.IdTournoi = ms.IdTournoi
JOIN P17_Joueur J1 ON J1.IdJoueur = ms.IdJ1
JOIN P17_Joueur J2 ON J2.IdJoueur = ms.IdJ2;

/*
--------------------------------------------------------------------------------
Vue 2 : P17_VueMatchScoreSimples
Cette vue permet de voir les scores des matchs simples
avec le nom complet des joueurs. 
Utile pour les utilisateurs qui n'ont pas accès aux IDs des joueurs.
--------------------------------------------------------------------------------
*/
CREATE OR REPLACE VIEW P17_VueMatchScoreSimples AS
SELECT 
    ms.IdMatch,
    J1.JNom || ' ' || J1.JPrenom AS Joueur1,
    J2.JNom || ' ' || J2.JPrenom AS Joueur2,
    sms.ScoreJ1Set1, sms.ScoreJ2Set1,
    sms.ScoreJ1Set2, sms.ScoreJ2Set2,
    sms.ScoreJ1Set3, sms.ScoreJ2Set3,
    sms.ScoreJ1Set4, sms.ScoreJ2Set4,
    sms.ScoreJ1Set5, sms.ScoreJ2Set5,
    sms.ScoreJ1Set6, sms.ScoreJ2Set6,
    sms.ScoreJ1Set7, sms.ScoreJ2Set7,
    sms.ScoreFinalJ1,
    sms.ScoreFinalJ2
FROM P17_MatchSimple ms
JOIN P17_Joueur J1 ON J1.IdJoueur = ms.IdJ1
JOIN P17_Joueur J2 ON J2.IdJoueur = ms.IdJ2
JOIN P17_Score_MatchSimple sms ON sms.IdMatch = ms.IdMatch;

/*
--------------------------------------------------------------------------------
Vue 3 : P17_VueStatJoueurS
Cette vue calcule le nombre de matchs joués et gagnés par chaque joueur.
- NbMatchs : nombre total de matchs joués
- NbVictoires : nombre de matchs remportés
--------------------------------------------------------------------------------
*/
CREATE OR REPLACE VIEW P17_VueStatJoueurS AS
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
    ON j.IdJoueur = ms.IdJ1 OR j.IdJoueur = ms.IdJ2
GROUP BY j.IdJoueur, j.JNom, j.JPrenom, j.JPays;
