# GST visual regression importer

GST offsets verified against https://github.com/libretro/blastem/blob/master/gst.c (format reference only).

The local Genesis Plus GX instrumentation now exports retro_debug_gst. It imports 68000 registers, RAM, VRAM, VDP registers, CRAM and VSRAM. VRAM and palette data are written through the VDP with display disabled, rebuilding tile/sprite caches and avoiding rendering during bulk transfer. It is a visual/physics test adapter, NOT a complete GST converter: Z80, YM2612 and PSG state remain from a donor race state. Do not use it to certify sound correctness.

All six provided files loaded and ran 192 frames each in TEST01. Reproduced upper-road duplicates, background band, divergent horizon at fork and stepped road edges. Loader must run with the matching ROM; injected-code return addresses in old states make arbitrary new ROM state compatibility unsafe.

Files remain local, excluded from git. Tests expect upload/OutRunners_Fullscreen_TEST01.gs1 through gs6, work/race.state from play.py and the instrumented core.
