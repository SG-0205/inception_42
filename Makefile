all: 
	mkdir -p /home/sgoldenb/data/mariadb
	mkdir -p /home/sgoldenb/data/wordpress
	docker compose -f ./srcs/docker-compose.yml build
	docker compose -f ./srcs/docker-compose.yml up -d

logs:
	docker compose -f ./srcs/docker-compose.yml logs

clean:
	docker container stop nginx mariadb wordpress

fclean: clean
	@sudo rm -rf /home/sgoldenb/data/mariadb/*
	@sudo rm -rf /home/sgoldenb/data/wordpress/*
	@docker system prune -af

re: fclean all

.PHONY: all logs clean fclean