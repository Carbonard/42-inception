FROM debian:bookworm

RUN apt update && apt install -y wget php php-fpm php-mysqli vim

RUN wget https://wordpress.org/latest.tar.gz && \
    mkdir -p /var/www/rselva-2.42.fr && \
    tar -xzf latest.tar.gz -C /var/www/rselva-2.42.fr --strip-components=1 && \
    rm latest.tar.gz

COPY conf/wp-config.php /var/www/rselva-2.42.fr/wp-config.php

EXPOSE 9000

RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf

CMD ["/usr/sbin/php-fpm8.2", "-F"]
