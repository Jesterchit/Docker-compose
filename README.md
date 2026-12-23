# JS Fastify Blog

Учебный проект по Docker и автоматизации
развёртывания приложения.

## Требования

- Docker Desktop
- Docker Compose v2
- Git
- Аккаунт Docker Hub

## Установка

Клонировать репозиторий:

git clone <ссылка-на-твой-репозиторий>

Перейти в проект:

cd project

Создать файл окружения:

cp .env.example .env

Загрузить исходное приложение:

git clone https://github.com/hexlet-components/js-fastify-blog.git app

Удалить вложенный Git:

rm -rf app/.git

## Установка зависимостей

docker compose run --rm app make setup

## Запуск

docker compose up --build

Приложение доступно:

https://localhost/0.0.0.0

## Тестирование

make ci

## Остановка

docker compose down

## Используемые технологии

- Docker
- Docker Compose
- Node.js
- Fastify
- PostgreSQL
- Caddy
- GitHub Actions
- Docker Hub