# TEST07 work in progress

Not a release yet. Original ROMs and savestates are excluded.

## Name-entry crash
The TEST06 JSR at 0x60D2C occupied the native branch target 0x60D30.
The editor branches there from 0x60CF4 while editing. Move the hook to
0x60D22, replay the full name/time writes, and preserve 0x60D2C/0x60D30.
A 6000-video-frame run from TEST06.gs2 now returns to the attract loop;
TEST06 corrupted RAM and entered the exception loop near frame 2001.

## Car graphics / SAT mismatch
With expanded rendering, native SAT generation can finish after stage-4
VBlank. At frame 206 in gs0, new car graphics were uploaded while the SAT
still referred to the preceding steering frame. Cache all 24 car DMA
source descriptor bytes after SAT generation at 0xA32; fullscreen uploads
use that completed-SAT snapshot. Split view retains the native sources.
Snapshot occupies FFD900..FFD919, reclaimed native HINT space in fullscreen.
A mode transition invalidates it and rebuilds SAT. This removes visible
corruption in the 240-frame gs0 steering capture; broader testing pending.

## Original Mega Radio
Station B sends native command B (pre-stage) in Original mode; Arcade
still selects the current leader's country. Cache the country value in
81F4 in both modes to avoid immediately overriding the explicit selection.
Controlled sound-command verification pending.

## Still pending
Background Y/Z bounds, ending coordinates and GIF comparisons, gs7/gs8
sound investigations, US Sonic spawn differences, final regression/release.
GST visual import currently does not restore Z80/YM state; do not treat
its audio as an original-vs-mod comparison.
