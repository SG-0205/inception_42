FROM debian:bookworm

# Update & Upgrade
RUN apt-get update -y
RUN apt-get upgrade -y

# Installer les dependances necessaires & cleanup les listes d'apt
# wget : Permet de recuperer le fichier wordpress depuis le site officiel
# php8.2 : Derniere version stable de php
# php-fpm : Utilise FastCGI pour executer des scripts
# php-mysql : Extension php pour integration avec une BDD mysql/mariadb
# redis : extension de cache pour ameliorer les performances du site (compression d'images etc)
# php-redis: extension pour integrer redis a php
# mariadb-client : Client mariadb pour interragir avec la DB
RUN apt-get install wget php8.2 php-fpm php-mysql redis php-redis mariadb-client -y && rm -rf /var/lib/apt/lists/*

# Copie du script de config
COPY ./scripts/wp_conf.sh ./
RUN chmod +x ./wp_conf.sh

# Attribue les droits d'execution sur tous les dossiers dans /var/www/html et modifie la propriete
RUN chown -R www-data:www-data /var/www/*
RUN chmod -R 755 /var/www/*

# Telecharger wp-cli pour interragir avec l'install de wordpress depuis le terminal
# (Rend executable et deplace dans /bin)
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
	&& chmod +x wp-cli.phar \
	&& mv wp-cli.phar /usr/local/bin/wp

# Telecharger le tar de wordpress dans le dossier html du conteneur
RUN wget https://wordpress.org/wordpress-6.8.3.tar.gz -P /var/www/html
# Extrait les fichiers de l'archive et la supprime
RUN cd /var/www/html && tar -xzf ./wordpress-6.8.3.tar.gz && rm wordpress-6.8.3.tar.gz

# Exposer le port 9000 au reste du reseau docker
EXPOSE 9000

# Copie la configuration fpm dans le conteneur
COPY ./config/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Executer toutes les commandes du conteneur depuis le dossier wordpress (pour config)
WORKDIR /var/www/html/wordpress

# Lance le script de config lors du build
ENTRYPOINT [ "bash", "/wp_conf.sh" ]

# Sur la VM
#	Pour pouvoir utiliser le nom de domaine personnalise, il faut ajouter login.42.fr a la liste des hosts sur 127.0.0.1
#	sudo nano /etc/hosts
#	127.0.0.1	login.42.fr (remplacer login)