IMG_NX = nginx:inception
IMG_WP = wordpress:inception
IMG_DB = mariadb:inception

CNT_NX = nginx_container
CNT_WP = wordpress_container
CNT_DB = mariadb_container

NET = inception_net

VOL_WP = v_wordpress
VOL_DB = v_database

WEB_SRC = $(VOL_WP)
WEB_DST = /var/www/rselva-2.42.fr

DB_SRC = $(VOL_DB)
DB_DST = /var/lib/mysql

run:
	docker run --name $(CNT_DB) --network=$(NET) --env-file srcs/.env --mount type=volume,src=$(DB_SRC),dst=$(DB_DST) -d $(IMG_DB)
	docker run --name $(CNT_WP) --network=$(NET) --env-file srcs/.env --mount type=volume,src=$(WEB_SRC),dst=$(WEB_DST) -d $(IMG_WP)
	docker run --name $(CNT_NX) --network=$(NET) --env-file srcs/.env --mount type=volume,src=$(WEB_SRC),dst=$(WEB_DST) -d -p 8000:443 $(IMG_NX)

build:
	docker build -t $(IMG_WP) ./srcs/requirements/wordpress/
	docker build -t $(IMG_NX) ./srcs/requirements/nginx/
	docker build -t $(IMG_DB) ./srcs/requirements/mariadb/

network:
	docker inspect $(NET) 2>/dev/null 1>&2 || docker network create $(NET)

volumes:
	docker inspect $(VOL_WP) 2>/dev/null 1>&2 || docker volume create $(VOL_WP)
	docker inspect $(VOL_DB) 2>/dev/null 1>&2 || docker volume create $(VOL_DB)

stop:
	docker stop $(CNT_DB) $(CNT_WP) $(CNT_NX)

start:
	docker start $(CNT_DB) $(CNT_WP) $(CNT_NX)

remove:
	docker rm -f $(CNT_DB) $(CNT_WP) $(CNT_NX)

clean: remove
	docker inspect $(VOL_WP) 2>/dev/null 1>&2 && docker volume rm $(VOL_WP) || :
	docker inspect $(VOL_DB) 2>/dev/null 1>&2 && docker volume rm $(VOL_DB) || :
	docker inspect $(NET) 2>/dev/null 1>&2 && docker network rm $(NET) || :

re: clean build network volumes run

logs:
	docker logs $(CNT_NX)
	@echo -e '\001\033[93m\002-----------------------------------------------\001\033[0m\002'
	docker logs $(CNT_WP)
	@echo -e '\001\033[93m\002-----------------------------------------------\001\033[0m\002'
	docker logs $(CNT_DB)

bash:
	docker exec -it $(CNT_WP) bash

.PHONY: build network run stop clean re logs bash
