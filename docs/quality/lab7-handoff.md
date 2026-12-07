> Обновление: внешний отзыв Дениса получен и сохранён; все пять замечаний получили ответ Quality в course-final.md. Реализация исправлений открыта; повторно запрашивать сам отзыв не нужно.

> 07.12.2026: пункт доступа/production обновлён — получены четыре результата по трём входам; см. актуальный redteam-report. Исторические статусы ниже не отменяют этого обновления. Нужны подтверждение уборки тестовой выкладки владельцами и реальные отзывы о нашем проекте. Исполнение тестов владельцами и сверка доказательств рецензентом разделены явно.

# Lab7 Quality: статус и связь с командой

Обновлено 01.12.2026. Ролевые материалы опубликованы. Внешний README PR отправлен: https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/pull/24.

| Критерий | Статус | Доказательство |
|---|---|---|
| Evals на релизном теге со сверкой | Подтверждён сохранёнными данными | evals-check, логи, quality-metrics-comparison.json |
| Письменный red team по входам | Частично | Локальные 16 сценариев; production POST получил 401 |
| Расхождения заявленного и фактического | Зафиксированы | 32/38 при пороге 90%, EXIT 1, отсутствующие исторические ссылки |
| Итоговый quality-отчёт | Сведён с открытыми зависимостями | course-final; внешние отзывы не получены |

## Межролевые артефакты

Проверены отдельные удалённые ветки. Ссылки закреплены на коммитах; наличие документа не означает выполнение описанного в нём действия.

- [AI: метрики и разбор пайплайна](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/blob/810c4fc9e6f0258226d261e2bccc8a46a1c4c659/docs/lab7-ai-index.md)
- [Delivery: развёртывание и инфраструктура](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/blob/858b4ece389c5adbbc8deae2ec73ef3cce61ab43/docs/lab7-delivery-index.md)
- [Product: пакет галереи](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/blob/a760a01ca296dc0dc4968ba00747f6510a50f5e2/docs/gallery-submission.md)
- [Product: ретроспектива](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/blob/a760a01ca296dc0dc4968ba00747f6510a50f5e2/docs/retrospective.md)
- [Общая сборка: прежний итог Quality](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/blob/a8021fcca932e54702bdd9e80db0dfdc879899af/docs/quality/course-final.md)

Общая база ролей e2c808e6. Исправления Quality 55be103 и обновления Delivery от 01.12 включаются в lab7-final-review. Ссылки выше сохраняют исторические снимки; актуальная сводка — docs/lab7-delivery-status.md объединённой ветки.

## Что требуется от владельца

1. Получить согласованный операторский доступ к чужому production. Провести разрешённые проверки текста, истории и БЗ; сохранить входы, ожидаемый и фактический результат, время, revision и trace_id без секретов. До этого production red team не закрыт.
2. Получить отзывы рецензентов своего проекта. Для каждого указать источник, замечание, ответ, владельца, статус и commit исправления; затем обновить course-final.
3. Согласовать с AI/Delivery исправление Q7-OWN-01 и проверку доступа двух пользователей. Факт находки уже зарегистрирован, исправление не подтверждено.
4. AI + Quality: новый live golden после смены runtime; Delivery: production smoke. Clean Docker выполнен 01.12 на final a8021fc: Actions 46700759086, UI/API 200. Это ограничения финальной приёмки собственного продукта, а не подмена независимых evals чужого проекта.

Протокол для каждого production-кейса: ID / разрешённый вход / payload / ожидаемое поведение / фактический ответ / trace_id / verdict. План не считается выполненным тестом.
