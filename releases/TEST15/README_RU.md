# OutRunners Fullscreen TEST15

Примените TEST14_to_TEST15.ips к стандартной TEST14 либо запустите прилагаемый сборщик.

```
python build_rom.py TEST14.bin OutRunners_Fullscreen_TEST15.bin
```

- Торможение на финише, сирена Bad Boy, звук камеры Smooth Operator и повторяющийся звук трассы учитывают выбранный вид. В разделённом режиме слышны оба участника.
- QR-код [атласа](https://valetos2.github.io/outrunners-atlas) появляется после SEGA с плавным изменением яркости. Start пропускает заставки.
- Адрес на экране набран заглавными буквами шрифта игры. При ручном вводе используйте https://valetos2.github.io/outrunners-atlas в нижнем регистре.

Для проверки всей заставки используйте холодный запуск. Формат SRAM сохранён. [Подробности и проверки](../../experiments/test15/NOTES.md)
