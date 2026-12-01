# Lab7 Delivery — фактический статус

Обновлено 01.12.2026. Все четыре ролевые ветки и объединённая lab7-final-review опубликованы на GitHub. Тег final опубликован и остаётся на a8021fcca932e54702bdd9e80db0dfdc879899af. Локальная подготовка 29.11 — история, а не текущий статус публикации.

| Критерий | Статус | Доказательство |
|---|---|---|
| README-фикс отправлен чужой команде | Выполнено | [PR №24](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/pull/24), только README, принятие зависит от команды |
| Чужой проект поднят по README | Выполнено | [Actions](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086): peer-readme — исходный compose.dev.yml (LAB02), peer-delivery-release — полный Compose опубликованного пакета; UI и health 200 |
| Затыки запротоколированы | Выполнено | deploy-check.md: отдельно исторические ограничения snapshot и новая проверка полного runtime |
| Финальный тег поднимается на чистой машине | Выполнено для offline Compose | [Actions](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086), own-final: точный SHA тега final, чистый Ubuntu runner, сборка, docker compose up --wait, UI 200, API health 200. Артефакт lab7-own-final |
| Python проверки | Выполнено | 75 unittest, 26 aiogram, восемь legacy gate; локальные логи сохранены |
| Production до конца семестра | Не подтверждено | Историческая проверка 29.11: /health ReadTimeout 55,531 с. Чистый Docker не является проверкой публичного Telegram |

## Версии и границы

- Свой final: a8021fcca932e54702bdd9e80db0dfdc879899af.
- Peer README: lab6-quality-demo-2026-11-26-r1, c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e.
- Peer полный Delivery package: lab5-delivery-submission-2026-11-30-r2, 87129a05077a14f66f802a329eee4cfd7d060056.
- Контроллер прогона: lab7-delivery-review, 455278a1c26a4ebbe14c2e507d8fcb71ef93ff04. Jobs выполняются на трёх отдельных GitHub Actions runners. Проверенные SHA сохранены в sha.txt, команды — в workflow, ответы — http.json, сервисы и журналы — services.json/services.log.

На Windows Docker CLI отсутствует; это ограничение обойдено фактическим запуском на чистом Linux runner. У своего проекта MODEL_PROVIDER=deterministic, секреты пустые; у чужого — extractive baseline и LAB02-заглушки. Работа live Gemini, доставка Telegram и качество ответов этим запуском не измеряются. Старый final не перемещался.

Все role-ветки имеют общий runtime e2c808e6a8a032c198020c8e825f3a4f7654711a; ролевые документы объединяются в lab7-final-review. Исторические исходные отчёты и неудачные попытки сохранены.

## Завершённые локальные проверки

В новом Python 3.11 venv прошли 75 unittest, 26 aiogram-тестов и все восемь наборов legacy gate. Уникальное покрытие golden — 132/132. Первые полные unittest-прогоны дали пять ошибок Git fixture с сообщением missing config value GIT_CONFIG_VALUE_0. После изоляции временных GIT_CONFIG_* только в дочернем тестовом процессе полный прогон прошёл. Начальные ошибки сохранены для аудита. Сценарий повторения — scripts/lab7/run_python_checks.py в Quality-ветке или общей локальной сборке.

Отдельный HTTP-процесс на новой SQLite открыл /, /health и /openapi.json с 200, создал набор через /v1/ai/card-sets с 201 и повторно прочитал его с 200. Это offline Web/API режим deterministic. Живой Gemini и Telegram этим smoke не измеряются. На дату этих локальных проверок контейнерный прогон оставался открытым; он выполнен 01.12 в Actions выше.


Уточнение HTTP smoke. Первоначальный запрос рецензента к несуществующему /card-sets/<id> дал 404. Проверка повторена через поддерживаемый /sessions/<id> после создания сессии. После перезапуска процесса старый набор сохранился, /sessions вернул 201, чтение с X-User-ID вернуло 200, без заголовка — 401. Оба сырых прогона сохранены.

## Открытая находка Q7-OWN-01

В изолированном Web/API-контуре endpoint GET /v1/ai/card-sets/latest вернул последнюю синтетическую карточку без идентификации пользователя. backend/routers/ai.py, latest_card_set выбирает глобально последний набор. Это блокирующий риск для публикации Web API с приватными материалами. Предложение — обязательная проверка личности и владельца при чтении набора, создании и возобновлении сессии, регрессия доступа второго пользователя. На production чужие карточки не запрашивались. Telegram tg_* данные хранятся отдельно, этот smoke исследует legacy Web API. Находка зарегистрирована, исправление и повторная security-проверка остаются работой AI/Delivery/Quality.

## Сохранённые контейнерные протоколы

Копии артефактов и контрольные суммы: docs/evidence/lab7/docker-2026-12-01/. Сборка и ожидание готовности заняли 78 с для final, 24 с для чужих LAB02-заглушек, 36 с для полного Delivery package. Это три отдельных runner, время clone не включено. В health старых runtime revision/commit_sha не задан (unknown/local), поэтому версия подтверждается checkout и sha.txt прогона, а не полем health.

Обновлённые ролевые документы объединены в lab7-final-review и выпускаются отдельным тегом final-lab7-20261201. Исходный final a8021fc не перемещается. Его контейнерное доказательство выше относится именно к исходному тегу; проверка нового архива выполняется отдельно тем же workflow.

Повторный запуск нового архива final-lab7-20261201 (415c46c) также прошёл: https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46702395064 . После уточнения манифестов доказательств публикуется final-lab7-20261201-r2; ни один прежний тег не перемещается.

## Окончательный архив r2 — проверка завершена

Тег final-lab7-20261201-r2, полный SHA 2240d94d14f9c2091c7adea5f93aa0417f9582ab. [Успешный контейнерный прогон](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46703122165): все три job зелёные, без skipped. own-final собрал и поднял именно этот SHA на чистом runner; UI и API health — 200. Сырые логи, checkout SHA и JSON — docs/evidence/lab7/docker-2026-12-01/r2-own/. Это подтверждает запуск архива без внешних API, а не live Telegram/Gemini.
