CREATE OR REPLACE PROCEDURE P17_OrigineJoueur( id INTEGER, pays VARCHAR)  AS $$
BEGIN
    UPDATE P17_Joueur
    SET JPays = pays
    WHERE IdJoueur = id;
    
    IF NOT FOUND THEN
        RAISE NOTICE 'Aucun joueur trouvé avec IdJoueur = %', id;
    ELSE
        RAISE NOTICE 'Pays mis à jour pour le joueur %', id;
    END IF;
END;
$$ LANGUAGE plpgsql ;

2--
CREATE OR REPLACE FUNCTION P17_VainqueurDuMatchS( idm INTEGER ) RETURN INTEGER AS $$
DECLARE 
     Idj INTEGER ;
BEGIN 
    SELECT J.IdJoueur INTO Idj
    FROM P17_Joueur J ,P17_MatchSimple MS
    WHERE MS.IdMatch = idm 
        AND (
             (ms.IdJ1 = j.IdJoueur AND ms.ScoreJ1 > ms.ScoreJ2)
          OR (ms.IdJ2 = j.IdJoueur AND ms.ScoreJ2 > ms.ScoreJ1)
            );

    IF Idj IS NULL THEN
        RAISE EXCEPTION 'Impossible de déterminer le vainqueur pour le match IdMatch = %. Le match est introuvable ou le score est égal.', idm;
    END IF;

    return Idj ;
End;
$$ LANGUAGE plpgsql ;

3--
CREATE OR REPLACE FUNCTION P17_JoueursFemmes()
RETURNS TABLE (
    IdJoueur INTEGER,
    JNom VARCHAR,
    JPrenom VARCHAR,
    JPays VARCHAR,
    JCategorie VARCHAR
)
AS $$
BEGIN
    RETURN QUERY
    SELECT IdJoueur, JNom, JPrenom, JPays, JCategorie
    FROM P17_Joueur
    WHERE JCategorie IN ('SF', 'DF');   -- toutes les femmes

END;
$$ LANGUAGE plpgsql ;

--4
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
    
    -- Variable pour le résultat
   joueur_resultat P17_Joueur%ROWTYPE;
   joueur_trouve BOOLEAN := FALSE;

BEGIN
    IF pays_cible IS NULL 
    THEN
        RAISE EXCEPTION 'Le paramètre pays_cible ne peut pas être NULL.';
    END IF
    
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

            


