FROM wordpress:5.2

# Baked-in config (was the `environment:` block in docker-compose.yml)
ENV WORDPRESS_DB_HOST=db:3306 \
    WORDPRESS_DB_USER=user \
    WORDPRESS_DB_PASSWORD=password \
    WORDPRESS_DB_NAME=wordpress

# Was the bind-mount: ./wp-content -> /var/www/html/wp-content
COPY ./wp-content/ /var/www/html/wp-content/

EXPOSE 80

# Base image already sets ENTRYPOINT (docker-entrypoint.sh) + CMD (apache2-foreground)
