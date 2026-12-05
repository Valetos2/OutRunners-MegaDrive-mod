# TEST03 research

## Background scroll timing
TEST02.gs0 reproduced seven backward jumps (3–5 pixels) in 240 frames.
The stage-8 snapshot could precede completion of native scroll generation.
Copy after B4A0 at stage 4, immediately before upload; bank selection is inverted
because B598/B806 has already toggled 81F1. The identical 240-frame replay has
no backward jumps. Both HS and VS remain paired.

Skip unused P2 car graphics DMA at B54C, retaining its simulation. Expand
scroll rows with one source load and repeated register stores. Worst sampled
stage-4 time is 37.20 scanlines within the 38-line NTSC blanking interval;
this is a narrow margin, not an exhaustive hardware timing guarantee.

GST imports include VRAM, CRAM, VSRAM and VDP registers. Resume at the main
loop because pending VDP transfers are not imported. Audio uses a donor state.

## Car endings and six-button debug controls
The native post-braking transition at 153C installs the parked car in object
89C0's SECOND mapping (89E0). Blanket suppression of all secondary mappings
hid it. P1 ending actor code lives at 5B08E..5DC3D; P2 has a separate block.
Identify P1 ending actors by their function, not Y. Show both mappings and
translate both anchors by +96 pixels, preserving the original relative
positions and unscaled sprite artwork. Object 89C0 is included after P1 finish.
Coordinates 0..3 remain hidden sentinels. Ordinary road objects keep the
existing projection; physics and collision coordinates are not modified.

Extended pad polling follows the existing first TH cycle, checks both 0000
and 1111 identification phases, and masks interrupts only during the short
handshake. RAM 8278..827B = held, pressed, queued ending, detected 6B pad.
These bytes clear at race initialization. Paused X queues win, Y queues loss;
when both are pressed Y wins. Holding a key does not retrigger. On unpause,
the native finish initializer 139A is called for both drivers and native
coasting/braking/ending handlers continue. The debug target distance is set
to the current distance to avoid a long drive before the animation. This is
a car-ending preview at the CURRENT location, not a jump to a country's real
finish scenery. Existing endings are not restarted. Normal X/Y have no action.

Both three-button and six-button pad paths tested with native pause/unpause.
No queued ending on 3B; X/Y set flags 06/07 respectively only after unpause.
All 9 cars x win/loss were initiated in original and mod (36 runs), using
AB28 to initialize each car before native post-braking transition 153C. Every
run reached P1 ending-complete bit 3. Screenshots and actor mappings/positions
were compared. These isolated tests retain the donor country's background
and are not a full survey of country endings or every palette transition.
Mod wall-clock frame counts differ from original because of rendering cost;
frame sampling can catch partially updated objects, so pixel identity at the
same emulator frame number is not claimed.

## Checkpoint sound
Hook 1972 gates only the sound section by track-context field B4. P1 retains
command 28 (or special music command 1E); P2 skips to 199E. Time rewards,
route selection and checkpoint processing continue for both. Camera switching
is not in TEST03; this filter will need to use the viewed-driver selector when
that feature is implemented. An isolated command test confirms P1 28 and P2 00.

## Projection work deliberately left open
Current fullscreen mapping repeats source rows (200/88) via paired scroll
tables. Width is not an independent hardware horizontal-scale parameter:
road shape also depends on the selected graphic row/tile data. Averaging
scroll offsets alone would smooth lateral movement without interpolating
both road edges. A future renderer needs fixed-point interpolation of left
and right edges (or center/half-width), matching texture rows and object
projection. Arithmetic should run outside VBlank: sampled stage-4 use is
36.86–37.20 of 38 NTSC blanking lines. Nonlinear projection is a separate
visual/geometry change and must be applied consistently to road and objects.
