FROM debian:bookworm

RUN apt update && apt install -y mariadb-server

RUN mkdir /run/mysqld && chown mysql:mysql /run/mysqld /etc/mysql

RUN service mariadb start\
 && while ! mariadb -e "select 1;" 2>/dev/null; do\
        sleep 1;\
    done\
 && mariadb -e "DELETE FROM mysql.global_priv WHERE User='';"\
 && mariadb -e "DELETE FROM mysql.global_priv WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');"\
 && mariadb -e "DROP DATABASE IF EXISTS test;"\
 && mariadb -e "DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';"\
 && mariadb -e "FLUSH PRIVILEGES;"\
 && service mariadb stop

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

USER mysql

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["mariadbd", "--bind-address=0.0.0.0"]
