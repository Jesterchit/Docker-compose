# Docker Compose — Fastify Blog

Проект контейнеризации приложения [JS Fastify Blog](https://github.com/hexlet-components/js-fastify-blog) с использованием Docker, Docker Compose, PostgreSQL и Caddy.

## Требования

- Docker
- Docker Compose
- Git

## Установка

```bash
git clone https://github.com/Jesterchit/Docker-compose.git
cd Docker-compose
cp .env.example .env
```

При необходимости отредактировать `.env`.

## Запуск приложения

```bash
make dev
```

Приложение доступно:
- http://localhost:8080
- https://localhost

## Запуск тестов

```bash
make ci
```

## Сборка production-образа

```bash
make build
```

## Остановка контейнеров

```bash
make down
```

## Docker Hub

Образ: `jesterchit/hexlet-fastify-blog`

Теги:
- `latest`
- Commit SHA

## CI/CD

GitHub Actions автоматически:
1. Запускает тесты.
2. Собирает production-образ.
3. Публикует образ в Docker Hub.
4. Сохраняет digest образа.

## Структура проекта

- `app/` — исходный код приложения.
- `services/caddy/` — конфигурация Caddy.
- `Dockerfile` — dev-образ.
- `Dockerfile.production` — production-образ.
- `docker-compose.yml` — тестовое окружение.
- `docker-compose.override.yml` — локальная разработка.
- `Makefile` — команды проекта.
- `.github/workflows/` — CI/CD.
