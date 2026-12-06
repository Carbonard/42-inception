#!/bin/bash

if [ ! -e /etc/nginx/cert/${WEB_DOMAIN}.crt ]
then
	/usr/local/bin/generate_cert.sh
fi

exec "$@"
