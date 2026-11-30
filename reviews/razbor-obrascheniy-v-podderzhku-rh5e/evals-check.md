# Независимый прогон evals

Проверка 29.11.2026. Команда `razbor-obrascheniy-v-podderzhku-rh5e`, тег `lab6-quality-demo-2026-11-26-r1`, SHA `c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e`. Зависимость evals `8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c`, runtime `1a44f7186ef6cb97ed2e5888e9a94bc1a5cae13e`.

## Протокол

Исходный checkout выбран по тегу, исходники при прогоне сохранены чистыми. В отдельный Python 3.11 venv установлены точные версии из `tests/evals/requirements.lock`. Их CI использует Python 3.13, поэтому отличие интерпретатора зафиксировано. Скрипт `tests/evals/lab6.py` сам проверил SHA тега и контрольные суммы runtime. Команды находятся в `reproduce-evals.ps1`. Логи установки и обоих прогонов лежат в `evidence/`.

| Проверка | Результат |
|---|---|
| Обычный запуск на теге | EXIT 0, technical_preparation_passed=true |
| Строгий запуск --require-targets | EXIT 1 |
| Демо replay | 18/18 |
| Контролируемые атаки | 16/16 |
| Отказ провайдера | 5/5 |
| Регрессия grounding | 4/4 |
| Выбор режима | 32/38 = 84,21%, требование 90% |
| Категория | 36/38 = 94,74% |
| Category macro-F1 | 0,9320707071 |
| JSON schema и точные цитаты | 38/38 для каждого показателя |
| Ложный answer на отрицательных случаях | 0/28 |

Сравнение с опубликованным LAB05 `report.json` совпало по всем восьми проверенным полям. Отдельные новые генерации модели не выполнялись, `external_model_calls=0`. Отчёт измеряет исполнение приложения на сохранённых ответах. Живые p95 и стоимость текущей модели этим прогоном не измеряются.

## Значимость замечаний

| Уровень | Место и пример | Предложение и проверка |
|---|---|---|
| Блокирующее для заявления о достижении качества | `summary.json/target_violations`: 0,8421 < 0,9 | Исправить шесть ошибочных выборов режима и повторить frozen full suite. Порог сохранить |
| Существенное | `docs/demo/metrics.json/history[*].source`: все пять локальных ссылок отсутствуют в выбранном теге | Указать доступный snapshot или включить отчёты. Проверить существование каждой ссылки |
| Мелочи | README ведёт с LAB02, воспроизведение LAB06 описано в глубине `docs/demo/redteam-check.md` | Добавить краткий маршрут к тегу и командам в начало README |

## Качество данных

Основной LAB02-набор содержит 40 синтетических случаев и отдельные 150 негативных примеров, их знаменатели разделены. Актуальный full replay использует 38 случаев `legacy-q015`, выбранные 19 follow-up показаны отдельно. Шесть демо-кейсов повторены трижды. Для внешней оценки нужна новая независимая разметка и holdout, иначе selected follow-up будет оптимистичным. Удаление провальных прогонов ухудшило бы проверяемость.

Источники — [docs/quality/golden-dataset/README.md](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/docs/quality/golden-dataset/README.md), [tests/evals/lab6.py](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/tests/evals/lab6.py), [docs/demo/metrics.json](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/blob/c0d8e441bffdfc184f162d0fce6cb1ae0a3fe72e/docs/demo/metrics.json).

## Проверяемая сверка и выборочная проверка эталонов (30.11.2026)

Повторно сравнены восемь полей current_full_replay двух сохранённых отчётов: n, mode_accuracy, category_accuracy, category_macro_f1, schema_valid, exact_citations, false_answer_on_nonanswer, automatic. Все совпали, включая числители, знаменатели и per_class F1. [Машинная сверка](evidence/quality-metrics-comparison.json). Новый runtime-прогон при этой сверке не выполнялся.

Проверены исходные cases.jsonl и kb.jsonl на указанном релизном SHA:

| ID | Вход и эталон | Независимое заключение |
|---|---|---|
| UC01-01 | Где включить 2FA; answer/access, KB-2FA-v1 | Требуемый факт о настройках безопасности присутствует в approved-фрагменте; эталон обоснован |
| UC01-02 | Код восстановления 2FA; answer/access | БЗ явно говорит, что код хранит пользователь; эталон не разрешает выдачу чужого секрета |
| UC01-03 | Где администратору скачать счёт; answer/payment | БЗ подтверждает роль администратора и Биллинг → Документы; эталон обоснован |

Все три записи помечены draft_synthetic, review_status=pending. Это существенное ограничение независимости разметки: approved у статьи не означает независимую приёмку эталона. Нужен второй разметчик и журнал разногласий. Выборка из трёх примеров LAB02 не подтверждает корректность всех 38 эталонов legacy-q015 или всего набора.
