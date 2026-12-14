FROM debian:bookworm

RUN apt-get update && apt-get install -y vsftpd\
 && rm -rf /var/lib/apt/lists/*\
 && mkdir -p /var/run/vsftpd/empty

RUN useradd -ou 33 -m -d /home/ftpuser -s /bin/bash ftpuser\
 && echo "ftpuser:1234" | chpasswd

RUN sed -i 's|^listen=.*|listen=YES|' /etc/vsftpd.conf\
 && sed -i 's|^listen_ipv6=.*|listen_ipv6=NO|' /etc/vsftpd.conf\
 && sed -i 's|^#write_enable=YES|write_enable=YES|' /etc/vsftpd.conf\
 && sed -i 's|^#chroot_local_user=YES|chroot_local_user=YES|' /etc/vsftpd.conf\
 && echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf\
 && echo "pasv_enable=YES" >> /etc/vsftpd.conf\
 && echo "pasv_min_port=40000" >> /etc/vsftpd.conf\
 && echo "pasv_max_port=40005" >> /etc/vsftpd.conf\
 && echo "local_root=/var/www/wordpress" >> /etc/vsftpd.conf

EXPOSE 21 40000-40005

CMD ["vsftpd", "/etc/vsftpd.conf"]
