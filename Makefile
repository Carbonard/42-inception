COMPOSE_MANDATORY = docker compose -f srcs/docker-compose.yml -p inception
COMPOSE_BONUS = docker compose -f srcs/docker-compose.yml -f srcs/docker-compose_bonus.yml -p inception

ifeq (bonus,$(filter bonus,$(MAKECMDGOALS)))
    COMPOSE = $(COMPOSE_BONUS)
else
    COMPOSE = $(COMPOSE_MANDATORY)
endif

DATA_DIR = ./srcs/data
DATA = $(DATA_DIR)/database $(DATA_DIR)/website

all: build up

build:
	$(COMPOSE) build

rebuild:
	$(COMPOSE) build --no-cache

up: | $(DATA)
	$(COMPOSE) up -d

stop:
	$(COMPOSE) stop

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down -v

fclean:
	$(COMPOSE) down -v
	if [ -e ./srcs/data ]; then \
		docker run --rm --mount type=bind,src=./srcs/data/,dst=/tmp debian:bookworm bash -c 'rm -rf /tmp/*'; \
	fi
	rm -rf $(DATA_DIR)/
# 	sudo rm -rf $(DATA_DIR)/

ffclean:
	$(COMPOSE) down -v --rmi all
# 	sudo rm -rf $(DATA_DIR)/

re: clean all

fre: fclean build up

ffre: ffclean rebuild up

logs:
	$(COMPOSE) logs $(C)

ps:
	$(COMPOSE) ps -a

lists:
	docker images -a
	@echo
	docker ps -a
	@echo
	docker volume ls
	@echo
	docker network ls

bash:
	$(COMPOSE) exec $(C) bash

$(DATA_DIR)/%:
	mkdir -p $@

ifeq ($(strip $(MAKECMDGOALS)),bonus)
bonus: all
else
bonus:
	@:
endif


.PHONY: all build rebuild up stop down clean fclean ffclean re fre ffre logs ps lists bonus
