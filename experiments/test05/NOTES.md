# TEST05 in progress

Split-view transition clears both 24-row HUD HScroll ranges left by fullscreen DMA. Native race DMA only refreshes 88 road rows per half. Native code also overwrites row 200 after DMA; this existing first-row behavior is excluded from the zero-HUD assertion. TEST04.gs0 steering plus 24 X toggles reproduces the stale top HUD table in TEST04 and clears it in TEST05.

Mega Radio selection at AFCE now sends the current leader's country music instead of generic command 0B, updates 81F4, and preserves D0 for the title lookup. Reproduction: 81EE=0A, country A996=0D, cache 81F4=0D; A previously produced playing command 0B, now 0D. Leader eligibility remains native.

Still in progress: background scaling experiment, regional comparison, final regression and release.
