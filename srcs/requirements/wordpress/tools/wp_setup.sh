#!/bin/bash

mkdir -p /var/www/html
cd /var/www/html

until mysqladmin ping -h mariadb --silent
do
	echo "Waiting for MariaDB..."
	sleep 2
done

echo "Mariadb is ready!"

if [ ! -f wp-config.php ]; then

wget https://wordpress.org/latest.tar.gz

tar -xvf latest.tar.gz

mv wordpress/* .

rm -rf wordpress latest.tar.gz

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

chmod +x wp-cli.phar

mv wp-cli.phar /usr/local/bin/wp

wp config create \
	--allow-root \
	--dbname=${MYSQL_DATABASE} \
	--dbuser=${MYSQL_USER} \
	--dbpass=$(cat /run/secrets/db_password) \
	--dbhost=mariadb

wp core install \
	--allow-root \
	--url=https://${DOMAIN_NAME} \
	--title=${WP_TITLE} \
	--admin_user=${WP_ADMIN_USER} \
	--admin_password=$(cat /run/secrets/wp_admin_password) \
	--admin_email=${WP_ADMIN_EMAIL}

wp user create ${WP_USER} ${WP_USER_EMAIL} \
	--role=author \
	--user_pass=$(cat /run/secrets/wp_user_password) \
	--allow-root

fi

mkdir -p /run/php

exec php-fpm8.2 -F
