-- Procédure pour ajouter un joueur
CREATE OR REPLACE PROCEDURE P17_AjouterJoueur(
    p_Jprenom IN VARCHAR2,
    p_Jnom IN VARCHAR2,
    p_Jpays IN VARCHAR2,
    p_Jcategorie IN VARCHAR2
)
IS
    v_new_id NUMBER;
    v_categorie_valid VARCHAR2(5);
BEGIN
    -- Validation des paramètres d'entrée
    IF p_Jprenom IS NULL OR LTRIM(p_Jprenom) = '' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Le prénom ne peut pas être vide');
    END IF;
    
    IF p_Jnom IS NULL OR LTRIM(p_Jnom) = '' THEN
        RAISE_APPLICATION_ERROR(-20002, 'Le nom ne peut pas être vide');
    END IF;
    
    -- Valider la catégorie
    v_categorie_valid := UPPER(p_Jcategorie);
    IF v_categorie_valid NOT IN ('SF', 'SH', 'DH', 'DF') THEN
        RAISE_APPLICATION_ERROR(-20003, 'La catégorie doit être SF, SH, DH ou DF');
    END IF;
    
    -- Insertion du joueur (IdJoueur est auto-incrémenté)
    INSERT INTO P17_JOUEUR (Jprenom, Jnom, Jpays, Jcategorie)
    VALUES (p_Jprenom, p_Jnom, p_Jpays, v_categorie_valid)
    RETURNING IdJoueur INTO v_new_id;
    
    DBMS_OUTPUT.PUT_LINE('Joueur ajouté avec succès: ' || p_Jprenom || ' ' || 
                         p_Jnom || ' (ID: ' || v_new_id || ')');
    
    COMMIT;
    
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erreur: ' || SQLERRM);
        RAISE;
END P17_AjouterJoueur;
/


-- Fonction qui compte les matchs d'un joueur
CREATE OR REPLACE FUNCTION P17_NombreMatchsJoueur(
    p_IdJoueur IN NUMBER
)
RETURN NUMBER
IS
    v_nombre NUMBER;
BEGIN
    -- Validation du paramètre
    IF p_IdJoueur IS NULL OR p_IdJoueur <= 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'L''ID joueur doit être un nombre positif');
    END IF;
    
    -- Vérifier si le joueur existe
    DECLARE
        v_exists NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_exists
        FROM P17_JOUEUR
        WHERE IdJoueur = p_IdJoueur;
        
        IF v_exists = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Avertissement: Joueur avec ID ' || p_IdJoueur || ' non trouvé');
            RETURN 0;
        END IF;
    END;
    
    -- Compter les matchs simples
    SELECT COUNT(*) INTO v_nombre
    FROM P17_MATCHSIMPLE
    WHERE IdJ1 = p_IdJoueur OR IdJ2 = p_IdJoueur;
    
    RETURN NVL(v_nombre, 0);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur dans P17_NombreMatchsJoueur: ' || SQLERRM);
        RETURN NULL;
END P17_NombreMatchsJoueur;
/


-- Fonction qui retourne les joueurs d'un pays (utilisant REF CURSOR)
CREATE OR REPLACE FUNCTION P17_JoueursParPays(
    p_Pays IN VARCHAR2
)
RETURN SYS_REFCURSOR
IS
    v_cursor SYS_REFCURSOR;
BEGIN
    -- Validation du paramètre
    IF p_Pays IS NULL OR LTRIM(p_Pays) = '' THEN
        RAISE_APPLICATION_ERROR(-20005, 'Le pays ne peut pas être vide');
    END IF;
    
    OPEN v_cursor FOR
    SELECT 
        IdJoueur AS Id,
        Jprenom || ' ' || Jnom AS NomComplet,
        Jcategorie AS Categorie
    FROM P17_JOUEUR
    WHERE UPPER(Jpays) = UPPER(p_Pays)
    ORDER BY Jnom;
    
    RETURN v_cursor;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Aucun joueur trouvé pour le pays: ' || p_Pays);
        OPEN v_cursor FOR SELECT NULL AS Id, NULL AS NomComplet, NULL AS Categorie FROM DUAL WHERE 1=0;
        RETURN v_cursor;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur dans P17_JoueursParPays: ' || SQLERRM);
        RAISE;
END P17_JoueursParPays;
/


-- Procédure qui affiche les joueurs d'un pays (sans curseur explicite)
CREATE OR REPLACE PROCEDURE P17_AfficherJoueursPays(
    p_Pays IN VARCHAR2
)
IS
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Joueurs du pays "' || p_Pays || '" :');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    
    FOR joueur IN (
        SELECT IdJoueur, Jprenom, Jnom, Jcategorie
        FROM P17_JOUEUR
        WHERE UPPER(Jpays) = UPPER(p_Pays)
        ORDER BY Jnom
    ) LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(v_count || '. ' || joueur.Jprenom || ' ' || 
                            joueur.Jnom || ' (ID: ' || joueur.IdJoueur || 
                            ', Catégorie: ' || joueur.Jcategorie || ')');
    END LOOP;
    
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Aucun joueur trouvé.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Total: ' || v_count || ' joueur(s)');
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur: ' || SQLERRM);
END P17_AfficherJoueursPays;
/


-- Trigger qui vérifie les scores (BEFORE INSERT OR UPDATE)
CREATE OR REPLACE TRIGGER P17_Trigger_Verif_Scores
BEFORE INSERT OR UPDATE ON P17_MATCHSIMPLE
FOR EACH ROW
DECLARE
    v_message VARCHAR2(200);
BEGIN
    -- Vérifier que le score n'est pas négatif
    IF :NEW.ScoreJ1 < 0 OR :NEW.ScoreJ2 < 0 THEN
        RAISE_APPLICATION_ERROR(-20006, 'Les scores ne peuvent pas être négatifs');
    END IF;
    
    -- Vérifier qu'un joueur ne joue pas contre lui-même
    IF :NEW.IdJ1 = :NEW.IdJ2 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Un joueur ne peut pas jouer contre lui-même');
    END IF;
    
    -- Vérifier la validité de la catégorie
    IF :NEW.MatchCategorie NOT IN ('SF', 'SH', 'DH', 'DF', 'DM') THEN
        RAISE_APPLICATION_ERROR(-20008, 'Catégorie de match invalide');
    END IF;
    
    v_message := 'Match validé : Joueur ' || :NEW.IdJ1 || ' vs Joueur ' || :NEW.IdJ2;
    DBMS_OUTPUT.PUT_LINE(v_message);
    
END P17_Trigger_Verif_Scores;
/


-- Trigger qui calcule et affiche le nombre de matchs (AFTER INSERT OR DELETE)
CREATE OR REPLACE TRIGGER P17_Trigger_Nombre_Matchs
AFTER INSERT OR DELETE ON P17_MATCHSIMPLE
DECLARE
    v_nb_matchs NUMBER;
    v_action VARCHAR2(10);
BEGIN
    -- Déterminer l'action
    IF INSERTING THEN
        v_action := 'ajouté';
    ELSIF DELETING THEN
        v_action := 'supprimé';
    ELSE
        v_action := 'modifié';
    END IF;
    
    -- Compter tous les matchs simples
    SELECT COUNT(*) INTO v_nb_matchs FROM P17_MATCHSIMPLE;
    
    -- Afficher l'information
    DBMS_OUTPUT.PUT_LINE('Un match a été ' || v_action || 
                        '. Il y a maintenant ' || v_nb_matchs || 
                        ' match(s) simple(s) dans la base');
    
END P17_Trigger_Nombre_Matchs;
/


-- Fonction supplémentaire : Statistiques d'un tournoi
CREATE OR REPLACE FUNCTION P17_StatistiquesTournoi(
    p_IdTournoi IN NUMBER
)
RETURN VARCHAR2
IS
    v_nombre_matchs NUMBER;
    v_nombre_joueurs NUMBER;
    v_resultat VARCHAR2(500);
BEGIN
    -- Compter les matchs du tournoi
    SELECT COUNT(*) INTO v_nombre_matchs
    FROM P17_MATCHSIMPLE
    WHERE IdTournoi = p_IdTournoi;
    
    -- Compter les joueurs distincts du tournoi
    SELECT COUNT(DISTINCT joueur_id) INTO v_nombre_joueurs
    FROM (
        SELECT IdJ1 AS joueur_id FROM P17_MATCHSIMPLE WHERE IdTournoi = p_IdTournoi
        UNION
        SELECT IdJ2 AS joueur_id FROM P17_MATCHSIMPLE WHERE IdTournoi = p_IdTournoi
    );
    
    v_resultat := 'Tournoi ID ' || p_IdTournoi || 
                  ' : ' || v_nombre_matchs || ' match(s), ' || 
                  v_nombre_joueurs || ' joueur(s) distinct(s)';
    
    RETURN v_resultat;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Tournoi non trouvé';
    WHEN OTHERS THEN
        RETURN 'Erreur: ' || SQLERRM;
END P17_StatistiquesTournoi;
/