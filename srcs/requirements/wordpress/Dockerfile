FROM debian:12

RUN apt-get update && apt-get install -y \
    php \
    php-fpm \
    php-mysql \
    mariadb-client \
    curl \
    wget


RUN sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 9000|g' \
    /etc/php/8.2/fpm/pool.d/www.conf

COPY tools/wp_setup.sh /usr/local/bin/wp_setup.sh
RUN chmod +x /usr/local/bin/wp_setup.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["wp_setup.sh"]

