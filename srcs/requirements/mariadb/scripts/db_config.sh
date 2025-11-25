# Lancer mysql/mariadb
service mariadb start;

# mysql -u : Utiliser mysql avec l'utilisateur x
#       -p : Donner un mot de passe pour l'utilisateur x
#       -e : Executer directement la requete sans passer par l'interface interractive de mysql

# Modifier le mdp de l'utilisateur root
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';"

# Creer la nouvelle DB
mysql -u root -p${SQL_ROOT_PASSWORD} -e "CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;"
# Creer le nouvel utilisateur
mysql -u root -p${SQL_ROOT_PASSWORD} -e "CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'localhost' IDENTIFIED BY '${SQL_PASSWORD}';"
# Attribuer tous les privileges sur la nouvelle DB a l'utilisateur
mysql -u root -p${SQL_ROOT_PASSWORD} -e "GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';"
# Vider le cache de privileges
mysql -u root -p${SQL_ROOT_PASSWORD} -e "FLUSH PRIVILEGES;"

# Ping le serveur pour verifier son lancement sinon exit
mysqladmin ping -u root -p${SQL_ROOT_PASSWORD} || exit 1
# Shutdown le service d'edition utilise precedemment
mysqladmin -u root -p${SQL_ROOT_PASSWORD} shutdown
# Lance la version safe de mysql, qui prend le PID 1 du conteneur pour rester actif et se relance en cas de crash pour rester operationnel
exec mysqld_safe