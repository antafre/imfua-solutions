# imfua-solutions

Решения заданий из [`rurewa/imfua`](https://github.com/rurewa/imfua), оформленные как репозиторий с логами выполнения.

> Аккаунт публикации: `antafre`  
> Среда выполнения: Linux/WSL (headless), Docker Engine (`docker.io`) + Docker Compose v2, MySQL 8.0 в контейнерах.

## Быстрая навигация (1 клик до решения)

- **Docker ImageLibrary (по порядку преподавателя):** [открыть список решений](./Docker/ImageLibrary/README.md)
- **Docker Dockerfile (по порядку преподавателя):** [открыть список решений](./Docker/Dockerfile/README.md)
- **Docker Docker Compose (по порядку преподавателя):** [открыть список решений](./Docker/DockerCompose/README.md)
- **DevOps CI/CD (по порядку преподавателя):** [открыть список решений](./DevOps/CI_CD/README.md)
- **Basics DB Design (по порядку преподавателя):** [открыть список решений](./Basics_database_design/README.md)

> В каждом разделе первый столбец таблицы ведёт **сразу в решение** (папку/репозиторий). Рядом есть ссылка на условие.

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
