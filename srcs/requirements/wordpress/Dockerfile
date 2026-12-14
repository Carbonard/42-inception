FROM debian:bookworm

RUN apt update && apt install -y wget php php-fpm php-mysqli php-redis mariadb-server netcat-openbsd

RUN wget https://wordpress.org/latest.tar.gz -O /tmp/wordpress.tar.gz
RUN chown www-data:www-data /var/www/
RUN chown -R www-data:www-data /etc/php/8.2/fpm/
RUN chmod 2775 /var/www/
RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf\
 && sed -i 's|.*clear_env.*|clear_env = no|' /etc/php/*/fpm/pool.d/www.conf\
 && sed -i 's|.*php_admin_value\[error_log\].*|php_admin_value\[error_log\] = /dev/stderr|' /etc/php/*/fpm/pool.d/www.conf\
 && sed -i 's|^user =.*|;user = www-data|' /etc/php/*/fpm/pool.d/www.conf\
 && sed -i 's|^group =.*|;group = www-data|' /etc/php/*/fpm/pool.d/www.conf\
 && sed -i 's|.*error_log.*|error_log = /dev/stderr|' /etc/php/8.2/fpm/php-fpm.conf

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar\
 && chmod +x wp-cli.phar\
 && mv wp-cli.phar /usr/local/bin/wp

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 9000

USER www-data

RUN mkdir -p /var/www/wordpress

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["/usr/sbin/php-fpm8.2", "--nodaemonize", "--force-stderr"]
