#!/bin/bash

if [ ! -e /etc/nginx/cert/rselva-2.42.fr.crt ]
then
	mkcert \
		-cert-file /etc/nginx/cert/rselva-2.42.fr.crt \
		-key-file /etc/nginx/cert/rselva-2.42.fr.key \
		"${WEB_DOMAIN}" "*.${WEB_DOMAIN}"
fi
