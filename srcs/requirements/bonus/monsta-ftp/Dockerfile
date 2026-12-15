FROM debian:bookworm

RUN apt update && apt install -y wget unzip php

RUN wget https://www.monstaftp.com/downloads/monsta_ftp_2.14.14_install.zip -O /tmp/ftp-monsta.zip\
 && unzip /tmp/ftp-monsta.zip -d /var/www/

EXPOSE 8000

USER www-data

CMD ["php", "-S", "0.0.0.0:8000", "-t", "/var/www/mftp"]
