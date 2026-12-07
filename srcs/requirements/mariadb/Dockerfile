FROM debian:bookworm

RUN apt update && apt install -y mariadb-server

RUN mkdir /run/mysqld && chown mysql:mysql /run/mysqld /etc/mysql

RUN service mariadb start \
&& mariadb-secure-installation << eof && service mariadb stop
# Enter current password for root (enter for none):

# Enable unix_socket authentication?
n
# Set root password?
n
# Remove anonymous users?
y
# Disallow root login remotely?
y
# Remove test database and access to it?
y
# Reload privilege tables now?
y
eof

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

USER mysql

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["mariadbd", "--bind-address=0.0.0.0"]
