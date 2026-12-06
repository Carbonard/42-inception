#!/bin/bash

mkcert \
	-cert-file /etc/nginx/cert/${WEB_DOMAIN}.crt \
	-key-file /etc/nginx/cert/${WEB_DOMAIN}.key \
	"${WEB_DOMAIN}" "*.${WEB_DOMAIN}"
