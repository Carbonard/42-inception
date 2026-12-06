FROM debian:bookworm

RUN apt update && apt install -y wget php php-fpm php-mysqli vim mariadb-server

COPY conf/wp-config.php /var/www/rselva-2.42.fr/wp-config.php

RUN wget https://wordpress.org/latest.tar.gz\
 && tar -xzf latest.tar.gz -C /var/www/rselva-2.42.fr --strip-components=1\
 && rm latest.tar.gz

RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf
RUN sed -i 's|.*clear_env.*|clear_env = no|' /etc/php/*/fpm/pool.d/www.conf

EXPOSE 9000

CMD ["/usr/sbin/php-fpm8.2", "--nodaemonize", "--force-stderr"]
