# Lab7 — ai

- [reviews/razbor-obrascheniy-v-podderzhku-rh5e/metrics-check.md](../reviews/razbor-obrascheniy-v-podderzhku-rh5e/metrics-check.md)
- [reviews/razbor-obrascheniy-v-podderzhku-rh5e/ai-review.md](../reviews/razbor-obrascheniy-v-podderzhku-rh5e/ai-review.md)

Общая база e2c808e6a8a032c198020c8e825f3a4f7654711a. Подготовлено 29.11.2026; ролевая ветка опубликована на GitHub. Статус публикации уточнён 01.12.2026. Детальные ограничения и выполненные проверки указаны в каждом документе.

AI-пакет самодостаточен: точная команда находится в `reviews/razbor-obrascheniy-v-podderzhku-rh5e/reproduce-evals.ps1`, а полный replay-отчёт — в `reviews/razbor-obrascheniy-v-podderzhku-rh5e/evidence/peer-evals/full-quality/report.json`.

Дополнение Delivery 01.12: новый полный peer runtime опубликован на lab5-delivery-submission-2026-11-30-r2 (87129a0) и поднят в Actions 46700759086. Числа AI/Quality выше относятся к прежнему явно указанному Quality-тегу c0d8e44 и не подменяются результатами новой версии. Общая актуальная сводка — docs/lab7-delivery-status.md в объединённой ветке.

Контрольные суммы evidence уточнены 01.12 по байтам файлов, сохранённым в Git (LF). Исходные результаты не изменены; перевод строк в Windows не должен подменять проверяемые байты.

Дополнение 02.12.2026 к замечанию при проверке PR №26: ai-review.md содержит отдельный разбор состава system/user, промптов Mistral и Sol, контракта propose_card/assessment, программных проверок и ограничений. Исходники закреплены SHA и строками; новые live-результаты не заявляются.
