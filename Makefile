.PHONY: setup dev ci down build

# Установка зависимостей приложения
setup:
	docker compose run --rm app make setup

# Запуск приложения
dev:
	docker compose up --build

# Запуск тестов в отдельном окружении
ci:
	@docker compose -p blog-test -f docker-compose.yml up --build --abort-on-container-exit --exit-code-from app; \
	code=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$code

# Сборка production-образа
build:
	docker compose -f docker-compose.yml build app

# Остановка контейнеров
down:
	docker compose down