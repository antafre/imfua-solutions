# Индексы в MySQL (EXPLAIN)

- [⬅️ Назад к Basics DB Design](../README.md) · [К корню репозитория](../README.md)


## Что сделано
- Проверены индексы `SHOW INDEX`, `EXPLAIN` до/после индекса по `order_date`.
- Показано, что `YEAR(order_date)` ломает использование индекса, и переписан запрос диапазоном.
- Добавлены составной/покрывающий индексы.

## Файлы
- `run.sh`, `execution.log`, `dump.sql`, `my_actions.log`, `my.cnf`.
