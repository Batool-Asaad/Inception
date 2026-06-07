COMPOSE = docker compose -f srcs/docker-compose.yml

all:
	$(COMPOSE) up --build -d

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down -v
	docker system prune -af

re: clean all

logs:
	$(COMPOSE) logs -f

logs_nginx:
	$(COMPOSE) logs -f nginx

logs_mariadb:
	$(COMPOSE) logs -f mariadb

logs_wordpress:
	$(COMPOSE) logs -f wordpress

ps:
	$(COMPOSE) ps

.PHONY: all down clean re logs logs_nginx logs_mariadb logs_wordpress ps
