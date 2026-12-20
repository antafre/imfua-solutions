# DevOps / CI-CD — решения (GitHub Actions)

Список расположен **в том же порядке**, что и в README преподавателя: https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/README.md

## Навигация
- [⬅️ К корню репозитория](../../README.md)

## Пайплайны (порядок как у преподавателя)

| № | Решение (1 клик) | Репозиторий / условие | Run / Actions | Статус |
|---:|---|---|---|---|
| 1 | [CI — Первый Pipeline](https://github.com/antafre/my-first-cicd) | [my-first-cicd](https://github.com/antafre/my-first-cicd) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello.md) | [run](https://github.com/antafre/my-first-cicd/actions/runs/50560264082) | success |
| 2 | [CI — Пайплайн для Python](https://github.com/antafre/cicd-python-app) | [cicd-python-app](https://github.com/antafre/cicd-python-app) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python.md) | [run](https://github.com/antafre/cicd-python-app/actions/runs/50578554828) | success |
| 3 | [CI — Node.js / TypeScript – REST API с тестами](https://github.com/antafre/cicd-node-app) | [cicd-node-app](https://github.com/antafre/cicd-node-app) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/NodeJS.md) | [run](https://github.com/antafre/cicd-node-app/actions/runs/50578324879) | success |
| 4 | [CI — Go](https://github.com/antafre/cicd-go-app) | [cicd-go-app](https://github.com/antafre/cicd-go-app) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go.md) | [run](https://github.com/antafre/cicd-go-app/actions/runs/50578377207) | success |
| 5 | CI — Rust (консольная утилита) | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | — | не сделано |
| 6 | CI — PHP с MySQL | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/PHP.md) | — | не сделано |
| 7 | CI — C++ | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/cpp.md) | — | не сделано |
| 8 | CI — Hello Java! | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello_java.md) | — | не сделано |
| 9 | CI — Pipeline CI на Rust в GitHub Actions 1 (дубль в списке) | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | — | не сделано |
| 10 | CI/CD — Rust CLI с публикацией в GHCR | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Rust.md) | — | не сделано |
| 11 | CI/CD — Go CLI с публикацией в GHCR | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Go.md) | — | не сделано |
| 12 | CI/CD — Go CLI с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go_bin.md) | — | не сделано |
| 13 | CI/CD — Python+PyInstaller CLI с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python_PyInstaller_bin.md) | — | не сделано |
| 14 | CI/CD — C#/.NET CLI с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Dotnet.md) | — | не сделано |
| 15 | CI/CD — Go GUI с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CD_Go_GUI.md) | — | не сделано |
| 16 | CI/CD — Hex Loader (Go GUI) с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/HexLoader.md) | — | не сделано |
| 17 | CI/CD — Arduino Manager GUI (Go/Fyne) с публикацией бинарников в GitHub Releases | [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/ArduinoManager.md) | — | не сделано |
| 18 | [CI/CD (Deploy) — статический сайт на GitHub Pages](https://github.com/antafre/cicd-static-pages) | [cicd-static-pages](https://github.com/antafre/cicd-static-pages) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_static_site_Deploy.md) | [run](https://github.com/antafre/cicd-static-pages/actions/runs/50589039606) · [site](https://antafre.github.io/cicd-static-pages/) | success (Pages deployed) |
| 19 | [CI/CD (Deploy) — CI/CD на GitHub Pages (React/Vite)](https://github.com/antafre/cicd-hello-pages) | [cicd-hello-pages](https://github.com/antafre/cicd-hello-pages) · [условие](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_Deploy_GitHub_Pages.md) | [run](https://github.com/antafre/cicd-hello-pages/actions/runs/50589348013) · [site](https://antafre.github.io/cicd-hello-pages/) | success (Pages deployed) |

## Примечание
- Для заданий, где нужен реальный Actions run, используются отдельные публичные репозитории `antafre/cicd-*` / `my-first-cicd`.
- Пункты 5–17 пока не выполнены, поэтому прямых ссылок на решения по ним нет (есть только ссылки на условия).
- GitHub Pages-задания 18–19 выполнены: сайты задеплоены и доступны по ссылкам в таблице.
