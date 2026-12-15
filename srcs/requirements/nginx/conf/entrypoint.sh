#!/bin/bash

if [ -n "$WEB_DOMAIN" ]
then
	if [ ! -e /etc/nginx/sites-enabled/wordpress.conf ]
	then
		sed -i "s|DOMAIN|$WEB_DOMAIN|g" /etc/nginx/conf.d/ssl.conf
		sed -i "s|ssl_protocols|# ssl_protocols|g" /etc/nginx/nginx.conf
		sed -i "s|DOMAIN|$WEB_DOMAIN|g" /etc/nginx/sites-available/wordpress.conf
		sed -i "s|FCGI_HOST|wordpress|g" /etc/nginx/sites-available/wordpress.conf
		sed -i "s|FCGI_PORT|9000|g" /etc/nginx/sites-available/wordpress.conf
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
			sed -i "s|HOST|$ADMINER_HOST|g" /etc/nginx/sites-available/adminer.conf
			sed -i "s|PORT|80|g" /etc/nginx/sites-available/adminer.conf
			sed -i "s|DOMAIN|adminer.$WEB_DOMAIN|g" /etc/nginx/sites-available/adminer.conf
			echo "Enabling adminer..."
			ln -s /etc/nginx/sites-available/adminer.conf /etc/nginx/sites-enabled/adminer.conf
		fi
	fi

	if [ -n "$MFTP_HOST" ]
	then
		if [ ! -e /etc/nginx/sites-enabled/monsta-ftp.conf ]
		then
			sed -i "s|HOST|$MFTP_HOST|g" /etc/nginx/sites-available/monsta-ftp.conf
			sed -i "s|PORT|80|g" /etc/nginx/sites-available/monsta-ftp.conf
			sed -i "s|DOMAIN|mftp.$WEB_DOMAIN|g" /etc/nginx/sites-available/monsta-ftp.conf
			echo "Enabling monsta-ftp..."
			ln -s /etc/nginx/sites-available/monsta-ftp.conf /etc/nginx/sites-enabled/monsta-ftp.conf
		fi
	fi

	if [ -n "$STATIC_HOST" ]
	then
		if [ ! -e /etc/nginx/sites-enabled/static-web.conf ]
		then
			sed -i "s|HOST|$STATIC_HOST|g" /etc/nginx/sites-available/static-web.conf
			sed -i "s|PORT|80|g" /etc/nginx/sites-available/static-web.conf
			sed -i "s|DOMAIN|portfolio.$WEB_DOMAIN|g" /etc/nginx/sites-available/static-web.conf
			echo "Enabling static web..."
			ln -s /etc/nginx/sites-available/static-web.conf /etc/nginx/sites-enabled/static-web.conf
		fi
	fi
fi

exec "$@"
