FROM php:8.2-apache

RUN apt-get update && apt-get install -y --no-install-recommends \
        mariadb-server mariadb-client \
        libpng-dev libjpeg62-turbo-dev libfreetype6-dev libzip-dev unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" mysqli pdo pdo_mysql gd zip \
    && rm -rf /var/lib/apt/lists/*

COPY . /var/www/html
COPY docker/schema.sql /opt/schema.sql
COPY docker/php-mysql.ini /usr/local/etc/php/conf.d/zz-mysql.ini
COPY docker/entrypoint.sh /usr/local/bin/app-entrypoint
RUN chmod +x /usr/local/bin/app-entrypoint \
    && mkdir -p /var/www/html/img \
    && chown -R www-data:www-data /var/www/html/img

EXPOSE 8080
ENTRYPOINT ["app-entrypoint"]
