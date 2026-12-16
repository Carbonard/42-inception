#!/bin/bash

if [ -n "$FTP_USER" -a -e /run/secrets/ftp_password ]
then
	if ! id "$FTP_USER" &>/dev/null; then
		useradd -o -u 33 -m -d /home/"$FTP_USER" -s /bin/bash "$FTP_USER"
	fi

	echo "$FTP_USER:$(cat /run/secrets/ftp_password)" | chpasswd
fi

exec "$@"
