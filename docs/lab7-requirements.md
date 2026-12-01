# Lab7 — сверка критериев

Обновлено 01.12.2026. Ролевые ветки, объединённая ветка и тег final опубликованы; текущие доказательства Delivery — docs/lab7-delivery-status.md.

| Роль | Критерий | Фактический статус |
|---|---|---|
| Delivery | PR с фиксом README отправлен | Отправлен [PR №24](https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/pull/24) |
| Delivery | Чужой проект поднят по README, затыки записаны | Два чистых контейнерных прогона успешны: исходный README и полный новый Delivery package, UI/health 200. [Actions](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086). Затыки snapshot сохранены с датой |
| Delivery | Финальный тег поднимается по README на чистой машине | Опубликованный final a8021fc собран и поднят на чистом runner, UI/API 200. [Actions](https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086), own-final |
| Product | Каждая ролевая рецензия разбита по значимости | Выполнено, таблицы во всех четырёх рецензиях |
| Product | Замечания с местом, примером и предложением | Выполнено, immutable исходники и сырые логи приложены |
| Product | Альтернативы с ценой | Выполнено, три продуктовых альтернативы и технические trade-off |
| AI | Чужой AI pipeline разобран | Выполнено, prompts, providers, reservation, deadline, error handling |
| AI | Чужие метрики воспроизведены | Выполнен tagged replay, 8 полей совпали. Отдельный BM25 recall@3 0,875 совпал |
| Quality | Чужие evals на теге сверены с отчётом | Выполнено, mode 32/38, category 36/38, строгий gate EXIT 1 |
| Quality | Red team по точкам входа письменно | На теге 16/16, public auth boundaries 401. Аутентифицированный production injection ожидает согласованного доступа |
| Quality | Расхождения зафиксированы | Выполнено, старый README, недостигнутый mode target, отсутствующие ссылки и границы snapshot |
| Product | Пакет галереи | Подготовлен, нужны действующая Telegram ссылка и новый снимок работающего production |
| Product | Ретроспектива команды | Текст и решения подготовлены по артефактам, подтверждение встречи участниками не получено |
| Quality | Закрывающий отчёт | Сведён с фактической динамикой и открытыми рисками, включая Q7-OWN-01 |

Неудачные проверки сохранены вместе с успешными. Старые модельные проценты не перенесены на новый aiogram runtime. Платные API-вызовы в проверках Lab7 не выполнялись. Внешний README PR №24 отправлен 01.12.2026.

Окончательный архив: final-lab7-20261201-r2 / 2240d94d14f9c2091c7adea5f93aa0417f9582ab. Чистый Docker-прогон именно этого SHA успешен: https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46703122165 . Три критерия Delivery подтверждены; ограничения остальных ролей в таблице не скрыты.
