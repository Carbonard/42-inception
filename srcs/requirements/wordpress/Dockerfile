FROM debian:bookworm

RUN apt update && apt install -y php php-fpm netcat-openbsd

EXPOSE 9000

RUN sed -i 's|^listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf

CMD ["/usr/sbin/php-fpm8.2", "-F"]
