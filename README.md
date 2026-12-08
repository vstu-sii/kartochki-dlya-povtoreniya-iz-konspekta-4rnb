# Карточки для повторения из конспекта

Telegram-бот для подготовки к устному ответу. Загруженный PDF превращается в 5 или 10 карточек, ответы своими словами проходят разбор, наборы и прогресс сохраняются. Основной Telegram runtime находится в bot/, адаптер запуска — telegram_bot/app.py. Web API предыдущих лабораторных сохранён в backend/ и ml/.

## Версии

Итоговый пакет Lab7 опубликован в lab7-final-review; неизменяемый тег final указывает на a8021fcca932e54702bdd9e80db0dfdc879899af. Ролевые материалы находятся в lab7-product-review, lab7-ai-review, lab7-delivery-review и lab7-quality-review. Их общий runtime основан на e2c808e6a8a032c198020c8e825f3a4f7654711a. Статус фактических проверок находится в docs/lab7-delivery-status.md.

Рецензируемый проект и сырые результаты — reviews/razbor-obrascheniy-v-podderzhku-rh5e/. Пакет для галереи — docs/gallery-submission.md в опубликованной объединённой ветке lab7-final-review. Закрывающий отчёт — docs/quality/course-final.md.

## Поднять архив через год

Требуются Git и Docker Engine с Compose v2. Тег final опубликован на GitHub. Обновлённый архив документов и проверок выпускается новым тегом final-lab7-20261201-r2; старый final сохраняется. Команды ниже открывают обновлённый тег. На Windows выполните их из короткого пути без глубоких вложений, например `C:\work`.

```powershell
git clone https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb.git flashcards
Set-Location flashcards
git checkout --detach final-lab7-20261201-r2
Copy-Item .env.example .env
```

Первую техническую проверку выполните без токенов Telegram и провайдера. В .env задайте MODEL_PROVIDER=deterministic, очистите GEMINI_API_KEY и TELEGRAM_BOT_TOKEN. Это запускает локальный алгоритм Web API. Для реального Telegram-бота нужны ключ Gemini и токен BotFather.

```powershell
docker compose -f compose.yml up --build -d --wait
docker compose -f compose.yml ps
Invoke-RestMethod http://localhost:8080/api/health
```

Web UI находится на http://localhost:8080, OpenAPI — http://localhost:8080/api/docs. Остановить сервисы с сохранением данных можно командой docker compose down. Повторный up использует сохранённый postgres-data volume. Веб-сервис Render использует единый корневой Dockerfile, Compose запускает отдельный telegram-bot. Одновременно один Telegram-токен должен обслуживаться одним активным адаптером.

## Диагностика локального запуска

- Проверьте конфигурацию командой `docker compose -f compose.yml config --quiet`.
- После запуска проверьте все контейнеры через `docker compose -f compose.yml ps -a`. Сервисы с healthcheck должны быть `healthy`. У остальных проверьте, что они запущены и не перезапускаются.
- Если Loki на Windows сообщает `config does not exist`, проверьте файл `monitoring/loki/loki-config.yml`, затем выполните `docker compose -f compose.yml logs loki promtail`. Если существующий файл не читается из глубокой папки, повторите запуск из короткого пути.
- Если `/api/health` показывает `commit_sha=unknown`, сверяйте версию локального checkout командами `git rev-parse HEAD` и `git rev-parse 'final-lab7-20261201-r2^{commit}'`.
- Для первой проверки достаточно открыть UI и `/api/health` с моделью `deterministic`. Этот запуск подтверждает работоспособность локального контура. Доставку Telegram и живой Gemini проверяйте отдельно.

## Настройка Telegram

В .env заполните TELEGRAM_BOT_TOKEN и GEMINI_API_KEY. GEMINI_MODEL выбирает основную доступную ключу модель, GEMINI_FALLBACK_MODELS задаёт резервные через запятую. При общей квоте Google смена модели не создаёт новую квоту. На Render используйте PostgreSQL DATABASE_URL и секреты окружения. Локальный адаптер использует polling, Render регистрирует webhook. Исходные цитаты проверяются внутри генерации, пользователю Telegram они не показываются.

В меню доступны библиотека, повторение, PDF, прогресс и напоминания. Перед включением напоминаний пользователь указывает срок подготовки в днях, общий для его карточек, часовой пояс и удобный час. Кнопка «Следующая карточка» переводит дальше и планирует текущую через 10 минут. Напоминания требуют работающего процесса, бесплатный спящий сервис может задержать доставку.

## Проверки архива

```powershell
python -m venv .venv
.\.venv\Scripts\python -m pip install -r backend/requirements.txt -r telegram_bot/requirements.txt pytest==8.3.4 pytest-asyncio==0.25.0
.\.venv\Scripts\python -m pytest tests/aiogram -q -o asyncio_mode=auto
.\.venv\Scripts\python -m unittest discover -s tests -p 'test_*.py'
```

Полный legacy gate запускается командой python tests/evals/run_full_suite.py. Ему нужна история Git для security-before. Он измеряет предыдущий Web/API baseline, для нового aiogram Gemini adapter нужен отдельный live golden. scripts/lab7/check-compose.ps1 сохраняет протокол контейнерного smoke. Workflow .github/workflows/lab7-reproducibility.yml опубликован и запускает изолированные контейнерные проверки точного final SHA и двух версий рецензируемого проекта. Результаты и границы проверки — docs/lab7-delivery-status.md.

Публичный адрес — https://kartochki-dlya-povtoreniya-iz-konspekta.onrender.com/. Доступность на 29.11.2026 проверена в docs/lab7-delivery-status.md. Необходимы действующая БД и квоты модели. Зависимости Python зафиксированы, Docker base tags в старой конфигурации не закреплены digest, для побитового архива требуется отдельно сохранить образы и их digests.

Историческая инструкция сохранена в docs/archive/README-before-lab7.md. Результаты старых лабораторных относятся к названным там версиям.
