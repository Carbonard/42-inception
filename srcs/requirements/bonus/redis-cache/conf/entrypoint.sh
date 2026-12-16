#!/bin/bash

exec redis-server /etc/redis/redis.conf --port 6379 --requirepass "$(cat /run/secrets/redis_password)" --loglevel verbose