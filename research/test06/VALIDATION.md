# TEST06 validation and limits

- Four Y/Z combinations × both cameras × three TEST05 scenes: road rows, horizontal scroll and HUD unchanged by background toggles.
- 600-video-frame steering comparison: 150 main-loop updates in each of modes 0, 1, 2 and 3. This controlled sample does not establish hardware-wide identical performance.
- 48 mixed camera/background/pause transitions passed. Existing 24-toggle HUD regression passed.
- Car SAT now transfers with corresponding graphics at native stage 4. Eight consecutive steering frames visually inspected against the broken TEST05 sequence.
- Overhead signs: 9-bit Y normalization removes the high bit left by native LSR; inspected the supplied gs3 sequence. Other overhead object definitions have not all been enumerated.
- VBlank stage 4 <=35.96 NTSC scanlines in the measured steering trace, vs 38 available. No physical hardware test and no exhaustive worst-case guarantee.
- Native finish gs4, car 7, both backgrounds unscaled: win completed at 1117 frames, loss at 669. Not a new exhaustive audit of every ending.
- SRAM: two CRC-valid slots, newest generation selection, cold-load restoration, fallback after latest-slot corruption, default initialization after both invalid, reset then cold load.
- Actual X at the three-item menu reset names/times/unlocks without changing current music command.
- Actual two-pad musical-button input unlocked command 1D and wrote SRAM; other P2 controls did not change player mode. Native AI may itself populate P2 input RAM, so final RAM input bytes are not interpreted as physical pad events.
- Native name-commit routine persisted ABC plus its time in the selected route record.
- Cross-core GST imports are not cycle-exact. They rebind the modified HINT and resume the main loop; SRAM tests used a donor state from TEST06 or a true fresh core boot. A TEST05 native core donor would restore its old cartridge memory map and invalidate SRAM testing.
- Portable assembler build, independent IPS reconstruction, manifest build and ROM checksum are checked during packaging.

Discarded early scroll preparation at stage 8: the native road buffers can still change before stage 4. Final build reads current native VS directly and expands HScroll at stage 4; no asynchronous flat-scroll buffer remains.
