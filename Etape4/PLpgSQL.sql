/*-----------------------------------------------------------------------------------------------------------------
                                  VUES
---------------------------------------------------------------------------------------------------------------- */

--une vue qui recupere les matchs simples  ,leurs infos ,le nom des joueurs , et les vainqueurs 
CREATE VIEW P17_VueDetailMatchS AS
SELECT 
    ms.IdMatch ,
    ms.MatchCategorie AS Categorie,
    T.TNom AS Tournoi ,
    T.Tville AS Ville ,
    T.Tpays As Pays ,
    J1.JNom ||' ' || J1.JPrenom AS Joueur1 ,
    J2.JNom || ' ' || J2.JPrenom AS Joueur2 
FROM P17_MatchSimple ms 
JOIN P17_Tournoi T ON T.IdTournoi = ms.IdTournoi
JOIN P17_Joueur J1 ON J1.IdJoueur = ms.IdJ1
JOIN P17_Joueur J2 ON J2.IdJoueur = ms.IdJ2 ;
   

--Une vue qui recupere les scores des matchs simples , leurs joueurs par le nom et prenom .
--Cette vue permet a l'utilisateur de savoir qui joue dans un match par le nom plutot que le Id vu qu' il a pas acces au tableau jouer il ne saura 
--pas qui joue 
CREATE VIEW P17_VueMatchScoreSimples AS
SELECT 
    ms.IdMatch,
    J1.JNom || ' '||  J1.JPrenom AS Joueur1 ,
    J2.JNom || ' ' ||   J2.JPrenom AS Joueur2 ,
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
    ON j.IdJoueur = ms.IdJ1 OR j.IdJoueur = ms.IdJ2 
GROUP BY j.IdJoueur, j.JNom, j.JPrenom, j.JPays ;


/*-----------------------------------------------------------------------------------------------------------------
                                  --  Procedure ,fonctions 
----------------------------------------------------------------------------------------------------------------*/


--1 Procedure qui met à jour le pays d'origine d'un joueur spécifique
CREATE OR REPLACE PROCEDURE P17_OrigineJoueur( id INTEGER, pays VARCHAR)  AS $$
BEGIN
    UPDATE P17_Joueur 
    SET JPays = pays -- Affecte la valeur du paramètre 'pays' à la colonne JPays
    WHERE IdJoueur = id; --Filtre sur l'identifiant du joueur passé en paramètre
    
    -- Vérifie si l'instruction UPDATE a affecté au moins une ligne.
    IF NOT FOUND THEN
        -- Si aucune ligne n'a été trouvée lève une notice
        RAISE NOTICE 'Aucun joueur trouvé avec IdJoueur = %', id;
    ELSE
        -- Si la mise à jour a réussi, lève une notice.
        RAISE NOTICE 'Pays mis à jour pour le joueur %', id;
    END IF;
END;
$$ LANGUAGE plpgsql ;






--2 Déterminer l'identifiant du joueur vainqueur d'un match simple (MS).
-- Paramètre d'entrée: idm (INTEGER) = L'identifiant du match simple 
-- Valeur de retour: INTEGER = L'identifiant du joueur vainqueur (IdJoueur).
CREATE OR REPLACE FUNCTION P17_VainqueurDuMatchS(idm INTEGER) RETURNS INTEGER AS $$
DECLARE
    -- Déclaration d'une variable locale pour stocker le résultat de la requête (l'Id du vainqueur).
    Idj INTEGER ;
BEGIN 
  --trouver un IdJoueur correspondant aux critères et stocke ce résultat dans la variable Idj.
    SELECT J.IdJoueur INTO Idj
    FROM P17_Joueur J ,P17_MatchSimple MS
    WHERE MS.IdMatch = idm 
        AND (
             --Le joueur J est IdJ1 ET son score (ScoreJ1) est strictement supérieur à ScoreJ2.
             (ms.IdJ1 = j.IdJoueur AND ms.ScoreJ1 > ms.ScoreJ2)
             --Le joueur J est IdJ2 ET son score (ScoreJ2) est strictement supérieur à ScoreJ1.
        OR (ms.IdJ2 = j.IdJoueur AND ms.ScoreJ2 > ms.ScoreJ1)
            );
    
    --Si la requête SELECT INTO n'a retourné aucune ligne, Idj sera NULL
    IF Idj IS NULL THEN
        RAISE EXCEPTION 'Impossible de déterminer le vainqueur pour le match IdMatch = %. Le match est introuvable ou le score est égal.', idm;
    END IF;
   -- Si un IdJoueur a été trouvé, il est retourné comme résultat de la fonction.
    return Idj ;
End;
$$ LANGUAGE plpgsql ;







--3 Récupérer l'ensemble des joueurs classés dans les catégories féminines
CREATE OR REPLACE FUNCTION P17_JoueursFemmes() 
--La fonction retourne un ensemble de lignes de TABLE
RETURNS TABLE (
    IdJoueur INTEGER,
    JNom VARCHAR,
    JPrenom VARCHAR,
    JPays VARCHAR,
    JCategorie VARCHAR
)
AS $$
BEGIN
  -- Utilise RETURN QUERY pour exécuter une requête SQL SELECT et retourner les lignes résultantes comme sortie de la fonction.
    RETURN QUERY
    SELECT IdJoueur, JNom, JPrenom, JPays, JCategorie
    FROM P17_Joueur
    WHERE JCategorie IN ('SF', 'DF');   -- toutes les femmes

END;
$$ LANGUAGE plpgsql ;






--4 Fonction qui retourne la liste des joueurs appartenant à un pays donné.
-- En Utilisant un curseur explicite pour un traitement ligne par ligne.
CREATE OR REPLACE FUNCTION P17_AfficherJoueursParPays(pays_cible VARCHAR)
RETURNS SETOF P17_Joueur AS $$
DECLARE

    JoueursCursor CURSOR (cible VARCHAR) FOR
        SELECT IdJoueur, JNom, JPrenom, JPays, JCategorie
        FROM P17_Joueur
        WHERE JPays = cible
        ORDER BY JNom, JPrenom;
    
    -- Variable pour stocker les enregistrements au fur et à mesure de l'itération
    joueur_enregistrement P17_Joueur%ROWTYPE;
    
    --Variable pour stocker le résultat avant d'être retourné par RETURN NEXT.
   joueur_resultat P17_Joueur%ROWTYPE;
   joueur_trouve BOOLEAN := FALSE;

BEGIN
    IF pays_cible IS NULL 
    THEN
        RAISE EXCEPTION 'Le paramètre pays_cible ne peut pas être NULL.';
    END IF;
    
    --Vérification de l'existence de données pour le pays cible
    IF NOT EXISTS (SELECT 1 FROM P17_Joueur WHERE JPays = pays_cible) 
    THEN
        RAISE NOTICE 'Aucun joueur trouvé pour le pays : %', pays_cible;
        RETURN;  -- retourne un résultat vide
    END IF;

   -- 1. Ouvrir le curseur en lui passant le paramètre de la fonction (pays_cible)
    OPEN JoueursCursor(cible := pays_cible);
    LOOP
        -- Récupérer l'enregistrement suivant dans la variable joueur_enregistrement
        FETCH JoueursCursor INTO joueur_enregistrement;
       
        EXIT WHEN NOT FOUND;
        joueur_resultat := joueur_enregistrement;
        RETURN NEXT joueur_resultat;

    END LOOP;
   
    -- 4. Fermer le curseur
    CLOSE JoueursCursor;
    
    RETURN; -- Termine la fonction SETOF

END;
$$ LANGUAGE plpgsql;


/*-----------------------------------------------------------------------------------------------------------------
                                  --  Trigger 
----------------------------------------------------------------------------------------------------------------*/

--Trigger 1 
CREATE OR REPLACE FUNCTION P17_trg_set_match_categorie()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    sexe_joueur VARCHAR;
BEGIN
    -- Récupérer le sexe du joueur 1
    SELECT JCategorie
    INTO sexe_joueur
    FROM P17_Joueur
    WHERE IdJoueur = NEW.IdJ1;

    -- Déterminer la catégorie du match
    IF sexe_joueur = 'H' THEN
        NEW.MatchCategorie := 'SH';   -- Simple Homme
    ELSE
        NEW.MatchCategorie := 'SF';   -- Simple Femme
    END IF;

    RETURN NEW;
END;
$$;


-- ajouter deja une colonne 
ALTER TABLE p17_Tournoi ADD COLUMN NbMatchsSimples INTEGER DEFAULT 0;
--Trigger 2
-- Rôle:Incrémenter le compteur de matchs joués dans la table P17_StatistiquesJoueur.
CREATE OR REPLACE FUNCTION P17_MettreAJourNbMatchs()
RETURNS TRIGGER AS $$
BEGIN
    -- 1. Traitement du Joueur 1 (NEW.IdJ1)
    -- Incrémente le compteur de matchs joués pour le Joueur 1.
    UPDATE P17_StatistiquesJoueur
    SET NbMatchsSimplesJoues = NbMatchsSimplesJoues + 1
    WHERE IdJoueur = NEW.IdJ1;
    
    -- 2. Traitement du Joueur 2 (NEW.IdJ2)
    -- Incrémente le compteur de matchs joués pour le Joueur 2.
    UPDATE P17_StatistiquesJoueur
    SET NbMatchsSimplesJoues = NbMatchsSimplesJoues + 1
    WHERE IdJoueur = NEW.IdJ2;
    
    -- Retourne NEW pour permettre mise à jour du match lui-même.
    RETURN NEW; 
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER P17_set_match_categorie
BEFORE INSERT OR UPDATE ON P17_MatchSimple
FOR EACH ROW
EXECUTE FUNCTION P17_trg_set_match_categorie();


CREATE OR REPLACE TRIGGER P17_trg_Compteur_Matchs
AFTER UPDATE ON P17_MatchSimple
FOR EACH ROW -- <<< Le trigger s'exécute une fois par ligne modifiée.
EXECUTE FUNCTION P17_MettreAJourNbMatchs();


            


