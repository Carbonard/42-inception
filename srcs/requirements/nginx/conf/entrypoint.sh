#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then
	if [ ! -e /etc/nginx/sites-enabled/wordpress.conf ]
	then
		sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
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
		if [ ! -e /etc/nginx/sites-enabled/adminer.conf ]
		then
			sed -i "s|ADMINER_HOST|$ADMINER_HOST|g" /etc/nginx/sites-available/adminer.conf
			sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/adminer.conf
			echo "Enabling adminer..."
			ln -s /etc/nginx/sites-available/adminer.conf /etc/nginx/sites-enabled/adminer.conf
		fi
	fi

	if [ -n "$MFTP_HOST" ]
	then
		if [ ! -e /etc/nginx/sites-enabled/monsta-ftp.conf ]
		then
			sed -i "s|MFTP_HOST|$MFTP_HOST|g" /etc/nginx/sites-available/monsta-ftp.conf
			sed -i "s|WEB_DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/monsta-ftp.conf
			echo "Enabling monsta-ftp..."
			ln -s /etc/nginx/sites-available/monsta-ftp.conf /etc/nginx/sites-enabled/monsta-ftp.conf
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
