# Basics Database Design — решения

Практические задания из `rurewa/imfua/content/Courses/Basics_database_design`.

## Навигация
- [⬅️ К корню репозитория](../README.md)

## Что есть в каждой папке
- `run.sh` — воспроизводимый запуск (Docker + MySQL + SQL)
- `execution.log` — фактический вывод выполнения
- `dump.sql` / `dump_before.sql` / `dump_after.sql` — дампы (где требуется)
- `my_actions.log` — хвост general log MySQL (действия)

## Практики

| Практика | Папка | Run | Лог | Дамп |
|---|---|---|---|---|
| Aliases | [Aliases](./Aliases/) | [run.sh](./Aliases/run.sh) | [execution.log](./Aliases/execution.log) | [dump](./Aliases/dump.sql) |
| Begin_MySQL_1 | [Begin_MySQL_1](./Begin_MySQL_1/) | — | [execution.log](./Begin_MySQL_1/execution.log) | [dump](./Begin_MySQL_1/dump.sql) |
| Begin_MySQL_2 | [Begin_MySQL_2](./Begin_MySQL_2/) | [run.sh](./Begin_MySQL_2/run.sh) | [execution.log](./Begin_MySQL_2/execution.log) | [dump](./Begin_MySQL_2/dump.sql) |
| FULLTEXT | [FULLTEXT](./FULLTEXT/) | [run.sh](./FULLTEXT/run.sh) | [execution.log](./FULLTEXT/execution.log) | [dump](./FULLTEXT/dump.sql) |
| Index | [Index](./Index/) | [run.sh](./Index/run.sh) | [execution.log](./Index/execution.log) | [dump](./Index/dump.sql) |
| Index_JOIN | [Index_JOIN](./Index_JOIN/) | [run.sh](./Index_JOIN/run.sh) | [execution.log](./Index_JOIN/execution.log) | [dump](./Index_JOIN/dump.sql) |
| Lesson_1 | [Lesson_1](./Lesson_1/) | [run.sh](./Lesson_1/run.sh) | [execution.log](./Lesson_1/execution.log) | [dump](./Lesson_1/dump.sql) |
| Normalization_1 | [Normalization_1](./Normalization_1/) | [run.sh](./Normalization_1/run.sh) | [execution.log](./Normalization_1/execution.log) | [dump](./Normalization_1/dump.sql) |
| Normalization_2 | [Normalization_2](./Normalization_2/) | [run.sh](./Normalization_2/run.sh) | [execution.log](./Normalization_2/execution.log) | [dump](./Normalization_2/dump_before.sql) |
| Normalization_3 | [Normalization_3](./Normalization_3/) | [run.sh](./Normalization_3/run.sh) | [execution.log](./Normalization_3/execution.log) | [dump](./Normalization_3/dump.sql) |
| Normalization_4 | [Normalization_4](./Normalization_4/) | [run.sh](./Normalization_4/run.sh) | [execution.log](./Normalization_4/execution.log) | [dump](./Normalization_4/dump.sql) |
| Normalization_5 | [Normalization_5](./Normalization_5/) | [run.sh](./Normalization_5/run.sh) | [execution.log](./Normalization_5/execution.log) | [dump](./Normalization_5/dump.sql) |
| ORDER_BY_GROUP_BY | [ORDER_BY_GROUP_BY](./ORDER_BY_GROUP_BY/) | [run.sh](./ORDER_BY_GROUP_BY/run.sh) | [execution.log](./ORDER_BY_GROUP_BY/execution.log) | [dump](./ORDER_BY_GROUP_BY/dump.sql) |
| Products | [Products](./Products/) | [run.sh](./Products/run.sh) | [execution.log](./Products/execution.log) | [dump](./Products/dump.sql) |
| VIEW_MySQL | [VIEW_MySQL](./VIEW_MySQL/) | [run.sh](./VIEW_MySQL/run.sh) | [execution.log](./VIEW_MySQL/execution.log) | [dump](./VIEW_MySQL/dump.sql) |

## Примечание
- Все задания выполнялись в Docker-контейнере `mysql:8.0` (headless WSL).
