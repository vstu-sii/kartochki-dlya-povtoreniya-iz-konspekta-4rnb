# Протокол воспроизведения метрик AI

## Зафиксированная версия и окружение

- Чужой репозиторий: `vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e`.
- Проверенный тег: `lab6-quality-demo-2026-11-26-r1`.
- SHA тега: `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`.
- Snapshot runtime-зависимости: `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`; runtime внутри отчёта — `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.
- Локальное окружение рецензента: Windows PowerShell, Python 3.11, зависимости из `tests/evals/requirements.lock`. Авторский CI использует Python 3.13; отличие зафиксировано и не скрывается.
- Новых вызовов внешних моделей не было: replay проверяет код и опубликованные immutable-генерации.

Точная команда сохранена в [`reproduce-evals.ps1`](reproduce-evals.ps1). Основной запуск:

```powershell
git clone https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e.git peer
Set-Location peer
git checkout --detach lab6-quality-demo-2026-11-26-r1
py -3.11 -m venv .venv
.\.venv\Scripts\python -m pip install -r tests/evals/requirements.lock
git clone --no-checkout https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e.git .lab6-runtime
git -C .lab6-runtime checkout --detach 8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c
.\.venv\Scripts\python tests/evals/lab6.py --require-tag lab6-quality-demo-2026-11-26-r1 --output ..\review-technical
.\.venv\Scripts\python tests/evals/lab6.py --require-tag lab6-quality-demo-2026-11-26-r1 --require-targets --output ..\review-strict
```

Первый запуск завершился успешно и воспроизвёл отчёт. Строгий запуск ожидаемо завершился с кодом 1: текущие `32/38` по mode не достигают цели 90%. Это результат проверки, а не ошибка команды запуска.

## Выполнено

Повторён авторский LAB06 runner на точном теге с опубликованной зависимостью LAB05. JSON полного результата включён прямо в AI-пакет: [`evidence/peer-evals/full-quality/report.json`](evidence/peer-evals/full-quality/report.json). Машинная сверка [`evidence/metrics-comparison.json`](evidence/metrics-comparison.json) содержит объявленные и воспроизведённые значения. Все восемь сравнений совпали.

| Метрика | Авторский отчёт | Наш прогон | Разница |
|---|---:|---:|---:|
| Размер полного набора | 38 | 38 | 0 |
| Mode accuracy | 32/38 | 32/38 | 0 |
| Category accuracy | 36/38 | 36/38 | 0 |
| Category macro-F1 | 0,9320707071 | 0,9320707071 | 0 |
| Schema | 38/38 | 38/38 | 0 |
| Exact citations | 38/38 | 38/38 | 0 |
| False answer | 0/28 | 0/28 | 0 |
| Automatic | 20/38 | 20/38 | 0 |

## Поиск отдельно

Запущен `ml/experiments/retrieval.py` из выбранного тега, выход перенаправлен во внешнюю папку, исходники сохранены. Получено 28 случаев, 8 с эталонным источником, mean recall@3 = 0,875 и 13 случаев с выдачей при пустом gold. Числа совпали с опубликованным retrieval-report. Это reference BM25 из исторического эксперимента, метрика deployed retriever отдельно не воспроизведена. Наличие выдачи на отрицательном запросе само по себе не означает ложный ответ модели. Сырые строки находятся в `evidence/retrieval/retrieval-report.json`.

## Расхождения и значимость

| Уровень | Место и пример | Предложение |
|---|---|---|
| Блокирующее для целевого качества | `full-quality/report.json/target_violations`, mode 84,21% при 90% | Полный повтор после исправления шести случаев |
| Существенное | `docs/demo/metrics.json/selected_live`, n=19 против full n=38 | Сохранить отдельный знаменатель и провести новый full live |
| Мелочи | Исторические JSON-отчёты лежат в разных публикациях | Общий индекс immutable SHA и команд |

Живые latency и стоимость повторным вызовом провайдера не измерялись, ключей рецензенту не передавали. Выполненный replay подтвердил опубликованные вычисления и поведение кода на фиксированных генерациях. Утверждения о новой live-точности из него не делаются. Для независимого live-вывода нужен новый полный прогон провайдера на тех же 38 кейсах, с отдельным usage/latency-артефактом.

Источники — [tests/evals/lab6.py](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/tests/evals/lab6.py), [ml/experiments/retrieval.py](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/ml/experiments/retrieval.py), [docs/demo/metrics.json](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/docs/demo/metrics.json).
