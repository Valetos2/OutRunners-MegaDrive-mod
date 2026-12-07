# OutRunners Mega Drive mod

Рабочая ветка: **test**. Текущая тестовая версия: **TEST04**. Оригинальные и полные модифицированные ROM в репозитории не хранятся.

- [Описание TEST04, запуск, ограничения и проверки](releases/TEST04/README_RU.md)
- [IPS-патч TEST04](releases/TEST04/OutRunners_Fullscreen_TEST04.ips)
- Автономная сборка: `python releases/TEST04/build_rom.py /path/to/OutRunners_J.smd /path/to/output.bin`.
- Изменяемый генератор и 68000-код: [experiments/test04](experiments/test04). `python experiments/test04/build.py original.smd output.bin --vasm /path/to/vasmm68k_mot`.
- [Подробности изменений и карта новых обработчиков](experiments/test04/NOTES.md)
- [Список задач](TASKS_RU.md), [первичная карта адресов](research/NOTES.md).

TEST04 добавляет Mode для вида соперника со звуком, X для исходного разделённого рендера, немедленную смену музыки и исправления концовки на штатном финише. Подвисание объектов, боковые фрагменты дороги, интерполяция и SRAM остаются в плане.

`source/` сохраняет воспроизводимую основу TEST01; для текущей версии используйте releases/TEST04. `generate_local.py` — исторические рабочие генераторы с путями сессии, переносимый вход — `build.py`. `research/` содержит инструментирование эмулятора и тесты; GST-файлы пользователя и игровые ROM остаются локальными.

## TEST05

[Download/build instructions](releases/TEST05/README_RU.md): split HUD scroll fix, current-country Mega Radio selection and Z background-only scaling toggle. [JP/US comparison](research/test05/REGIONS_RU.md). [Validation and limitations](research/test05/VALIDATION.md).

## TEST06

[Instructions](releases/TEST06/README_RU.md): car sprite synchronization, overhead sign Y fix, independent Y/Z backgrounds and persistent SRAM. [Regional corrections](research/test06/REGIONS_RU.md), [validation](research/test06/VALIDATION.md).


## TEST07

[Download/build instructions](releases/TEST07/README_RU.md): name-entry crash, completed-SAT car graphics, background image bounds, ending anchors and Original radio. [Validation](research/test07/VALIDATION.md). Audio and gs8 rival background remain open.


## TEST08

[Build/download notes](releases/TEST08/README_RU.md): Start intro skip, single-panel controls, retargetable Original globe and Jingle secret separated from persisted sound-test unlock. [Rendering explanation and limits](research/test08/RENDERING_RU.md). Rendering unchanged from TEST07.
