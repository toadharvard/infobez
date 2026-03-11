FROM php:8.0-apache
RUN apt update && apt install -y ssl-cert && make-ssl-cert generate-default-snakeoil --force-overwrite
RUN a2enmod ssl && a2ensite default-ssl
