#!/bin/bash

if [ -e /run/secrets/ftp_user -a -e /run/secrets/ftp_pass ]
then
	useradd -ou 33 -m -d /home/ftpuser -s /bin/bash ftpuser

	echo "$FTP_USER:$(cat /run/secrets/ftp_password)" | chpasswd
fi

exec "$@"
