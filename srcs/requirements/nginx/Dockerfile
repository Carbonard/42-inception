FROM debian:bookworm

RUN apt update && apt install -y nginx=1.22.1-*

RUN mkdir -p /etc/nginx/sites-enabled/

# To avoid editing /etc/hosts
RUN rm -f /etc/nginx/sites-enabled/*

COPY conf/rselva-2.42.fr.conf /etc/nginx/sites-enabled/rselva-2.42.fr.conf

EXPOSE 443

CMD ["nginx", "-e", "/dev/stderr", "-g", "daemon off;", "-c", "/etc/nginx/nginx.conf"]
