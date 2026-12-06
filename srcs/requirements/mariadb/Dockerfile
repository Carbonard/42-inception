FROM debian:bookworm

RUN apt update && apt install -y mariadb-server

RUN service mariadb start \
&& mariadb-secure-installation << eof

y
n
y
y
y
y
eof

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["mariadbd", "-u", "root", "--bind-address=0.0.0.0"]
