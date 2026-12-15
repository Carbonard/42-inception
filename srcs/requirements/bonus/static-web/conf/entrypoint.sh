#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then

	sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/static-web.conf
	if [ ! -e /etc/nginx/sites-enabled/static-web.conf ]
	then

		echo "Enabling main domain..."

		ln -s /etc/nginx/sites-available/static-web.conf /etc/nginx/sites-enabled/static-web.conf
	fi

fi

exec "$@"
