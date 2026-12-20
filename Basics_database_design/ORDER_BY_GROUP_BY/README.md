# ORDER BY / GROUP BY — индексы (MySQL)

- [⬅️ Назад к Basics DB Design](../README.md) · [К корню репозитория](../README.md)


## Что сделано
- Продемонстрирован `Using filesort` для `ORDER BY` без индекса и исчезновение после `idx_sales_date`.
- Показано влияние направления сортировки и составного индекса.
- Продемонстрирована оптимизация `GROUP BY` индексами (в т.ч. покрывающий индекс).

## Файлы
- `run.sh`, `execution.log`, `dump.sql`, `my_actions.log`, `my.cnf`.
