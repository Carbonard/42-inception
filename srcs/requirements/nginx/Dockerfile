FROM debian:bookworm

RUN apt update && apt install -y nginx=1.22.1-* mkcert

# To avoid editing /etc/hosts
RUN rm -rf /etc/nginx/sites-enabled/*

COPY conf/ssl.conf /etc/nginx/conf.d/ssl.conf
COPY conf/wordpress.conf /etc/nginx/sites-available/wordpress.conf
COPY conf/reverse_proxy.conf /etc/nginx/sites-available/adminer.conf
COPY conf/reverse_proxy.conf /etc/nginx/sites-available/monsta-ftp.conf
COPY conf/reverse_proxy.conf /etc/nginx/sites-available/static-web.conf

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

COPY conf/generate_cert.sh /usr/local/bin/generate_cert.sh

RUN chmod +x /usr/local/bin/generate_cert.sh\
 && chmod +x /usr/local/bin/entrypoint.sh

RUN touch /run/nginx.pid\
 && chown -R www-data:www-data /etc/nginx /var/www /var/lib/nginx /run/nginx.pid

USER www-data

RUN mkcert -install

RUN mkdir -p /etc/nginx/cert

RUN sed -i 's|^error_log.*|error_log /dev/stderr;|' /etc/nginx/nginx.conf\
 && sed -i 's|^user.*|# user www-data;|' /etc/nginx/nginx.conf

EXPOSE 443

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["nginx", "-c", "/etc/nginx/nginx.conf", "-g", "daemon off;"]
