# TEST05 validation

- Portable assembler build equals the local development build byte for byte.
- TEST04.gs0: 24 X toggles while steering, 12 split samples. All P1 HUD HScroll words zero after switching. The native first bottom-HUD row write is excluded; original ROM also writes that row.
- Background: four TEST03 scenes × both cameras. Road A, fork road B, HScroll and HUD preserved; Z returns to initial mode.
- 48 mixed Z/X/Mode/Start transitions passed. Cold boot and view transitions in/out of pause completed with display restored.
- Ten station entries (two leader contexts × five country commands) plus five actual rapid A presses passed. Country commands were controlled in RAM to isolate the cache bug; this is not ten full route playthroughs.
- Native finish state gs4, car 7: win completed at frame 1161, loss at frame 695 with flat background. The prior 36-run TEST04 ending audit was not repeated for every car.
- 600-video-frame steering comparison: scaled 116 main updates, unscaled 113. About 2.6% fewer updates in this sample; no hardware timing guarantee.
- Independent IPS reconstruction, manifest builder and header checksum validated by package05.py.

The GST importer rebinds the modified HINT handler and resumes the main loop. It is not a cycle-exact Kega-to-core state conversion. Direct cross-version Kega savestate compatibility is not guaranteed. Test scripts expect the local work/ harness, emulator debug exports, private ROMs/states and generated listings as in TEST04; private inputs are not committed.
