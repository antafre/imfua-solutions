# Лабораторная №1 — нормализация (sales_unnormalized_2)

- [⬅️ Назад к Basics DB Design](../README.md) · [К корню репозитория](../README.md)


## Что сделано
- Создана БД `normalization_task` и ненормализованная таблица `sales_unnormalized_2`.
- Продемонстрированы аномалии обновления/удаления/вставки.
- Таблица нормализована до 3НФ: `customers`, `products`, `reports`, `report_items`.
- Данные перенесены через `INSERT ... SELECT`.
- Проверки: количество строк и сумма `price*quantity` совпадают до/после (3609000.00).

## Файлы
- `run.sh` — команды запуска/выполнения.
- `execution.log` — вывод выполнения.
- `dump.sql` — дамп БД после нормализации.
- `my_actions.log` — хвост general log (действия).
