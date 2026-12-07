FROM debian:bookworm

RUN apt update && apt install -y wget php php-fpm php-mysqli vim mariadb-server

COPY conf/wp-config.php /var/www/rselva-2.42.fr/wp-config.php

RUN wget https://wordpress.org/latest.tar.gz\
 && tar -xzf latest.tar.gz -C /var/www/rselva-2.42.fr --strip-components=1\
 && rm latest.tar.gz

RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf
RUN sed -i 's|.*clear_env.*|clear_env = no|' /etc/php/*/fpm/pool.d/www.conf
RUN sed -i 's|.*php_admin_value\[error_log\].*|php_admin_value\[error_log\] = /dev/stderr|' /etc/php/*/fpm/pool.d/www.conf
RUN sed -i 's|.*error_log.*|error_log = /dev/stderr|' /etc/php/8.2/fpm/php-fpm.conf

RUN chown -R www-data:www-data /var/www/rselva-2.42.fr\
 && chown -R www-data:www-data /etc/php/8.2/fpm/

EXPOSE 9000

USER www-data

CMD ["/usr/sbin/php-fpm8.2", "--nodaemonize", "--force-stderr"]
