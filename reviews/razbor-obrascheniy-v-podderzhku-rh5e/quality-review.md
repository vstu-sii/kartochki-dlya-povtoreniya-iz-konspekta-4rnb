# Рецензия практик качества

Проверка 29.11.2026. Команда `razbor-obrascheniy-v-podderzhku-rh5e`, тег `lab6-quality-demo-2026-11-26-r1`, SHA `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`. Зависимость evals `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`, runtime `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.

## Что сделано удачно

Тег и контрольные суммы проверяются до evals. Техническая готовность и достижение целевых метрик разведены в два jobs. В строгом запуске реальный ненулевой exit отражает недостигнутый порог. Сырые ответы и отдельный selected follow-up сохранены. Эти практики переносим в следующий проект.

## Замечания

| Значимость | Место | Пример и последствие | Предложение |
|---|---|---|---|
| Блокирующее для полного quality sign-off | `.github/workflows/quality-lab6.yml/full-quality-targets` | Независимый строгий прогон красный из-за 32/38 | Исправить режимы, повторить все 38, сохранить failed и успешный отчёты |
| Существенное | `docs/demo/metrics.json/history` | 5 путей `source` не существуют в tag checkout | Добавить файлы или immutable ссылки на опубликованные данные |
| Существенное | `docs/quality/golden-dataset/README.md` | Авторская синтетическая разметка, подтверждение независимого holdout отсутствует | Проверка вторым разметчиком с протоколом разногласий |
| Мелочи | `README.md` | Стартовая страница описывает старые лабораторные | Навигация по актуальной версии и данным |

Применяемая альтернатива — один manifest результатов с SHA исходников, наборов и командами. Цена составляет поддержку manifest и проверку ссылок при каждом релизе. Порог 90% оставляем явным, сравнительные числа из новых живых вызовов и replay публикуем отдельными строками.

Источники — [.github/workflows/quality-lab6.yml](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/.github/workflows/quality-lab6.yml), [docs/quality/golden-dataset/README.md](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/docs/quality/golden-dataset/README.md).
