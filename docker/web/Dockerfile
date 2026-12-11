FROM php:8.3-apache

# Extension PDO MySQL (utilisée par connect.php) + module headers (pour voir quel pod répond)
RUN docker-php-ext-install pdo_mysql \
 && a2enmod headers \
 && echo 'Header always set X-Served-By "${HOSTNAME}"' > /etc/apache2/conf-enabled/served-by.conf

# Sessions PHP dans un dossier dédié (partageable entre réplicas sous Kubernetes)
RUN mkdir -p /var/lib/php/sessions \
 && echo "session.save_path=/var/lib/php/sessions" > /usr/local/etc/php/conf.d/sessions.ini

# Code de l'application
COPY php/www/ /var/www/html/

# Photos d'origine gardées à part : recopiées dans le volume au démarrage
RUN cp -r /var/www/html/uploads /opt/seed-uploads

COPY docker/web/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 80
ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["apache2-foreground"]
