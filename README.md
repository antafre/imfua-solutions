# imfua-solutions

Решения заданий из [`rurewa/imfua`](https://github.com/rurewa/imfua), оформленные как репозиторий с логами выполнения.

> Аккаунт публикации: `antafre`  
> Среда выполнения: Linux/WSL (headless), Docker Engine (`docker.io`) + Docker Compose v2, MySQL 8.0 в контейнерах.

## Быстрая навигация

| Раздел | Что внутри | Открыть |
|---|---|---|
| Docker / ImageLibrary | Запуски готовых образов (nginx, db, adminer, portainer и т.д.) с командами и логами | [`Docker/ImageLibrary/`](./Docker/ImageLibrary/) |
| Docker / Dockerfile | Сборка и запуск образов из Dockerfile (в т.ч. C++/Qt/FTXUI/dotNet/Python/Node/Java и др.) | [`Docker/Dockerfile/`](./Docker/Dockerfile/) |
| Docker / Docker Compose | Compose-проекты (WordPress/Joomla/Postgres+pgAdmin/CloudBeaver/drawDB/Homehub и др.) | [`Docker/DockerCompose/`](./Docker/DockerCompose/) |
| DevOps / CI-CD | Реальные GitHub Actions пайплайны (отдельные репозитории) + ссылки на runs/logs | [`DevOps/CI_CD/`](./DevOps/CI_CD/) |
| Basics DB Design | Практики по MySQL/нормализации/индексам (SQL, run.sh, execution.log, dump) | [`Basics_database_design/`](./Basics_database_design/) |

## Структура репозитория

```text
.
├── Docker/
│   ├── ImageLibrary/      # задания по готовым образам
│   ├── Dockerfile/        # задания по Dockerfile
│   └── DockerCompose/     # задания по Docker Compose
├── DevOps/
│   └── CI_CD/             # ссылки/сводка по CI/CD пайплайнам
└── Basics_database_design/ # практика по проектированию БД
```

## Как смотреть решения

- Внутри каждого задания есть `execution.log` (фактический вывод выполнения) и `commands.sh`/`run.sh` (как запускалось).
- Для DB-практик дополнительно есть `dump.sql`/`dump_*.sql` и `my_actions.log` (хвост general log).
- Для web-сервисов в headless-среде проверка делалась через `curl` и `docker logs` (вместо GUI-скриншотов).
- Где GUI/X11 недоступен (Qt/FLTK/Doom и т.п.) или образ тяжёлый/ограничен сетью — это явно отмечено в README/логах.

## CI/CD репозитории (реальные Actions)

- https://github.com/antafre/my-first-cicd — Hello pipeline (success)
- https://github.com/antafre/cicd-python-app — Python CI (lint/test matrix + Docker build)
- https://github.com/antafre/cicd-node-app — Node.js CI (lint/test matrix + Docker build)
- https://github.com/antafre/cicd-go-app — Go CI (lint/test + coverage + Docker build)

Подробная сводка и ссылки на runs: [`DevOps/CI_CD/README.md`](./DevOps/CI_CD/README.md).

## Источник заданий

- https://github.com/rurewa/imfua
