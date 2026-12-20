# Docker / Docker Compose — решения

Задания расположены **в том же порядке**, что и в README преподавателя: https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/README.md

## Навигация
- [⬅️ К корню репозитория](../../README.md)
- [Docker ImageLibrary](../ImageLibrary/)
- [Docker Dockerfile](../Dockerfile/)

## Проекты (порядок как у преподавателя)

| № | Задание (источник) | Папка в этом репо | Статус | Лог | Команды |
|---:|---|---|---|---|---|
| 1 | [Joomla](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/joomla.md) | [Joomla](./Joomla/) | выполнено (см. лог) | [execution.log](./Joomla/execution.log) | [commands.sh](./Joomla/commands.sh) |
| 2 | [WordPress](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/WordPress.md) | [WordPress](./WordPress/) | выполнено (см. лог) | [execution.log](./WordPress/execution.log) | [commands.sh](./WordPress/commands.sh) |
| 3 | [MySQL + phpMyAdmin](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/mySQLphpMyAdmin.md) | [mySQLphpMyAdmin](./mySQLphpMyAdmin/) | выполнено (см. лог) | [execution.log](./mySQLphpMyAdmin/execution.log) | [commands.sh](./mySQLphpMyAdmin/commands.sh) |
| 4 | [PostgresSQL](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgresSQL.md) | [PostgresSQL](./PostgresSQL/) | выполнено (см. лог) | [execution.log](./PostgresSQL/execution.log) | [commands.sh](./PostgresSQL/commands.sh) |
| 5 | [PostgreSQL+pgAdmin](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/PostgreSQL_pgAdmin.md) | [PostgreSQL_pgAdmin](./PostgreSQL_pgAdmin/) | выполнено (см. лог) | [execution.log](./PostgreSQL_pgAdmin/execution.log) | [commands.sh](./PostgreSQL_pgAdmin/commands.sh) |
| 6 | [drawDB](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/drawDB.md) | [drawDB](./drawDB/) | выполнено (см. лог) | [execution.log](./drawDB/execution.log) | [commands.sh](./drawDB/commands.sh) |
| 7 | [LibreDB Studio](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/LibreDB_Studio.md) | [LibreDB_Studio](./LibreDB_Studio/) | выполнено (см. лог) | [execution.log](./LibreDB_Studio/execution.log) | [commands.sh](./LibreDB_Studio/commands.sh) |
| 8 | [Homehub](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/Homehub.md) | [Homehub](./Homehub/) | выполнено (см. лог) | [execution.log](./Homehub/execution.log) | [commands.sh](./Homehub/commands.sh) |
| 9 | [CloudBeaver](https://github.com/rurewa/imfua/blob/main/content/Docker/DockerCompose/CloudBeaver.md) | [CloudBeaver](./CloudBeaver/) | выполнено (см. лог) | [execution.log](./CloudBeaver/execution.log) | [commands.sh](./CloudBeaver/commands.sh) |
| 10 | [arcada (пока не обязательный)](https://github.com/mehanix/arcada) | `arcada` (нет) | не выполнено (папка не создана) | — | — |

## Дополнительно
- [videoeditor](./videoeditor/) — попытка запуска по инструкции, ограничение `.env` зафиксировано в логе (в списке преподавателя отдельным пунктом не был, но задание есть в репо курса).

## Примечание
- Проверка в headless WSL: `docker compose ps`, `curl`, `docker compose logs`, затем `down -v`.
