FROM debian:bookworm

RUN apt update && apt install -y mariadb-server

# COPY conf/init_mariadb.sh /tmp/init.sh
# RUN chmod +x /tmp/init.sh \
#     && source /tmp/init.sh \
#     && rm /tmp/init.sh

RUN service mariadb start \
&& mariadb-secure-installation << eof

y
y
RootPass
RootPass
y
y
y
y
eof

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["mariadbd", "-u", "mysql", "--bind-address=0.0.0.0", "--log-slow-verbosity=ALL", "-W11", "--note-verbosity=ALL", "-v"]
