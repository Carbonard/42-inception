#!/bin/bash

DOMAIN=$1

mkcert \
	-cert-file /etc/nginx/cert/${DOMAIN}.crt \
	-key-file /etc/nginx/cert/${DOMAIN}.key \
	"${DOMAIN}" "*.${DOMAIN}"
