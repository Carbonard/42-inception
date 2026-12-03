IMG_NGINX = nginx:inception
IMG_WP = wordpress:inception

CNT_NGINX = nginx_container
CNT_WP = wordpress_container

NET = inception_net

WEB_DIR = /var/www/rselva-2.42.fr

run: build network
	docker run --name $(CNT_WP) --network=$(NET) --mount type=bind,src=./volumes/website,dst=$(WEB_DIR) -d $(IMG_WP)
	docker run --name $(CNT_NGINX) --network=$(NET) --mount type=bind,src=./volumes/website,dst=$(WEB_DIR) -p 8000:443 -d $(IMG_NGINX)

build:
	docker build -t $(IMG_NGINX) ./srcs/requirements/nginx/
	docker build -t $(IMG_WP) ./srcs/requirements/wordpress/

network:
	docker inspect $(NET) 2>/dev/null 1>&2 || docker network create $(NET)

stop:
	docker stop $(CNT_NGINX) $(CNT_WP)

clean:
	docker rm -f $(CNT_NGINX) $(CNT_WP)
	docker inspect $(NET) 2>/dev/null 1>&2 && docker network rm $(NET) || :

re: clean run

logs:
	docker logs $(CNT_NGINX)
	docker logs $(CNT_WP)

bash:
	docker exec -it $(CNT_NGINX) bash

.PHONY: build network run stop clean re logs bash
