#!/bin/bash

mariadbd -u root &
PID=$!

while ! service mariadb status
do
	sleep 1
done

if [ $(mariadb -u root -p"$(cat /run/secrets/db_root_password)" -e "SELECT user, host, password FROM mysql.user WHERE user = '${WP_DB_USER}' AND host = '${WP_HOST}';" | wc -l) -eq 0 ]
then

echo "***** Creating user ${WP_DB_USER}@${WP_HOST} *****"

mariadb -u root << EOF

ALTER USER 'root'@'localhost' IDENTIFIED BY '$(cat /run/secrets/db_root_password)';

CREATE DATABASE IF NOT EXISTS ${WP_DB_NAME};
CREATE USER IF NOT EXISTS '${WP_DB_USER}'@'${WP_HOST}' IDENTIFIED BY '$(cat /run/secrets/wp_db_password)';
GRANT ALL PRIVILEGES ON ${WP_DB_NAME}.* TO '${WP_DB_USER}'@'${WP_HOST}';

FLUSH PRIVILEGES;

EOF

echo "Exist status: $?"

else

echo "***** Skipping user creation (user already exists) *****"

fi

kill $PID
wait $PID

exec "$@"
