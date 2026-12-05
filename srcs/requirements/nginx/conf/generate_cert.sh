#!/bin/bash

echo "AAAAAAAAAAAAAA!!!!!!!!!!!!"
echo $WEB_DOMAIN
echo "AAAAAAAAAAAAAA!!!!!!!!!!!!"

if [ ! -e /etc/nginx/cert/rselva-2.42.fr.crt ]
then
	mkcert \
		-cert-file /etc/nginx/cert/rselva-2.42.fr.crt \
		-key-file /etc/nginx/cert/rselva-2.42.fr.key \
		"${WEB_DOMAIN}" "*.${WEB_DOMAIN}"
fi
