-- Suppression des objets dans l'ordre inverse des dépendances
-- 1. D'abord les triggers (car ils dépendent des tables)
BEGIN
    FOR trig IN (SELECT trigger_name FROM user_triggers WHERE trigger_name LIKE 'P17_%') 
    LOOP
        EXECUTE IMMEDIATE 'DROP TRIGGER ' || trig.trigger_name;
    END LOOP;
END;
/

-- 2. Supprimer les procédures et fonctions
BEGIN
    FOR obj IN (SELECT object_name, object_type 
                FROM user_objects 
                WHERE object_name LIKE 'P17_%' 
                AND object_type IN ('PROCEDURE', 'FUNCTION'))
    LOOP
        EXECUTE IMMEDIATE 'DROP ' || obj.object_type || ' ' || obj.object_name;
    END LOOP;
END;
/

-- 3. Supprimer les vues
BEGIN
    FOR vue IN (SELECT view_name FROM user_views WHERE view_name LIKE 'P17_%') 
    LOOP
        EXECUTE IMMEDIATE 'DROP VIEW ' || vue.view_name;
    END LOOP;
END;
/

-- 4. Supprimer les tables (avec CASCADE CONSTRAINTS)
BEGIN
    -- Vérifier si les tables existent avant de les supprimer
    FOR tab IN (SELECT table_name FROM user_tables WHERE table_name LIKE 'P17_%') 
    LOOP
        BEGIN
            EXECUTE IMMEDIATE 'DROP TABLE ' || tab.table_name || ' CASCADE CONSTRAINTS';
            DBMS_OUTPUT.PUT_LINE('Table ' || tab.table_name || ' supprimée');
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erreur lors de la suppression de ' || tab.table_name || ': ' || SQLERRM);
        END;
    END LOOP;
END;
/

-- 5. Supprimer les séquences (si vous en avez créé manuellement)
BEGIN
    FOR seq IN (SELECT sequence_name FROM user_sequences WHERE sequence_name LIKE 'P17_%') 
    LOOP
        EXECUTE IMMEDIATE 'DROP SEQUENCE ' || seq.sequence_name;
    END LOOP;
END;
/

-- Message final
BEGIN
    DBMS_OUTPUT.PUT_LINE('=========================================');
    DBMS_OUTPUT.PUT_LINE('Base de données P17 nettoyée avec succès');
    DBMS_OUTPUT.PUT_LINE('=========================================');
    
    -- Afficher les objets restants (pour vérification)
    DECLARE
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM user_objects
        WHERE object_name LIKE 'P17_%';
        
        IF v_count > 0 THEN
            DBMS_OUTPUT.PUT_LINE('ATTENTION: Il reste ' || v_count || ' objet(s) P17_');
            DBMS_OUTPUT.PUT_LINE('Liste des objets restants:');
            FOR obj IN (SELECT object_name, object_type FROM user_objects WHERE object_name LIKE 'P17_%') 
            LOOP
                DBMS_OUTPUT.PUT_LINE('  - ' || obj.object_name || ' (' || obj.object_type || ')');
            END LOOP;
        ELSE
            DBMS_OUTPUT.PUT_LINE('Aucun objet P17 restant.');
        END IF;
    END;
END;
/

