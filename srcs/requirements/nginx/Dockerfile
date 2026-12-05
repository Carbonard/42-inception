FROM debian:bookworm

RUN apt update && apt install -y nginx=1.22.1-* mkcert

RUN mkdir -p /etc/nginx/sites-enabled/

# To avoid editing /etc/hosts
RUN rm -f /etc/nginx/sites-enabled/*

COPY conf/rselva-2.42.fr.conf /etc/nginx/sites-enabled/rselva-2.42.fr.conf

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

COPY conf/generate_cert.sh /usr/local/bin/generate_cert.sh

RUN chmod +x /usr/local/bin/generate_cert.sh\
 && chmod +x /usr/local/bin/entrypoint.sh
 
RUN mkcert -install

RUN mkdir -p /etc/nginx/cert

RUN sed -i 's|^error_log.*|error_log /dev/stderr;|' /etc/nginx/nginx.conf

EXPOSE 443
# EXPOSE 80

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["nginx", "-c", "/etc/nginx/nginx.conf", "-g", "daemon off;"]
