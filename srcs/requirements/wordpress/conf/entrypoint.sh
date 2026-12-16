#!/bin/bash

set -e

WP_PATH=/var/www/wordpress

WP_CONFIG="--path=$WP_PATH"

if [ ! -e $WP_PATH/wp-config.php ]
then

	mkdir -p $WP_PATH

	tar -xzf /tmp/wordpress.tar.gz -C $WP_PATH --strip-components=1

	wp config create $WP_CONFIG\
	--dbname=$WP_DB_NAME\
	--dbuser=$WP_DB_USER\
	--dbhost=$DB_HOST\
	--dbcharset=utf8mb4\
	--force\
	--skip-check
	
	wp config update\
	DB_PASSWORD "trim(file_get_contents('/run/secrets/wp_db_password'))"\
	--raw $WP_CONFIG
fi

if ! wp core is-installed $WP_CONFIG
then
	wp core install $WP_CONFIG\
	--url="$WEB_DOMAIN"\
	--title="$WEB_TITLE"\
	--admin_user="$WP_SUPER_USER"\
	--admin_password="$(cat /run/secrets/wp_admin_password)"\
	--admin_email="$WP_SUPER_USER_EMAIL"\
	--skip-email

	wp user create $WP_CONFIG\
	"$WP_AUTHOR_USER"\
	"$WP_AUTHOR_EMAIL"\
	--role=author\
	--user_pass="$(cat /run/secrets/wp_author_password)"

	if [ -n "$REDIS_HOST" ]
	then

		until nc -z "$REDIS_HOST" 6379; do
			sleep 1
		done

		echo "Configuring Redis for Wordpress..."

		wp config set WP_REDIS_HOST "$REDIS_HOST" $WP_CONFIG
		wp config set WP_REDIS_PORT 6379 --raw $WP_CONFIG
		wp config set WP_REDIS_PASSWORD "$(cat /run/secrets/redis_password)" $WP_CONFIG
		# wp config set WP_REDIS_DATABASE 0 --raw

		echo "Installing Redis-cache..."
		wp plugin install redis-cache --activate $WP_CONFIG
		echo "Enabling Redis-cache..."
		wp redis enable $WP_CONFIG
	fi
fi

exec "$@"
