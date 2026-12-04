# OutRunners Mega Drive mod

Рабочая ветка: **test**. Текущая тестовая версия: **TEST02**. Оригинальные и полные модифицированные ROM в репозитории не хранятся.

- [Описание TEST02, запуск, ограничения и проверки](releases/TEST02/README_RU.md)
- [IPS-патч TEST02](releases/TEST02/OutRunners_Fullscreen_TEST02.ips)
- Автономная сборка: `python releases/TEST02/build_rom.py /path/to/OutRunners_J.smd /path/to/output.bin`.
- Изменяемый генератор и 68000-код: [experiments/test02](experiments/test02). `python experiments/test02/build.py original.smd output.bin --vasm /path/to/vasmm68k_mot`.
- [Подробности изменений и карта новых обработчиков](experiments/test02/NOTES.md)
- [Список задач](TASKS_RU.md), [первичная карта адресов](research/NOTES.md).

TEST02 добавляет быстрый вход по C, подъём спрайта машины, чит в паузе, согласованные таблицы скроллинга, частичное исправление рамки и фильтрацию найденных звуков AI. Это всё ещё прототип проекции: полное устранение графических дефектов и дополнительная отрисовка дороги впереди.

`source/` сохраняет воспроизводимую основу TEST01; для текущей версии используйте releases/TEST02. `generate_local.py` — исторические рабочие генераторы с путями сессии, переносимый вход — `build.py`. `research/` содержит инструментирование эмулятора и тесты; GST-файлы пользователя и игровые ROM остаются локальными.
