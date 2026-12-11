#!/bin/sh
set -e
# Le volume monté sur uploads/ est vide au premier démarrage : on y remet les photos d'origine
mkdir -p /var/www/html/uploads /var/lib/php/sessions
cp -rn /opt/seed-uploads/. /var/www/html/uploads/ 2>/dev/null || true
chown -R www-data:www-data /var/www/html/uploads /var/lib/php/sessions
exec "$@"
