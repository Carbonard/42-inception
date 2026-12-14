#!/bin/bash

set -e

mariadbd --skip-networking &
PID=$!

while ! mariadb -e "select 1;" 2>/dev/null
do
	sleep 1
done

if [ $(mariadb -u mysql -e "SELECT user, host, password FROM mysql.user WHERE user = '${WP_DB_USER}' AND host = '${WP_HOST}';" | wc -l) -eq 0 ]
then

	echo "***** Creating user ${WP_DB_USER}@${WP_HOST} *****"

	mariadb -u mysql  << EOF

ALTER USER 'root'@'localhost' IDENTIFIED BY '$(cat /run/secrets/db_root_password)';

CREATE DATABASE IF NOT EXISTS ${WP_DB_NAME};
CREATE USER IF NOT EXISTS '${WP_DB_USER}'@'${WP_HOST}' IDENTIFIED BY '$(cat /run/secrets/wp_db_password)';
GRANT ALL PRIVILEGES ON ${WP_DB_NAME}.* TO '${WP_DB_USER}'@'${WP_HOST}';

CREATE USER IF NOT EXISTS '${ADM_DB_USER}'@'${ADM_HOST}' IDENTIFIED BY '$(cat /run/secrets/adm_db_password)';
GRANT SELECT ON ${WP_DB_NAME}.* TO '${ADM_DB_USER}'@'${ADM_HOST}';

FLUSH PRIVILEGES;

EOF

	echo "Exist status: $?"

else

	echo "***** Skipping user creation (user already exists) *****"

fi

kill $PID
wait $PID

exec "$@"
