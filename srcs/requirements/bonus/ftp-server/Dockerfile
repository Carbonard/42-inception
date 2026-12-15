FROM debian:bookworm

RUN apt-get update && apt-get install -y vsftpd\
 && rm -rf /var/lib/apt/lists/*\
 && mkdir -p /var/run/vsftpd/empty

COPY ./conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh\
 && sed -i 's|^listen=.*|listen=YES|' /etc/vsftpd.conf\
 && sed -i 's|^listen_ipv6=.*|listen_ipv6=NO|' /etc/vsftpd.conf\
 && sed -i 's|^#write_enable=YES|write_enable=YES|' /etc/vsftpd.conf\
 && sed -i 's|^#chroot_local_user=YES|chroot_local_user=YES|' /etc/vsftpd.conf\
 && echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf\
 && echo "pasv_enable=YES" >> /etc/vsftpd.conf\
 && echo "pasv_min_port=40000" >> /etc/vsftpd.conf\
 && echo "pasv_max_port=40005" >> /etc/vsftpd.conf\
 && echo "local_root=/var/www/wordpress" >> /etc/vsftpd.conf

EXPOSE 21 40000-40005

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["vsftpd", "/etc/vsftpd.conf"]
