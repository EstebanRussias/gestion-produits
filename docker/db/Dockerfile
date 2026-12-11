FROM mysql:8.4

# Dump exécuté automatiquement au premier démarrage (volume /var/lib/mysql vide)
COPY database/gestion_produits.sql /docker-entrypoint-initdb.d/01-gestion_produits.sql
# Le dump commence par une ligne "Enter password:" qui casse l'import
RUN sed -i '/^Enter password/d' /docker-entrypoint-initdb.d/01-gestion_produits.sql
