/*-----------------------------------------------------------------------------------------------------------------
                           PROCEDURES, FONCTIONS ET TRIGGERS ORACLE
-----------------------------------------------------------------------------------------------------------------*/

-- 1. Mettre à jour le pays d'un joueur
CREATE OR REPLACE PROCEDURE MAJ_PaysJoueur(
    p_id IN INTEGER,
    p_pays IN VARCHAR2
) AS
    v_rows INTEGER;
BEGIN
    UPDATE P17_Joueur
    SET JPays = p_pays
    WHERE IdJoueur = p_id;

    v_rows := SQL%ROWCOUNT;

    IF v_rows = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Aucun joueur trouvé avec IdJoueur = ' || p_id);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Pays mis à jour pour le joueur ' || p_id);
    END IF;
END;
/

-- 2. Fonction pour récupérer le vainqueur d'un match simple
CREATE OR REPLACE FUNCTION Vainqueur_MatchSimple(id_match IN INTEGER) RETURN INTEGER IS
    v_gagnant INTEGER;
BEGIN
    SELECT j.IdJoueur
    INTO v_gagnant
    FROM P17_Joueur j, P17_MatchSimple ms
    WHERE ms.IdMatch = id_match
      AND ((ms.IdJ1 = j.IdJoueur AND ms.ScoreJ1 > ms.ScoreJ2)
       OR  (ms.IdJ2 = j.IdJoueur AND ms.ScoreJ2 > ms.ScoreJ1));

    RETURN v_gagnant;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Impossible de déterminer le vainqueur pour le match IdMatch = ' || id_match);
END;
/

-- 3. Fonction pour récupérer tous les joueurs féminins
CREATE OR REPLACE FUNCTION Joueurs_Femmes RETURN SYS_REFCURSOR IS
    cur SYS_REFCURSOR;
BEGIN
    OPEN cur FOR
        SELECT IdJoueur, JNom, JPrenom, JPays, JCategorie
        FROM P17_Joueur
        WHERE JCategorie IN ('SF', 'DF');
    RETURN cur;
END;
/

-- 4. Fonction pour récupérer les joueurs d'un pays donné
CREATE OR REPLACE FUNCTION Joueurs_ParPays(p_pays IN VARCHAR2) RETURN SYS_REFCURSOR IS
    cur SYS_REFCURSOR;
BEGIN
    OPEN cur FOR
        SELECT IdJoueur, JNom, JPrenom, JPays, JCategorie
        FROM P17_Joueur
        WHERE JPays = p_pays
        ORDER BY JNom, JPrenom;
    RETURN cur;
END;
/

-- 5. Trigger pour définir automatiquement la catégorie d'un match simple
CREATE OR REPLACE TRIGGER set_categorie_match
BEFORE INSERT OR UPDATE ON P17_MatchSimple
FOR EACH ROW
DECLARE
    v_categorie VARCHAR2(2);
BEGIN
    SELECT JCategorie INTO v_categorie
    FROM P17_Joueur
    WHERE IdJoueur = :NEW.IdJ1;

    IF v_categorie = 'H' THEN
        :NEW.MatchCategorie := 'SH';
    ELSE
        :NEW.MatchCategorie := 'SF';
    END IF;
END;
/

-- 6. Trigger pour incrémenter le nombre de matchs joués après mise à jour d'un match
CREATE OR REPLACE TRIGGER maj_nbMatchs
AFTER UPDATE ON P17_MatchSimple
FOR EACH ROW
BEGIN
    UPDATE P17_StatistiquesJoueur
    SET NbMatchsSimplesJoues = NbMatchsSimplesJoues + 1
    WHERE IdJoueur = :NEW.IdJ1;

    UPDATE P17_StatistiquesJoueur
    SET NbMatchsSimplesJoues = NbMatchsSimplesJoues + 1
    WHERE IdJoueur = :NEW.IdJ2;
END;
/

-- 7. Ajouter une colonne pour le nombre de matchs simples dans la table tournoi
ALTER TABLE P17_Tournoi ADD (NbMatchsSimples INTEGER DEFAULT 0);
