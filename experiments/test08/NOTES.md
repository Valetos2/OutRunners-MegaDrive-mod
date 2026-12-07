# TEST08: menu/input/music fixes (2026-12-07)

- Intro skip tests Start edge (bit 7), not C (bit 5); native cleanup paths unchanged. Cold boot reaches menu via Start; LRLRBCA entered before opening menu still unlocks flag 0.
- 0x9BC8: bypass second-controller identification with MOVEQ #15,D3 / NOP. Native single-panel control settings now return with one Exit. No split-race rendering changes.
- 0x572BA: Original globe selection accepts Left/Right edges while moving or loading; changes native target B594 and direction B592, then runs native target setup 5738A. Skips defeated opponents through existing 573BC loop. No new RAM allocation, DMA or premature confirmation. Four rapid Right presses: targets 6 -> 7 -> 0 -> 1 -> 2; globe settles at destination 76, zero velocity.
- 0xAEAA: unlocked Jingle flag skips native forced-song branch. Before unlocking, secret reads physical second controller into four stack bytes, rather than AI-overwritten 8081. Native command 1D / SRAM hook still performs first unlock; subsequent races and resets retain sound-test availability but cannot force Jingle via that branch.

## Evidence and limits
Controlled native AE98 test with both RAM button bits held sends command 29 whether unlock flag is clear or set, even without physical P2. TEST08 sends 29 only with a physical P2 music press and a clear unlock flag. TEST07.gs1 itself is a main-menu save, so this is a confirmed code-path defect and controlled reproduction, not a cycle-exact reconstruction of the user's prior inputs.

Menu script: context 1 -> 4 -> 1, subroutine remains 7926. Screenshots visually checked. TEST08 portable source build matches development ROM byte-for-byte. Existing SRAM format remains OR06/v1.

The automated Arcade-start experiment entered demo/AI mode (81EF=3); it is NOT evidence of a complete human-driven race. Ending placement, remaining tile/timing corruption, gs8 FM noise and atlas remain open. Repeated Go deferred at user's request.
