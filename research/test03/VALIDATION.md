# TEST03 validation

ROM SHA256: 939974c040778c8bfcf4cdc82a1fb05e912ea31dbc7b906b555b73f7b4f33083
Size: 2116988 bytes. Assembler/manifest/IPS outputs identical; 50 patch records.

Background: 240-frame TEST02.gs0 replay, seven backward movements in baseline, zero in TEST03.
Car endings: see RESULTS.md; all 36 original/mod runs reach completion.
6-button controls: queued X=win/Y=loss while paused; flags 06/07 after unpause.
3-button: neither extended key queues or triggers an ending.
ABC cheat: incomplete chords and chords outside pause do not activate.
Checkpoint: P1 normal sound 28 retained, P2 none; special P1 music 1E retained,
P2 preserves existing music command (sentinel 55).
Fresh boot and five intro-C timings, six imported TEST01 scenes completed without harness errors.

Scripts use local work/run.py and native donor states; see prior research harness.
GST imports rebind injected HINT/table addresses and resume the main loop, not an
arbitrary interrupted DMA. Donor audio is not a faithful GST audio import.
Original ROM and user savestates are intentionally not committed.
