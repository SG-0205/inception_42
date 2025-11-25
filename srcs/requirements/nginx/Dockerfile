FROM debian:bookworm

RUN apt-get update && apt-get upgrade -y

# Installer les executables necessaires a nginx
RUN apt-get install nginx vim curl openssl -y

# Creer un dossier pour stocker le certificat SSL & un autre pour le runtime de nginx
RUN mkdir -p /etc/nginx/ssl
RUN mkdir -p /var/run/nginx

# Ecraser la config nginx par defaut
COPY ./config/nginx.conf /etc/nginx/nginx.conf

# Genere le certificat SSL pour le nom de domaine personnalise pour utiliser https lors de la connexion.
# Inclut des metadata sur l'origine du certificat (-subj)
RUN openssl req -x509 -nodes -out /etc/ssl/certs/nginx-selfsigned.crt -keyout /etc/ssl/private/nginx-selfsigned.key -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=sgoldenb.42.fr/UID=sgoldenb"

# Modifier les droits d'acces pour l'execution du dossier html
RUN chmod 755 /var/www/html
# Modifie le proprietaire du dossier html
RUN chown -R www-data:www-data /var/www/html

# Lancer nginx sans utiliser le daemon (background process) pour le garder actif (-g permet de definir une option au niveau global sans tenir compte des options des configurations)
CMD ["nginx", "-g", "daemon off;"]