COMPOSE = docker compose -f srcs/docker-compose.yml -p inception

DATA = ./srcs/data

all: build up

build:
	$(COMPOSE) build

rebuild:
	$(COMPOSE) build --no-cache

up: | $(DATA)/database $(DATA)/website
	$(COMPOSE) up -d

stop:
	$(COMPOSE) stop

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down -v

fclean:
	$(COMPOSE) down -v
	sudo rm -rf $(DATA)/

ffclean:
	$(COMPOSE) down -v --rmi all
	sudo rm -rf $(DATA)/

re: clean all

fre: fclean build up

ffre: ffclean rebuild up

logs:
	$(COMPOSE) logs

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

$(DATA)/%:
	mkdir -p $@

.PHONY: all build rebuild up stop down clean fclean ffclean re fre ffre logs ps lists
