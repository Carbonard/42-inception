FROM debian:bookworm

RUN apt update && apt install -y nginx=1.22.1-*

RUN rm -rf /etc/nginx/sites-enabled/*

COPY conf/static-web.conf /etc/nginx/sites-available/static-web.conf

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

RUN touch /run/nginx.pid\
 && chown -R www-data:www-data /etc/nginx /var/www /var/lib/nginx /run/nginx.pid

USER www-data

RUN sed -i 's|^error_log.*|error_log /dev/stderr;|' /etc/nginx/nginx.conf\
 && sed -i 's|^user.*|# user www-data;|' /etc/nginx/nginx.conf

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["nginx", "-c", "/etc/nginx/nginx.conf", "-g", "daemon off;"]
