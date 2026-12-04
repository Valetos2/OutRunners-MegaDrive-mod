# TEST02 rendering checkpoint (not a released ROM)

- Expanded horizontal scroll and a snapshot of vertical scroll are now generated together after VBlank stage8 work, for the pending buffer only. The first prototype copied horizontal scroll early in main while reading live vertical tables later, allowing mixed generations. HINT reads frozen VS snapshots FFD100 / FFD300; expanded HS stays FFC900 / FFCD00.
- Both planes currently use the same source-row mapping (88 to200). This removes the hard-coded40-line flat-sky replacement and aligns sampling, but stretches the background. This is a temporary projection experiment, not final arcade geometry.
- Fresh boot/race verified. Sample VBlank endpoints: stageC14.90 lines, stage8 22.76, stage4 36.79 (38-line blank). In GST5 sampled frame, all200 rendered road lines matched both selected frozen scroll buffers.
- This does NOT establish all reported visual defects fixed. Fork horizon discrepancy and stretched/stepped edges still visible; GS1/GS6 require further isolation. Bridge fragmentation not fixed.
- Updated GST importer resumes at main loop34E / SPFF0080 rather than at an arbitrary mid-render instruction, because GST does not restore all pending VDP transaction state. For changed injected code, HINT/table pointers are rebound before running. It is scene reproduction, not cycle-exact original-state continuation. Sound state remains donor-only.

## C fast menu entry
Global input hook352 still polls P1 and runs original object dispatch. C during SEGA intro3A78 blanks display and resets objects/VRAM via existing game routines; it initializes common HUD text scripts60/8060 and starts the normal71E8 menu loader. FlagFF827C defers opening Arcade/Original/Options via7D06 until76B2 confirms assets loaded. C during loader730A schedules the same action; C during unselected attract menu opens it directly. No forced jumps into a half-loaded menu. Tested C at30,120,360,600,900 frames after reset; visually inspected early SEGA and late attract results. Selection screens after entering the mode menu keep normal C behavior.

## Pause cheat
RAMFF827D enables cheat, FF827E arms release; cleared by race initializerAAF6. Only a complete A+B+C chord in P1 pause arms it; all three must then be released. Partial release does not activate. Leaving pause disarms an incomplete chord. One-way activation until next race (not a toggle).

P1 timer decrement F3AA is bypassed while P2 timer continues. Checkpoints may still add time. Collision detection10AAC and special collision10B82 return only for P1; rival contactFA30 is skipped; P1 off-road/friction handlersF0B4/F0DE retain speed smoothing but skip speed penalties. Collision simulation for hidden AI against other objects remains enabled. Word address comparisons are required: LEA absolute-short produces FFFF8980, not00FF8980.

Test: paused -> full chord held (flag0) -> partial release (flag0) -> all released (flag1) -> unpause; drove3000 frames holding accelerate+right on the shoulder. P1 reached431km/h, collision flag remained0; countdown remained35 then75 after checkpoint. This tests a shoulder route, not every collision object/car/finish.

## Player sprite lift
Fixed the TEST01 P1 identification check: MOVEA.W sign-extends the object pointer, so CMPA.L #00FF8980 never matched. It now uses CMPA.W #8980. The sprite anchor is raised16 output pixels (TEST01's intended10-pixel adjustment had not executed). Only the Y value written into the SAT changes; object world coordinates, collision widths and physics routines are untouched. Fresh-boot race screenshot verified with full car above HUD. This is a chosen test offset, not a measured exact arcade match.

## P2 effects suppression
Known collision sound blocks10B22/10B48/10B6E/10B96/FB1E now check A3==FFFF8A00 and suppress only the command. Collision flags and animation continue. Sound440 filters P2 A2 context only for return PCsF106 (shoulder), EF12/EF32 (skid). Sound470 filters F238 (brake). P2-only passing-object command10C98 removed. Engine commands remain suppressed from TEST01.

Instrumented direct68K routine tests: seven P1 cases issued commands0C,13,130C,0C00,1000; corresponding P2 cases issued0. These validate the known command paths, not every possible shared environmental sound. GST sound context is deliberately not used as evidence; tests restore a native donor state and execute the isolated handlers.

## Bridge clipping (partial GS2 fix)
Object renderer1024E used the anchor's X in128..448 to cull the entire object before processing its component sprites. Wide bridge halves (definitions14AC5C/14AC8C) therefore vanished while some of their pieces still covered the viewport. These two types now bypass the whole-object X test and retain normal per-sprite clipping at994. Distance/behind-camera culling remains.

Disabling the emulator per-line sprite limit produced identical pixels in the sampled120-frame GS2 segment; it did not explain the missing portions in that segment. Inspection found discrete scale maps, with a center gap between some steps and no roof in the nearest map. A trial of repeating beam tiles was rejected because it displayed unsuitable graphics in the closest scale. No speculative beam graphics patch is included. Center gaps and scale-step jumping remain open.

## Fast-entry follow-up
Replaced the extra reset/clear path with the game's own intro-exit3AA2 ->3C9A ->3CAE path, with the waiting counter zeroed. The direct full-clear variant reached the mode list but lost parts of the common HUD initialization when invoked early. The native exit preserves required initialization and uses the existing fade/menu asset loader; pending FF827C still opens the mode list when loading finishes. Repeated early/late C tests show HUD initialization restored. This is a short transition plus actual loading, not an instantaneous jump during a VRAM transfer.

## Final TEST02 validation
Portable assembler build, standalone patch manifest and independent IPS application match SHA2567ed177f089b234b2a76902710ef0c992c0480bbaa5d02e7a4b5eb2214e752684 (2116562 bytes). Fresh Arcade/Original startup, five skip moments, six GST scene replays, negative chord tests,3000-frame cheat shoulder test and12000-frame normal automatic drive completed. Final sampled active VBlank endpoints: stageC<=15.00, stage8<=22.74, stage4<=36.77 scanlines (NTSC blank38). This sample is not a worst-case timing proof for all countries.

Road-texture first-row scan over42 GST samples: GS1 minimum19, GS2 20, GS3 3, GS4 30, GS5 30, GS6 7 native rows. Nonzero plane-A scroll alone is not proof of road geometry: some top rows refer to other plane content. No exhaustive claim about exceeding the top edge is made.
