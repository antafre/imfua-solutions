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

Все пайплайны выполнены как отдельные публичные репозитории с реальными запусками GitHub Actions:

| Категория | Репозитории |
|---|---|
| Базовые CI | [my-first-cicd](https://github.com/antafre/my-first-cicd) · [cicd-python-app](https://github.com/antafre/cicd-python-app) · [cicd-node-app](https://github.com/antafre/cicd-node-app) · [cicd-go-app](https://github.com/antafre/cicd-go-app) |
| CI по языкам | [cicd-rust-app](https://github.com/antafre/cicd-rust-app) · [cicd-php-app](https://github.com/antafre/cicd-php-app) · [cicd-cpp-app](https://github.com/antafre/cicd-cpp-app) · [cicd-java-app](https://github.com/antafre/cicd-java-app) |
| Публикация в GHCR | [cicd-rust-ghcr](https://github.com/antafre/cicd-rust-ghcr) · [cicd-go-ghcr](https://github.com/antafre/cicd-go-ghcr) |
| Бинарники в Releases | [cicd-go-binaries](https://github.com/antafre/cicd-go-binaries) · [cicd-python-pyinstaller](https://github.com/antafre/cicd-python-pyinstaller) · [cicd-dotnet-binaries](https://github.com/antafre/cicd-dotnet-binaries) · [cicd-go-gui](https://github.com/antafre/cicd-go-gui) · [cicd-hex-loader](https://github.com/antafre/cicd-hex-loader) · [cicd-arduino-manager](https://github.com/antafre/cicd-arduino-manager) |
| Deploy на GitHub Pages | [cicd-static-pages](https://github.com/antafre/cicd-static-pages) ([сайт](https://antafre.github.io/cicd-static-pages/)) · [cicd-hello-pages](https://github.com/antafre/cicd-hello-pages) ([сайт](https://antafre.github.io/cicd-hello-pages/)) |

Подробная сводка с run-ссылками по каждому пункту: [`DevOps/CI_CD/README.md`](./DevOps/CI_CD/README.md).

## Источник заданий

- https://github.com/rurewa/imfua
