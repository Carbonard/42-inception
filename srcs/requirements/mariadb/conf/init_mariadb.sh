#/bin/bash

service mariadb start

mariadb-secure-installation << eof

y
y
RootPass
RootPass
y
y
y
y
eof

fi