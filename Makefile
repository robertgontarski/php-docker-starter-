DOCKER-LOCAL-PATH := ./docker/local
DOCKER := docker
COMPOSE := $(DOCKER) compose -f $(DOCKER-LOCAL-PATH)/docker-compose.yml

start:
	@$(COMPOSE) up -d

stop:
	@$(COMPOSE) down --remove-orphans

restart: stop start

rebuild: stop
	@$(COMPOSE) up -d --build

status:
	@$(COMPOSE) ps -a

php:
	@$(COMPOSE) exec -it php bash

postgres:
	@$(COMPOSE) exec -it postgres bash