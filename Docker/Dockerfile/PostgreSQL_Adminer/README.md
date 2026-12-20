# Dockerfile: PostgreSQL + Admin UI (самостоятельное задание)

- [⬅️ Назад к Dockerfile](../README.md) · [К корню репозитория](../../README.md)


- Собран собственный образ PostgreSQL с `init.sql` (инициализация через `/docker-entrypoint-initdb.d/`).
- Поднят контейнер БД + соответствующий web-интерфейс в одной docker-сети.
- Проверка: SQL-запрос к таблице и HTTP-проверка UI (`curl`).
- Ограничение: headless WSL, проверка через CLI/логи.
