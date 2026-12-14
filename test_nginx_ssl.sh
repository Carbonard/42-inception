#!/bin/bash

set -e

trap 'rm -f Dockerfile test-compose.yml' EXIT

make fclean bonus

cat > Dockerfile << EOF
FROM debian:bookworm

RUN apt update && apt install -y mkcert curl

ENTRYPOINT ["sleep","infinity"]
EOF

cat > test-compose.yml << EOF
services:
  mkcert:
    pull_policy: never
    build: ..
    image: mkcert:test
    container_name: mkcert
    restart: always
    networks:
      - net_inception

networks:
  net_inception:
EOF

trap 'rm -f Dockerfile test-compose.yml rootCA.pem && docker compose -p test down' EXIT


docker compose -p test -f srcs/docker-compose.yml -f test-compose.yml up --build -d

docker compose -p test cp nginx:/var/www/.local/share/mkcert/rootCA.pem .
rootCA=$(cat rootCA.pem)
docker compose -p test exec mkcert bash -c "echo "$rootCA" > /usr/local/share/ca-certificates/rootCA.crt"

docker compose -p test exec mkcert update-ca-certificates

docker compose -p test exec mkcert bash -c "
getent hosts nginx | sed 's|nginx|rselva-2.42.fr|' >> /etc/hosts"

docker compose -p test exec mkcert cat /etc/hosts

echo '***********************************'

docker compose -p test exec mkcert bash -c 'curl -L https://rselva-2.42.fr; echo $?'

echo '***********************************'
