# Протокол развёртывания

Проверка 29.11.2026. Команда `razbor-obrascheniy-v-podderzhku-rh5e`, тег `lab6-quality-demo-2026-11-26-r1`, SHA `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`. Зависимость evals `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`, runtime `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.

## Окружение и версия

Windows, Python 3.11, отдельный свежий venv. Точный тег и SHA указаны выше. Docker CLI и `C:\Program Files\Docker\Docker\resources\bin\docker.exe` отсутствуют. Запуск `docker compose` на этой машине недоступен. На 29.11 полный контейнерный прогон на этой машине был недоступен. Проверка завершена на чистых GitHub Actions runners 01.12, см. актуальный раздел ниже.

## Шаги и затыки

| Шаг | Фактический результат | Место и действие |
|---|---|---|
| Clone и checkout тега | Успешно | Проверен SHA c0d8e44 |
| Следование README | README предлагает LAB02, десять health-заглушек | Нужен отдельный маршрут актуального приложения |
| Установка точного lock в свежий venv | Успешно | Лог установки находится у Quality |
| Поиск runtime | LAB06 требует отдельный LAB05 checkout | Зависимость 8f6d9bc получена, пути и SHA записаны |
| Подъём backend отдельным процессом uvicorn | /health 200 через 2,000 с после старта процесса | `evidence/peer-http.json`, это время старта уже установленного окружения |
| Открытие / локального snapshot | HTTP 500 | Отсутствует `tests/evals/runtime/frontend/index.html`, traceback в `peer-http-server.log` |
| Защита тикетов и метрик | 401 без кода | Локально и на публичном стенде |
| Публичный UI и health | 200 | Снимок `peer-production.png`, production revision 1a44f71 |

Общее время до полностью работающей системы по README не получено. Две секунды не включают clone, загрузку пакетов и не обозначают готовый UI. Snapshot опубликован как тестовая зависимость, поэтому HTTP 500 фиксируется как препятствие при попытке получить из него полный стенд, а не как воспроизведение production-дефекта.

## Значимость

| Уровень | Место и пример | Исправление |
|---|---|---|
| Блокирующее для запуска актуального проекта | README/Запуск ведёт к заглушкам | Явно разделить LAB02, eval snapshot и актуальный runtime |
| Существенное | snapshot backend/main.py index | health=200 при / =500, отсутствует UI | Опубликовать release bundle с frontend и общей командой запуска |
| Мелочи | Верхний заголовок README LAB02 | Актуальная инструкция теряется среди исторических | Индекс версий в начале README |

README-патч отправлен 01.12: [PR №24](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/pull/24). Ролевые ветки и тег опубликованы.

## Повторная контейнерная проверка 01.12.2026

[Успешный Actions run](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086), два независимых runner:

1. peer-readme: c0d8e44, точная команда README docker compose -f compose.dev.yml up --build -d --wait. UI localhost:18086 — 200; /health localhost:18085 — 200. Это LAB02-заглушки, не оценка модели.
2. peer-delivery-release: новый тег lab5-delivery-submission-2026-11-30-r2, SHA 87129a05077a14f66f802a329eee4cfd7d060056. verify-inputs.py прошёл. Корневой docker compose up --build -d --wait поднял полный package. UI и /health localhost:8000 — 200. Extractive baseline, без провайдерских ключей.

Артефакты lab7-peer-readme и lab7-peer-delivery-release содержат SHA, секунды стадии Compose (сборка + ожидание готовности, без clone), состояния сервисов, HTTP и полные журналы. Старый вывод об отсутствии полного runtime относится к ранее выбранному Quality snapshot; новая Delivery-публикация устраняет это препятствие. Ссылка на неё добавлена в README PR. Тестовый проект остановлен с удалением только его одноразовых volumes.
