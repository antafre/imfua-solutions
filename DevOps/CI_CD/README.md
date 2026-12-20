# DevOps / CI-CD — решения (GitHub Actions)

Сводка по CI/CD заданиям из `rurewa/imfua/content/DevOps/CI_CD`.

## Навигация
- [⬅️ К корню репозитория](../../README.md)

## Реальные пайплайны (отдельные public репозитории + Actions runs)

| Задание | Репозиторий | Последний run | Статус |
|---|---|---|---|
| Первый Pipeline (Hello) | https://github.com/antafre/my-first-cicd | https://github.com/antafre/my-first-cicd/actions/runs/50560264082 | success |
| Python CI (lint/test matrix + Docker build) | https://github.com/antafre/cicd-python-app | https://github.com/antafre/cicd-python-app/actions/runs/50578554828 | success (первый run падал из-за Python 3.9 на ubuntu-latest, исправлено) |
| Node.js CI (lint/test matrix + Docker build) | https://github.com/antafre/cicd-node-app | https://github.com/antafre/cicd-node-app/actions/runs/50578324879 | success |
| Go CI (lint/test + coverage + Docker build) | https://github.com/antafre/cicd-go-app | https://github.com/antafre/cicd-go-app/actions/runs/50578377207 | success |

## Как проверять
1. Открыть репозиторий из таблицы.
2. Перейти во вкладку **Actions**.
3. Открыть указанный run и посмотреть логи job'ов.

## Что осталось из списка CI/CD README (в работе/следующим этапом)
- Rust / PHP / C++ / Java пайплайны
- CI/CD с публикацией (GHCR/Releases/Pages/Deploy)

> Для задач, требующих реального запуска Actions, используется формат отдельных репозиториев `antafre/cicd-*` (чтобы были реальные workflow runs и логи).
