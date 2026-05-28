FROM php:8.2-apache

RUN docker-php-ext-install mysqli

RUN a2enmod rewrite

COPY app/ /var/www/html/

COPY app/config/config-dist.php /var/www/html/config/config.php
