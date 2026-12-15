COMPOSE_BASE = docker compose -p inception
COMPOSE_MANDATORY = $(COMPOSE_BASE) -f srcs/docker-compose.yml
COMPOSE_BONUS = $(COMPOSE_MANDATORY) -f srcs/docker-compose_bonus.yml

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
	$(COMPOSE_BASE) stop

down:
	$(COMPOSE_BASE) down

clean:
	$(COMPOSE_BASE) down -v

clean_volume_data:
	if [ -e ./srcs/data ]; then \
		docker run --rm --mount type=bind,src=./srcs/data/,dst=/tmp debian:bookworm bash -c 'rm -rf /tmp/*'; \
	fi
	rm -rf $(DATA_DIR)/
# 	sudo rm -rf $(DATA_DIR)/

fclean:
	$(COMPOSE_BASE) down -v
	$(MAKE) clean_volume_data

ffclean:
	$(COMPOSE_BONUS) down -v --rmi all
	$(MAKE) clean_volume_data

re: clean all

fre: fclean build up

ffre: ffclean rebuild up

logs:
	$(COMPOSE_BASE) logs $(C)

ps:
	$(COMPOSE_BASE) ps -a

lists:
	docker images -a
	@echo
	docker ps -a
	@echo
	docker volume ls
	@echo
	docker network ls

bash:
	$(COMPOSE_BASE) exec $(C) bash

$(DATA_DIR)/%:
	mkdir -p $@

ifeq ($(strip $(MAKECMDGOALS)),bonus)
bonus: all
else
bonus:
	@:
endif


.PHONY: all build rebuild up stop down clean fclean ffclean re fre ffre logs ps lists clean_volume_data bonus
