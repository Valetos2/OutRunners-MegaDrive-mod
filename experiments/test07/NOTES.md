# TEST07 experimental release

Original ROMs and savestates are excluded. Known open issues are listed in releases/TEST07/README_RU.md.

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
Controlled sound-command verification passed (see final checks below).

## Still pending
Background Y/Z bounds, ending coordinates and GIF comparisons, gs7/gs8
sound investigations, US Sonic spawn differences, final regression/release.
GST visual import currently does not restore Z80/YM state; do not treat
its audio as an original-vs-mod comparison.

## Background image bounds
Native track fields +90/+96 (A) and +A0/+A6 (B) hold image start/height.
The allocation is 72 rows, but gs4 has 40/40 and gs6 has 48/40.
Flattened sampling must clamp to the image end, not the allocation end.
VBlank caches the four end rows in FFC820..FFC827. Only lines >100 need
upper clamping; earlier lines shift upwards and cannot exceed the native
end. Road/HUD values are tagged separately and bypass this clamp.

## Ending actors and retreat
When the parked car is visible, the main ending actor retains its native
pixel offset from that unscaled car instead of multiplying the separation.
Departing cars interpolate between the native horizon (+88 track field)
and car anchor 96, mapped to the fullscreen horizon and anchor 202.
The former constant -16 lift no longer pulls distant cars above the road.
Gs4 P1 police ending and P2 driver/passenger now have coherent placement.
All nine cars' win/loss routines complete in full/split capture (36 runs).
GIF current palette initialization and actual split view were checked before delivery.

## Additional checks
Original radio controlled ABI test: mode 0 country 16 -> command 16;
mode 4 country 0 or 16 -> command 11. SRAM cold-load, latest slot,
CRC fallback, invalid defaults, reset and native name commit pass.
