# OutRunners Fullscreen · Sega Mega Drive

**[Download IPS / Скачать IPS](https://raw.githubusercontent.com/Valetos2/OutRunners-MegaDrive-mod/main/OutRunners_Fullscreen_JP.ips)** · [Interactive atlas / Интерактивный атлас](https://valetos2.github.io/outrunners-atlas/) · [По-русски](#русская-версия)

Race full-screen against the computer in Arcade or Original. Hold Mode to watch your rival, or switch to the classic split screen. Two human players can still race together in Arcade.

## Installation

Apply the IPS once to a clean **Japanese OutRunners** ROM with an IPS patcher. Use a copy of your own dump. The US version and previously patched ROMs are incompatible. If you already have TEST15, you have the same game.

| Image | Bytes | CRC32 |
|---|---:|---|
| Japanese original | 2,097,152 | `E164A09F` |
| OutRunners Fullscreen | 2,759,844 | `6B6E17B7` |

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

### Установка

Примените [IPS-патч](https://raw.githubusercontent.com/Valetos2/OutRunners-MegaDrive-mod/main/OutRunners_Fullscreen_JP.ips) один раз к копии чистого японского ROM с CRC32 `E164A09F`. Подойдёт любой IPS-патчер или команда Python выше. Получится ROM с CRC32 `6B6E17B7`. Если уже играете в TEST15, обновление не требуется.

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

Для дополнительных кнопок нужен шестикнопочный геймпад. В игре вдвоём видны и слышны оба участника. Если победитель улучшил рекорд маршрута, игра сохраняет его имя и время в SRAM. Запускайте игру с холодного старта и сделайте резервную копию SRAM перед проверкой удаления.

## Source / Исходники

[Build from the Japanese ROM / Сборка из японского ROM](experiments/test15/NOTES.md) · [Development history / История разработки](https://github.com/Valetos2/OutRunners-MegaDrive-mod/tree/test)

Verified in Genesis Plus GX. Hardware and CRT testing of this build is still pending. No game ROM is included.
