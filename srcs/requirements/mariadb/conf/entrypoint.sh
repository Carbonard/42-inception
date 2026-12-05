#!/bin/bash

mariadbd --user=mysql &
PID=$!

sleep 3

mariadb -u root << EOF

ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';

CREATE DATABASE IF NOT EXISTS ${WP_DB_NAME};
CREATE USER IF NOT EXISTS '${WP_DB_USER}'@'${WP_HOST}' IDENTIFIED BY '${WP_DB_PASSWORD}';
GRANT ALL PRIVILEGES ON ${WP_DB_NAME}.* TO '${WP_DB_USER}'@'${WP_HOST}';
EOF

# service mariadb stop

kill $PID

wait $PID

exec "$@"
