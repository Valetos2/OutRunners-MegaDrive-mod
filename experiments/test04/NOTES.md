# TEST04 implementation and findings

## Views and RAM ownership
827F: active view (0=P1, 1=P2, 2=native split). 827A: X toggle (0/2).
8278/79/7B: six-button held/edges/detected. 8277: transition awaiting VBlank.
8270/71: per-object ending flag/owner; 8272/74: cached projected anchors.
No direct references to 8270/72/74/76 were found in original executable region.

X toggles split/full; held Mode overrides with P2 and releases to the previous
selection. This works while paused and during race endings. Neither key
controls the second car. Race initialization resets to fullscreen P1.
The old artificial X/Y ending preview has been removed. Y has no new action.

change_view disables display/HINT while keeping DMA and VBlank enabled.
For split view it calls the native C00 decompressor with source 4FE4E and
output C800 (2380 bytes), preserving the decompressor's work registers in
810A..8121. This restores the original RAM HINT program, including both
palettes. The next stage-4 VBlank re-enables display after the upload.
Full views use regenerated HINT/table pointers and native source scroll data.
P2 reads source rows 112..223, adds the 112-line origin adjustment, selects
P2 palette slots, its HUD, objects and car graphics. B4E4/B508/B54C/B59C have
conditional dispatchers; split view uses the original SAT/car/scroll uploads.
No ROM memory is modified at runtime. Split view restores the native renderer,
not the entire unmodified game: control/music/cheat fixes remain.

HUD VSRAM optimization: original rows 88..111 have A=-row and constant B;
P2 rows 200..223 have A=-row and B=-176. Cache only the first HUD row and
synthesize the known differences in the unrolled HINT code. Road rows are
unchanged. This avoids copying 23 redundant longs in VBlank. Sampled stage-4
use is 36.73 NTSC lines (38 available); not an exhaustive hardware guarantee.

## Sprites and real finish
TEST03 classified many objects by Y and translated ending anchors by +96.
That could mix drivers, separate overlapping parked/driving car mappings,
and send shrinking cars toward the old horizon. TEST04 classifies fixed car
objects, P1/P2 ending function ranges, and world-object owner bit 0 at +32.
The shared rival-car object retains its coordinate classification.

Primary anchors now follow the selected view's road projection. Composite
secondary parts preserve their relative offset from the primary anchor;
standalone secondary maps get their own projection. Both car representations
receive the same lift. Hidden coordinates 0..3 stay hidden. Physics is unchanged.
Compute/cache projected anchors once per object instead of once per hardware
sprite. Exact SAT-byte equivalence was checked on 345 captured scene/ending
states before/after this optimization.

All 9 cars x win/loss were exercised from TEST03.gs4's REAL finish state in
original and mod. Car initialization AB28 changes the car assets, while the
native in-progress finish object, loaded country graphics and track remain.
Winner bit is controlled for the two outcomes. All 36 runs completed. This
is not 18 full playthroughs or a survey of all country endings. In the supplied
police-chase ending the duplicated parked car and lower-screen miniatures
are removed, and receding actors use the expanded road projection.

## Music and effects
Remove only native title-in-progress checks at AF72 and AF94. Keep selection
eligibility, configured music button, press edges, order, and title restart.
Five A presses in 120 video frames from an entitled player advance 1->2->3->4->5->6
while the title pointer is still active. A trailing player remains ineligible.
No Mega Radio Station hotkey is added.

Mode 0/1 routes both engine enable commands, discovered collision/skid/brake
and passing effects, and checkpoint commands to the viewed driver. Mode 2
restores both drivers' events. Additional gates cover F696 and F60E/F634/F662/
F6C0/F6FC, plus passing-object callers 10C5A/10C9C and object-owner caller 1041A.
90 isolated SFX cases, 12 checkpoint cases and 6 engine cases passed. This is
command routing, not a complete audit of every voice/country-ending effect;
a one-shot effect already playing at the moment of switching may finish.

## Open graphics findings
GS2 missing fragments: in a frozen scene, disabling Genesis Plus GX's sprite
limit restores 871 pixels. This confirms a per-scanline sprite rendering limit
contributes to the defect; it is not evidence that VRAM is full. The release
keeps hardware limits. Fixing it for a console requires reducing overlap or
changing composition/culling, not an emulator-only unlimited-sprites switch.

Floating scenery (GS1 / GS2 after driving) and the side-road fragment (GS3)
remain open. Native split view now permits comparison at the same game state.
Do not label these fixed just because a specific screenshot looks better.

Road edges: 122D2..1243A computes tile-column changes; 1243E..126xx updates
road tilemap rows. The display also selects graphic rows with VSRAM. There
is no identified scalar width parameter for an independent added display
line. Blind averaging of VSRAM addresses may cross texture/stripe banks;
averaging only HScroll does not interpolate both edges. A future experiment
needs actual edge/texture-row interpolation prepared outside VBlank, with
road/object projection kept consistent. No interpolation is shipped here.
