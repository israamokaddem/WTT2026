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
CREATE OR REPLACE FUNCTION P17_VainqueurDuMatchS( idm INTEGER ) RETURN INTEGER AS $$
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
    END IF
    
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

            


