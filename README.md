# OutRunners Fullscreen · Sega Mega Drive

**[Download IPS / Скачать IPS](https://raw.githubusercontent.com/Valetos2/OutRunners-MegaDrive-mod/main/OutRunners_Fullscreen_JP.ips)** · [Interactive atlas / Интерактивный атлас](https://valetos2.github.io/outrunners-atlas/) · [По-русски](#русская-версия)

Race full-screen against the computer in Arcade or Original. Hold Mode to watch your rival, or switch to the classic split screen. Two human players can still race together in Arcade.

### Changes since TEST15

The atlas QR now appears before SEGA. The update fixes a freeze before the results map, reduces single-line flicker, stabilizes the rival’s scenery and keeps the lower HUD clear of car shadows. Spectators follow the finish-line horizon. Checkpoint sounds follow the active camera. Demo races play both cars’ sounds.

## Installation

Apply the IPS once to a clean **Japanese OutRunners** ROM with an IPS patcher. Use a copy of your own raw, non-interleaved dump without a copier header. The US version and previously patched ROMs are incompatible. If you already have TEST18, you have the same game.

| Image | Bytes | CRC32 |
|---|---:|---|
| Japanese original | 2,097,152 | `E164A09F` |
| OutRunners Fullscreen | 2,759,844 | `17F37B53` |

Alternatively, download [apply_patch.py](apply_patch.py) and the IPS into the same folder. The script checks the input, patch and output hashes and writes a new file.

```sh
python apply_patch.py "OutRunners (Japan).bin" "OutRunners Fullscreen.bin"
```

## Controls

| When | Button | Action |
|---|---|---|
| Intro or atlas QR | Start | Skip to the main menu |
| Arcade car selection | Start on pad 2 | Join when prompted |
| Solo race | X | Toggle full-screen and split screen |
| Solo race | Hold Mode | Watch and hear the rival |
| Solo race | Y / Z | Toggle near / far scenery scaling independently |
| Race leader | Music Select (A by default) | Advance one station per press |
| Solo race, paused | Press A+B+C together, then release all three | Disable the timer and collisions for this race |
| Main menu | X when prompted | **Immediately erase saved records and unlocks** |

The extra buttons require a six-button pad. Two-player Arcade keeps both views and both players’ sounds. A course record saves the winner’s initials and time to SRAM. Back up your save before testing. Start from a cold boot, since emulator save states can retain code addresses from other builds.

## Русская версия

В Arcade и Original можно гоняться с компьютером на весь экран. Соперник продолжает ехать по своей трассе, выбирать развилки и соревноваться за финиш. В Arcade сохранилась игра вдвоём на разделённом экране.

### Что изменилось после TEST15

QR-код атласа теперь появляется перед SEGA. Исправлено зависание перед картой результатов, уменьшено мерцание отдельных строк, устранены рывки фона соперника и налезание тени на нижнюю панель. Расстановка зрителей на финише учитывает высоту горизонта. Звуки флажков зависят от выбранной камеры, а в демонстрации слышны обе машины.

### Установка

Примените [IPS-патч](https://raw.githubusercontent.com/Valetos2/OutRunners-MegaDrive-mod/main/OutRunners_Fullscreen_JP.ips) один раз к копии чистого японского ROM с CRC32 `E164A09F`. Нужен линейный образ размером 2 097 152 байта без заголовка копировального устройства. Американская версия и образы с ранее применёнными патчами не подходят. Используйте IPS-патчер или команда Python выше. Получится ROM с CRC32 `17F37B53`. Если уже играете в TEST18, обновление не требуется.

### Управление

| Где | Кнопка | Действие |
|---|---|---|
| Заставки и QR-код | Start | Перейти в главное меню |
| Выбор машины в Arcade | Start на втором геймпаде | Присоединиться по приглашению |
| Одиночная гонка | X | Переключаться между полным и разделённым экраном |
| Одиночная гонка | Удерживать Mode | Смотреть и слушать соперника |
| Одиночная гонка | Y / Z | Менять масштаб ближнего и дальнего фона по отдельности |
| Лидер гонки | Music Select, по умолчанию A | Переключать радиостанции каждым нажатием |
| Пауза в одиночной гонке | Зажать A+B+C вместе и отпустить все три | Отключить таймер и столкновения до конца гонки |
| Главное меню | X при появлении подсказки | **Сразу удалить рекорды и разблокировки** |

Для дополнительных кнопок нужен шестикнопочный геймпад. В игре вдвоём видны и слышны оба участника. Если победитель улучшил рекорд маршрута, игра сохраняет его имя и время в SRAM. Формат SRAM сохранён. Сделайте резервную копию перед удалением. После обновления запускайте игру с холодного старта. В старых состояниях эмулятора могут остаться адреса кода предыдущей версии.

### Проверка и известные особенности

Сборка прошла проверку в Genesis Plus GX и несколько прохождений на японской Mega Drive 1 VA1. На этой приставке в полноэкранном режиме на первом участке иногда мигает верхняя строка облака. У самого края дороги может появляться повторный фрагмент трассы, особенно на обочине напротив выбранного съезда. Этот эффект встречался и в оригинале.

### Testing and known issues

Tested in Genesis Plus GX and over several runs on a Japanese Mega Drive 1 VA1. On that console the top row of a cloud can flicker in full-screen mode on the opening stretch. Part of the road can repeat at the edge of the screen, especially when driving along the shoulder opposite the chosen exit. This also occurs in the original game.

## Source / Исходники

[TEST18 source](experiments/test18/) · [Проверки TEST18](experiments/test18/NOTES.md) · [Development history / История разработки](https://github.com/Valetos2/OutRunners-MegaDrive-mod/tree/test)

Build from the repository root with Python 3 and vasm (Motorola syntax). For installation with the IPS alone, no assembler is needed.

Для сборки из исходников запустите команду из корня репозитория с Python 3 и vasm. Для установки готового IPS ассемблер не нужен.

```sh
python -B experiments/test18/build.py "OutRunners (Japan).bin" "OutRunners Fullscreen.bin" --vasm vasmm68k_mot
```

No game ROM is included. Репозиторий не содержит образов игры.
