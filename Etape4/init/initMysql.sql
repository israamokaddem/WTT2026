-- 1. Nettoyage de la base de données
source \Etape4\Drops\SupressionMysql.sql ;

-- 2. Exécution du script de création (inclut tables, fonctions, triggers, et insertions)
source  \mysql\creationp17mysql.sql ;

-- 3. Exécution des vues (si elles sont dans un fichier séparé)
source \Etape4\Vues\vueMsql.sql ;

-- 4. Fin du processus
COMMIT;