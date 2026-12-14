#!/bin/bash

set -e

WP_PATH=/var/www/wordpress

if [ ! -e $WP_PATH/wp-config.php ]
then

	mkdir -p $WP_PATH

	tar -xzf /tmp/wordpress.tar.gz -C $WP_PATH --strip-components=1

	wp config create --path=$WP_PATH\
	--dbname=$WP_DB_NAME\
	--dbuser=$WP_DB_USER\
	--dbhost=$DB_HOST\
	--dbcharset=utf8mb4\
	--force\
	--skip-check
	
	wp config update\
	DB_PASSWORD "trim(file_get_contents('/run/secrets/wp_db_password'))"\
	--raw --path=$WP_PATH
fi

if ! wp core is-installed --path=$WP_PATH
then
	wp core install --path=$WP_PATH\
	--url="$WEB_DOMAIN"\
	--title="$WEB_TITLE"\
	--admin_user="$WP_SUPER_USER"\
	--admin_password="$(cat /run/secrets/wp_admin_password)"\
	--admin_email="$WP_SUPER_USER_EMAIL"\
	--skip-email

	wp user create --path=$WP_PATH\
	author\
	author@fake.email\
	--role=author\
	--user_pass="1234"

	if [ -n "$REDIS_HOST" ]
	then

		until nc -z "$REDIS_HOST" 6379; do
			sleep 1
		done

		echo "Configuring Redis for Wordpress..."

		wp config set WP_REDIS_HOST "$REDIS_HOST" --path=$WP_PATH
		wp config set WP_REDIS_PORT 6379 --raw --path=$WP_PATH
		wp config set WP_REDIS_PASSWORD '1234' --path=$WP_PATH
		# wp config set WP_REDIS_DATABASE 0 --raw

		echo "Installing Redis-cache..."
		wp plugin install redis-cache --activate --path=$WP_PATH
		echo "Enabling Redis-cache..."
		wp redis enable --path=$WP_PATH
	fi
fi

exec "$@"
