FROM debian:bookworm

# Update & Upgrade
RUN apt-get update
RUN apt-get upgrade -y
# Installer mariadb server + client & procps utiliser dans le script d'install
RUN apt-get install mariadb-server mariadb-client procps -y

# Copier la nouvelle config dans le conteneur
COPY ./config/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
# Copier le script de config a la racine du conteneur
COPY ./scripts/db_config.sh ./

# Cree les dossier necessaires et attribue les autorisations / droits d'acces necessaires a mysql
RUN mkdir -p /var/run/mysqld
RUN mkdir -p /var/lib/mysql
RUN chown mysql:mysql /var/run/mysqld/
RUN chmod -R 755 /var/run/mysqld/
RUN chown mysql:mysql /var/lib/mysql/
RUN chmod -R 770 /var/lib/mysql/

# Expose explicitement le port 3306 pour que les autres conteneurs puissent se connecter
EXPOSE 3306

# Autoriser l'execution du script de config
RUN chmod +x ./db_config.sh

# Specifier l'utilisation du script de config avec bash lors du startup de la db par docker-compose
ENTRYPOINT ["bash", "./db_config.sh"]