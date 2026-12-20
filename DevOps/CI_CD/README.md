# DevOps / CI-CD — решения (GitHub Actions)

Список расположен **в том же порядке**, что и в README преподавателя: https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/README.md

## Навигация
- [⬅️ К корню репозитория](../../README.md)

## Пайплайны (порядок как у преподавателя)

| № | Задание | Репозиторий | Run / Actions | Статус |
|---:|---|---|---|---|
| 1 | CI | Первый Pipeline | [my-first-cicd](https://github.com/antafre/my-first-cicd) | [run](https://github.com/antafre/my-first-cicd/actions/runs/50560264082) | success |
| 2 | CI | Пайплайн для Python | [cicd-python-app](https://github.com/antafre/cicd-python-app) | [run](https://github.com/antafre/cicd-python-app/actions/runs/50578554828) | success |
| 3 | CI | Node.js / TypeScript – REST API с тестами | [cicd-node-app](https://github.com/antafre/cicd-node-app) | [run](https://github.com/antafre/cicd-node-app/actions/runs/50578324879) | success |
| 4 | CI | Go | [cicd-go-app](https://github.com/antafre/cicd-go-app) | [run](https://github.com/antafre/cicd-go-app/actions/runs/50578377207) | success |
| 5 | [CI | Rust - консольная утилита с тестами и линтингом](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | — | — | не сделано |
| 6 | [CI | PHP с MySQL – приложение с базой данных](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/PHP.md) | — | — | не сделано |
| 7 | [CI | C++](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/cpp.md) | — | — | не сделано |
| 8 | [CI | Hello Java!](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello_java.md) | — | — | не сделано |
| 9 | [CI | Pipeline CI на Rust в GitHub Actions 1](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | — | — | не сделано (дубль в списке преподавателя) |
| 10 | [CI/CD | CI/CD на Rust CLI с публикацией в GHCR](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Rust.md) | — | — | не сделано |
| 11 | [CI/CD | CI/CD на Go CLI с публикацией в GHCR](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Go.md) | — | — | не сделано |
| 12 | [CI/CD | CI/CD на Go CLI с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go_bin.md) | — | — | не сделано |
| 13 | [CI/CD | CI/CD Python+PyInstaller CLI с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python_PyInstaller_bin.md) | — | — | не сделано |
| 14 | [CI/CD | CI/CD на C#/.NET CLI с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Dotnet.md) | — | — | не сделано |
| 15 | [CI/CD | CI/CD с Go GUI с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CD_Go_GUI.md) | — | — | не сделано |
| 16 | [CI/CD | Hex Loader: CI/CD с Go GUI с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/HexLoader.md) | — | — | не сделано |
| 17 | [CI/CD | CI/CD с приложением на Go (Fyne) - Arduino Manager GUI, с публикацией бинарников в GitHub Releases](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/ArduinoManager.md) | — | — | не сделано |
| 18 | [CI/CD (Deploy) | CI/CD статического сайта (HTML + CSS + JS) на GitHub Pages](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_static_site_Deploy.md) | — | — | не сделано |
| 19 | [CI/CD (Deploy) | CI/CD на GitHub Pages](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_Deploy_GitHub_Pages.md) | — | — | не сделано |

## Примечание
- Для заданий, где нужен реальный Actions run, используются отдельные публичные репозитории `antafre/cicd-*` / `my-first-cicd`.
