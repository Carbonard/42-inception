#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then
	sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
	if [ ! -e /etc/nginx/sites-enabled/wordpress.conf ]
	then
		ln -s /etc/nginx/sites-available/wordpress.conf /etc/nginx/sites-enabled/wordpress.conf
	fi

	if [ ! -e /etc/nginx/cert/${WEB_DOMAIN}.crt ]
	then
		/usr/local/bin/generate_cert.sh
	fi
fi

if [ -n "$ADMINER_HOST" ]
then
	sed -i "s|ADMINER_HOST|$ADMINER_HOST|g" /etc/nginx/sites-available/adminer.conf
	sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
	if [ ! -e /etc/nginx/sites-enabled/adminer.conf ]
	then
		ln -s /etc/nginx/sites-available/adminer.conf /etc/nginx/sites-enabled/adminer.conf
	fi
fi

exec "$@"
