# Docker / Docker Compose — решения

Задания расположены **в том же порядке**, что и в README преподавателя: https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/README.md

## Навигация
- [⬅️ К корню репозитория](../../README.md)
- [Docker ImageLibrary](../ImageLibrary/)
- [Docker Dockerfile](../Dockerfile/)

## Проекты (порядок как у преподавателя)

| № | Решение (1 клик) | Папка / условие | Статус | Лог | Команды |
|---:|---|---|---|---|---|
| 1 | [Joomla](./Joomla/) | [Joomla](./Joomla/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/joomla.md) | выполнено (см. лог) | [execution.log](./Joomla/execution.log) | [commands.sh](./Joomla/commands.sh) |
| 2 | [WordPress](./WordPress/) | [WordPress](./WordPress/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/WordPress.md) | выполнено (см. лог) | [execution.log](./WordPress/execution.log) | [commands.sh](./WordPress/commands.sh) |
| 3 | [MySQL + phpMyAdmin](./mySQLphpMyAdmin/) | [mySQLphpMyAdmin](./mySQLphpMyAdmin/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/mySQLphpMyAdmin.md) | выполнено (см. лог) | [execution.log](./mySQLphpMyAdmin/execution.log) | [commands.sh](./mySQLphpMyAdmin/commands.sh) |
| 4 | [PostgresSQL](./PostgresSQL/) | [PostgresSQL](./PostgresSQL/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgresSQL.md) | выполнено (см. лог) | [execution.log](./PostgresSQL/execution.log) | [commands.sh](./PostgresSQL/commands.sh) |
| 5 | [PostgreSQL+pgAdmin](./PostgreSQL_pgAdmin/) | [PostgreSQL_pgAdmin](./PostgreSQL_pgAdmin/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md) | выполнено (см. лог) | [execution.log](./PostgreSQL_pgAdmin/execution.log) | [commands.sh](./PostgreSQL_pgAdmin/commands.sh) |
| 6 | [drawDB](./drawDB/) | [drawDB](./drawDB/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/drawDB.md) | выполнено (см. лог) | [execution.log](./drawDB/execution.log) | [commands.sh](./drawDB/commands.sh) |
| 7 | [LibreDB Studio](./LibreDB_Studio/) | [LibreDB_Studio](./LibreDB_Studio/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md) | выполнено (см. лог) | [execution.log](./LibreDB_Studio/execution.log) | [commands.sh](./LibreDB_Studio/commands.sh) |
| 8 | [Homehub](./Homehub/) | [Homehub](./Homehub/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/Homehub.md) | выполнено (см. лог) | [execution.log](./Homehub/execution.log) | [commands.sh](./Homehub/commands.sh) |
| 9 | [CloudBeaver](./CloudBeaver/) | [CloudBeaver](./CloudBeaver/) · [условие](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/CloudBeaver.md) | выполнено (см. лог) | [execution.log](./CloudBeaver/execution.log) | [commands.sh](./CloudBeaver/commands.sh) |
| 10 | arcada (пока не обязательный) · [условие](https://github.com/mehanix/arcada) | `arcada` (нет) | не выполнено (папка не создана) | — | — |

## Дополнительно
- [videoeditor](./videoeditor/) — попытка запуска по инструкции, ограничение `.env` зафиксировано в логе (в списке преподавателя отдельным пунктом не был, но задание есть в репо курса).

## Примечание
- Проверка в headless WSL: `docker compose ps`, `curl`, `docker compose logs`, затем `down -v`.
