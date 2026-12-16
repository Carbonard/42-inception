FROM debian:bookworm

RUN apt update\
 && apt install -y lsb-release curl gpg\
 && curl -fsSL https://packages.redis.io/gpg | gpg --dearmor -o /usr/share/keyrings/redis-archive-keyring.gpg\
 && chmod 644 /usr/share/keyrings/redis-archive-keyring.gpg\
 && echo "deb [signed-by=/usr/share/keyrings/redis-archive-keyring.gpg] https://packages.redis.io/deb $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/redis.list\
 && apt update\
 && apt install -y redis

RUN sed -i 's|^bind.*|bind 0.0.0.0|' /etc/redis/redis.conf
RUN sed -i 's|^logfile.*|logfile /dev/stdout|' /etc/redis/redis.conf

COPY conf/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 6379

USER redis

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
