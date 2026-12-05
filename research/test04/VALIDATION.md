# TEST04 final validation

ROM SHA256: 5c130fc32579b73189220c91b3556a076975cd5497f0692d717e8405589ed8a4
Size: 2134934 bytes. IPS: 58 records. Assembler, standalone manifest and independently
decoded IPS produce the same bytes; header checksum verified.

- Native finish state GS4: 9 cars x 2 outcomes x original/mod all reached completion.
- After final projection caching: 345 state snapshots produced identical SAT bytes;
  police-chase win replay completed again on the final build (1112 captured frames).
- 64 paused view transitions: P1/P2/split/restoration, race remained active, display
  and DMA were enabled afterwards. Three-button input did not trigger extended keys.
- Five music presses in 120 video frames advanced 1,2,3,4,5,6 while title display was
  active. A trailing driver remained ineligible.
- 90 SFX cases, 12 checkpoint cases, 6 engine cases passed for P1/P2/split modes.
- Sampled stage-4 VBlank: 36.73 NTSC lines, not a worst-case hardware guarantee.
- Fresh Arcade and Original startup, five intro-C timings, negative ABC-cheat checks.
- New GST scenes imported with VRAM/VDP state and rebound HINT pointers. Import is
  not cycle-exact and retains donor audio; native save states and source ROM are local.
- GS2 frozen limited/unlimited-sprite comparison differs by 871 restored pixels.

Open defects are explicitly listed in release README and TASKS_RU.md. Original split
restores rendering, not all original game behavior. No real-console verification.
