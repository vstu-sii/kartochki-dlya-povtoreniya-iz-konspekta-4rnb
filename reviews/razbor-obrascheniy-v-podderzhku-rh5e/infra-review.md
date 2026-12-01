# Рецензия инфраструктуры

Проверка 29.11.2026. Команда `razbor-obrascheniy-v-podderzhku-rh5e`, тег `lab6-quality-demo-2026-11-26-r1`, SHA `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`. Зависимость evals `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`, runtime `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.

## Сильные стороны

Compose LAB02 разделяет frontend, application и сети хранения, PostgreSQL имеет проверки готовности и постоянные volumes. Учебные порты привязаны к loopback. Runtime-зависимость использует сохранённую очередь, версию входа, lease и reservation. Метрики защищены кодом доступа. В публичной проверке /health содержит конкретный SHA 1a44f71.

## Замечания

| Значимость | Место и пример | Предложение и проверка |
|---|---|---|
| Блокирующее для воспроизводимого полного релиза | `README.md` и `compose.dev.yml` запускают заглушки LAB02 | Выпустить актуальный Compose/runtime bundle, проверить UI→API→worker→БД в чистом Docker |
| Существенное | `.github/workflows/ci.yml` собирает app/main.py LAB01, LAB06 получает отдельную зависимость | Добавить обязательный интеграционный запуск текущей production-архитектуры на релизном теге |
| Существенное | `tests/evals/runtime/backend/main.py` из snapshot | Отдельный локальный /health=200 не выявляет отсутствие frontend/index.html | Smoke для /, API с synthetic token и сохранения результата |
| Мелочи | README описывает разные годы и лабораторные в одном маршруте | Начать с индекса версий, закрепить стабильную команду |

Управляемые отказы провайдеров 5/5 и отсутствие внешней отправки подтверждены runner. Живые rate limits, нагрузка и восстановление контейнеров при падении на этой машине не проверены. Production GET /metrics без авторизации вернул 401, наличие Grafana-дашборда и его актуальность не подтверждены.

Альтернатива — единый release bundle и общий smoke. Цена — поддержка Dockerfile и fixture-данных, несколько минут CI и периодическое обновление образов. Учебные заглушки сохраняются отдельным профилем, чтобы не подменять актуальный runtime.

Источники — [compose.dev.yml](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/compose.dev.yml), [.github/workflows/ci.yml](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/.github/workflows/ci.yml), [.github/workflows/quality-lab6.yml](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/.github/workflows/quality-lab6.yml).


## Актуализация 01.12.2026

После исходной рецензии появился полный пакет lab5-delivery-submission-2026-11-30-r2 (87129a0). Независимый Docker build/up и UI/health smoke прошли; прежнее предложение выпустить bundle реализовано командой. Исходная таблица относится к Quality-тегу c0d8e44. Маршрут к новому пакету включён в README PR №24. Протокол — deploy-check.md, Actions 46700759086.
