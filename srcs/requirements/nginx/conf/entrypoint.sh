#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then

	sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
	if [ ! -e /etc/nginx/sites-enabled/wordpress.conf ]
	then

		echo "Enabling main domain..."

		ln -s /etc/nginx/sites-available/wordpress.conf /etc/nginx/sites-enabled/wordpress.conf
	fi

	if [ ! -e /etc/nginx/cert/${WEB_DOMAIN}.crt ]
	then
		echo "Generating ssl certifcates..."
		/usr/local/bin/generate_cert.sh $WEB_DOMAIN
	fi

	if [ -n "$ADMINER_HOST" ]
	then

		echo "Enabling adminer..."

		sed -i "s|ADMINER_HOST|$ADMINER_HOST|g" /etc/nginx/sites-available/adminer.conf
		sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/adminer.conf
		if [ ! -e /etc/nginx/sites-enabled/adminer.conf ]
		then
			ln -s /etc/nginx/sites-available/adminer.conf /etc/nginx/sites-enabled/adminer.conf
		fi
	fi
fi

exec "$@"
