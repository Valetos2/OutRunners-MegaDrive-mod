# OutRunners Mega Drive mod

Рабочая ветка: **test**. Текущая тестовая версия: **TEST03**. Оригинальные и полные модифицированные ROM в репозитории не хранятся.

- [Описание TEST03, запуск, ограничения и проверки](releases/TEST03/README_RU.md)
- [IPS-патч TEST03](releases/TEST03/OutRunners_Fullscreen_TEST03.ips)
- Автономная сборка: `python releases/TEST03/build_rom.py /path/to/OutRunners_J.smd /path/to/output.bin`.
- Изменяемый генератор и 68000-код: [experiments/test03](experiments/test03). `python experiments/test03/build.py original.smd output.bin --vasm /path/to/vasmm68k_mot`.
- [Подробности изменений и карта новых обработчиков](experiments/test03/NOTES.md)
- [Список задач](TASKS_RU.md), [первичная карта адресов](research/NOTES.md).

TEST03 исправляет воспроизведённые скачки фона и составные спрайты концовок, добавляет X/Y в паузе для превью победы/поражения и подавляет джингл чекпоинта соперника. Сглаживание геометрии дороги и камера соперника остаются в плане.

`source/` сохраняет воспроизводимую основу TEST01; для текущей версии используйте releases/TEST03. `generate_local.py` — исторические рабочие генераторы с путями сессии, переносимый вход — `build.py`. `research/` содержит инструментирование эмулятора и тесты; GST-файлы пользователя и игровые ROM остаются локальными.
