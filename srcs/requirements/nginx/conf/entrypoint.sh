#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then
	if [ ! -e /etc/nginx/sites-enabled/wordpress.conf ]
	then

		echo "Enabling main domain..."
		sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
		ln -s /etc/nginx/sites-available/wordpress.conf /etc/nginx/sites-enabled/wordpress.conf
	fi

	if [ ! -e /etc/nginx/cert/${WEB_DOMAIN}.crt ]
	then
		echo "Generating ssl certifcates..."
		/usr/local/bin/generate_cert.sh $WEB_DOMAIN
	fi

	if [ -n "$ADMINER_HOST" ]
	then
		if [ ! -e /etc/nginx/sites-enabled/adminer.conf ]
		then
			sed -i "s|ADMINER_HOST|$ADMINER_HOST|g" /etc/nginx/sites-available/adminer.conf
			sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/adminer.conf
			echo "Enabling adminer..."
			ln -s /etc/nginx/sites-available/adminer.conf /etc/nginx/sites-enabled/adminer.conf
		fi
	fi

	if [ -n "$STATIC_HOST" ]
	then
		if [ ! -e /etc/nginx/sites-enabled/static-web.conf ]
		then
			sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/static-web.conf
			sed -i "s|STATIC_HOST|$STATIC_HOST|g" /etc/nginx/sites-available/static-web.conf
			sed -i "s|STATIC_DOMAIN|$STATIC_DOMAIN|g" /etc/nginx/sites-available/static-web.conf
			echo "Enabling static web..."
			ln -s /etc/nginx/sites-available/static-web.conf /etc/nginx/sites-enabled/static-web.conf
		fi
	fi
fi

exec "$@"
