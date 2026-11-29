# Протокол воспроизведения метрик AI

Проверка 29.11.2026. Команда `razbor-obrascheniy-v-podderzhku-rh5e`, тег `lab6-quality-demo-2026-11-26-r1`, SHA `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`. Зависимость evals `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`, runtime `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.

## Выполнено

Повторён авторский LAB06 runner на точном теге с опубликованной зависимостью LAB05. JSON полного результата находится в Quality-пакете `evidence/peer-evals/full-quality/report.json`. В текущей AI-ветке собственная машинная сверка `evidence/metrics-comparison.json` содержит объявленное и воспроизведённое значения. Все восемь сравнений совпали.

| Метрика | Авторский отчёт | Наш прогон | Разница |
|---|---:|---:|---:|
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

Живые latency и стоимость повторным вызовом провайдера не измерялись, ключей рецензенту не передавали. Выполненный replay подтвердил опубликованные вычисления и поведение кода на фиксированных генерациях. Утверждения о новой live-точности из него не делаются.

Источники — [tests/evals/lab6.py](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/tests/evals/lab6.py), [ml/experiments/retrieval.py](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/ml/experiments/retrieval.py), [docs/demo/metrics.json](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/docs/demo/metrics.json).
