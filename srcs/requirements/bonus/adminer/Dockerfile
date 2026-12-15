FROM debian:bookworm

RUN apt update && apt install -y wget xz-utils php php-mysqli

RUN mkdir /var/www/adminer

RUN wget  https://www.adminer.org/latest-mysql-en.php -O /var/www/adminer/index.php

USER www-data

EXPOSE 80

CMD ["php", "-S", "0.0.0.0:80", "-t", "/var/www/adminer"]
