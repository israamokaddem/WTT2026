

-- Procédure pour ajouter un joueur
CREATE OR REPLACE PROCEDURE P17_AjouterJoueur(
    p_Jprenom VARCHAR(50),
    p_Jnom VARCHAR(50),
    p_Jpays VARCHAR(50),
    p_Jsexe CHAR(1)
)
AS $$
DECLARE
    v_max_id INT;
    v_error_message TEXT;
BEGIN
    -- Validation des paramètres d'entrée
    IF p_Jprenom IS NULL OR p_Jprenom = '' THEN
        RAISE EXCEPTION 'Le prénom ne peut pas être vide';
    END IF;
    
    IF p_Jnom IS NULL OR p_Jnom = '' THEN
        RAISE EXCEPTION 'Le nom ne peut pas être vide';
    END IF;
    
    IF p_Jsexe NOT IN ('h', 'f') THEN
        RAISE EXCEPTION 'Le sexe doit être "h" ou "f" (valeur reçue: %)', p_Jsexe;
    END IF;
    
    -- Trouver le prochain ID disponible
    BEGIN
        SELECT COALESCE(MAX(IdJoueur), 0) + 1 INTO v_max_id
        FROM P17_Joueur;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de la recherche du prochain ID: %', SQLERRM;
    END;
    
    -- Insertion du joueur
    BEGIN
        INSERT INTO P17_Joueur (IdJoueur, Jprenom, Jnom, Jpays, Jsexe)
        VALUES (v_max_id, p_Jprenom, p_Jnom, p_Jpays, p_Jsexe);
        
        RAISE NOTICE 'Joueur ajouté avec succès: % % (ID: %)', p_Jprenom, p_Jnom, v_max_id;
        
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
    END;
    
END;
$$ LANGUAGE plpgsql;


-- Fonction qui compte les matchs d'un joueur

CREATE OR REPLACE FUNCTION P17_NombreMatchsJoueur(p_IdJoueur INT)
RETURNS INT
AS $$
DECLARE
    v_nombre INT;
    v_error_message TEXT;
BEGIN
    -- Validation du paramètre
    IF p_IdJoueur IS NULL OR p_IdJoueur <= 0 THEN
        RAISE EXCEPTION 'L''ID joueur doit être un nombre positif';
    END IF;
    
    -- Vérifier si le joueur existe
    IF NOT EXISTS (SELECT 1 FROM P17_Joueur WHERE IdJoueur = p_IdJoueur) THEN
        RAISE WARNING 'Joueur avec ID % non trouvé', p_IdJoueur;
        RETURN 0;
    END IF;
    
    -- Compter les matchs
    BEGIN
        SELECT COUNT(*)
        INTO v_nombre
        FROM P17_MatchSimple
        WHERE IdJ1 = p_IdJoueur OR IdJ2 = p_IdJoueur;
        
        RETURN COALESCE(v_nombre, 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
    END;
    
END;
$$ LANGUAGE plpgsql;


-- Fonction qui retourne les joueurs d'un pays

CREATE OR REPLACE FUNCTION P17_JoueursParPays(p_Pays VARCHAR(50))
RETURNS TABLE(
    Id INT,
    NomComplet VARCHAR(101),
    Sexe CHAR(1)
)
AS $$
BEGIN
    
    -- Validation du paramètre
    IF p_Pays IS NULL OR p_Pays = '' THEN
        RAISE EXCEPTION 'Le pays ne peut pas être vide';
    END IF;

BEGIN    
    RETURN QUERY
    SELECT 
        IdJoueur,
        (Jprenom || ' ' || Jnom)::VARCHAR(101) AS NomComplet,
        Jsexe
    FROM P17_Joueur
    WHERE Jpays = p_Pays
    ORDER BY Jnom;

    -- Si aucun résultat
    IF NOT FOUND THEN
        RAISE NOTICE 'Aucun joueur trouvé pour le pays: %', p_Pays;
    END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE EXCEPTION 'Erreur lors de l''insertion: ';
END;
$$ LANGUAGE plpgsql;


-- Procédure avec curseur qui affiche les joueurs d'un pays

CREATE OR REPLACE PROCEDURE P17_AfficherJoueursPays(
    p_Pays VARCHAR
)
AS $$
DECLARE
    v_joueur RECORD;
    -- Curseur pour les joueurs d'un pays
    cur_joueurs CURSOR(p_p VARCHAR) FOR
        SELECT IdJoueur, Jprenom, Jnom
        FROM P17_Joueur
        WHERE Jpays = p_p
        ORDER BY Jnom;
BEGIN
    RAISE NOTICE 'Joueurs du pays "%" :', p_Pays;
    OPEN cur_joueurs(p_Pays);
    LOOP
        FETCH cur_joueurs INTO v_joueur;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE '  % % (ID: %)',
            v_joueur.Jprenom,
            v_joueur.Jnom,
            v_joueur.IdJoueur;
    END LOOP;
    CLOSE cur_joueurs;
END;
$$ LANGUAGE plpgsql;


-- Trigger qui vérifie les scores

CREATE OR REPLACE FUNCTION P17_VerifierScores()
RETURNS TRIGGER
AS $$
BEGIN
    -- Vérifier que le score n'est pas négatif
    IF NEW.ScoreJ1 < 0 OR NEW.ScoreJ2 < 0 THEN
        RAISE EXCEPTION 'Les scores ne peuvent pas être négatifs';
    END IF;
    -- Vérifier qu'un joueur ne joue pas contre lui-même
    IF NEW.IdJ1 = NEW.IdJ2 THEN
        RAISE EXCEPTION 'Un joueur ne peut pas jouer contre lui-même';
    END IF;
    RAISE NOTICE 'Match validé : % vs %', NEW.IdJ1, NEW.IdJ2;
    RETURN NEW;
END;
$$LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS P17_Trigger_Verif_Scores ON P17_MatchSimple;
CREATE TRIGGER P17_Trigger_Verif_Scores
BEFORE INSERT ON P17_MatchSimple
FOR EACH ROW
EXECUTE FUNCTION P17_VerifierScores();


-- Trigger qui calcule le nombre de matchs

CREATE OR REPLACE FUNCTION P17_AfficherNombreMatchs()
RETURNS TRIGGER
AS $$
DECLARE
    v_nb_matchs INT;
BEGIN
    -- Compter tous les matchs
    SELECT COUNT(*) INTO v_nb_matchs FROM P17_MatchSimple;
    -- Afficher l'information calculée
    RAISE NOTICE 'Il y a maintenant % match(s) simple(s) dans la base', v_nb_matchs;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Créer le trigger
DROP TRIGGER IF EXISTS P17_Trigger_Nombre_Matchs ON P17_MatchSimple;
CREATE TRIGGER P17_Trigger_Nombre_Matchs
AFTER INSERT OR DELETE ON P17_MatchSimple
FOR EACH STATEMENT
EXECUTE FUNCTION P17_AfficherNombreMatchs();