# Docker / Docker Compose — решения

Задания из `rurewa/imfua` (раздел Docker DockerCompose). Для каждого проекта сохранены compose-файлы/команды и лог выполнения.

## Навигация
- [⬅️ К корню репозитория](../../README.md)
- [Docker ImageLibrary](../ImageLibrary/)
- [Docker Dockerfile](../Dockerfile/)

## Проекты

| Проект | Папка | Лог | Команды | Примечание |
|---|---|---|---|---|
| CloudBeaver | [CloudBeaver](./CloudBeaver/) | [execution.log](./CloudBeaver/execution.log) | [commands](./CloudBeaver/commands.sh) | compose up/ps/logs/down зафиксированы |
| Homehub | [Homehub](./Homehub/) | [execution.log](./Homehub/execution.log) | [commands](./Homehub/commands.sh) | compose up/ps/logs/down зафиксированы |
| Joomla | [Joomla](./Joomla/) | [execution.log](./Joomla/execution.log) | [commands](./Joomla/commands.sh) | compose up/ps/logs/down зафиксированы |
| LibreDB_Studio | [LibreDB_Studio](./LibreDB_Studio/) | [execution.log](./LibreDB_Studio/execution.log) | [commands](./LibreDB_Studio/commands.sh) | compose up/ps/logs/down зафиксированы |
| PostgreSQL_pgAdmin | [PostgreSQL_pgAdmin](./PostgreSQL_pgAdmin/) | [execution.log](./PostgreSQL_pgAdmin/execution.log) | [commands](./PostgreSQL_pgAdmin/commands.sh) | compose up/ps/logs/down зафиксированы |
| PostgresSQL | [PostgresSQL](./PostgresSQL/) | [execution.log](./PostgresSQL/execution.log) | [commands](./PostgresSQL/commands.sh) | compose up/ps/logs/down зафиксированы |
| WordPress | [WordPress](./WordPress/) | [execution.log](./WordPress/execution.log) | [commands](./WordPress/commands.sh) | compose up/ps/logs/down зафиксированы |
| drawDB | [drawDB](./drawDB/) | [execution.log](./drawDB/execution.log) | [commands](./drawDB/commands.sh) | compose up/ps/logs/down зафиксированы |
| mySQLphpMyAdmin | [mySQLphpMyAdmin](./mySQLphpMyAdmin/) | [execution.log](./mySQLphpMyAdmin/execution.log) | [commands](./mySQLphpMyAdmin/commands.sh) | compose up/ps/logs/down зафиксированы |
| videoeditor | [videoeditor](./videoeditor/) | [execution.log](./videoeditor/execution.log) | [commands](./videoeditor/commands.sh) | попытка запуска + ограничение (.env) в логе |

## Примечания
- Проверка в headless WSL выполнялась через `docker compose ps`, `curl`, `docker compose logs`.
