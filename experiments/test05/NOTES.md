# TEST05 in progress

Split-view transition clears both 24-row HUD HScroll ranges left by fullscreen DMA. Native race DMA only refreshes 88 road rows per half. Native code also overwrites row 200 after DMA; this existing first-row behavior is excluded from the zero-HUD assertion. TEST04.gs0 steering plus 24 X toggles reproduces the stale top HUD table in TEST04 and clears it in TEST05.

Mega Radio selection at AFCE now sends the current leader's country music instead of generic command 0B, updates 81F4, and preserves D0 for the title lookup. Reproduction: 81EE=0A, country A996=0D, cache 81F4=0D; A previously produced playing command 0B, now 0D. Leader eligibility remains native.

Still in progress: background scaling experiment, regional comparison, final regression and release.

Z uses two states, as agreed: scaled background and centered 1:1 background. Plane A is kept unchanged. Plane B background rows 112..183 (P1) / 184..255 (P2) are transformed; road branch rows at 256+ and HUD are left unchanged. Edge background rows are extended outside the original 88-line window. Offset is 56px, centering 88 rows inside the 200-row playfield. Sprite size is unchanged.

RAM 8276 stores the toggle, reset at new race. D500/D700 store 200 background VScroll words per bank while fullscreen; native split HINT code overwrites that memory and it is rebuilt when returning fullscreen. Tables are prepared outside VBlank/HINT, using ROM lookups and reusing each native source-row index. Paused native bank selection differs because B806 does not toggle 81F1. Both tables are initialized before enabling the mode or changing camera, avoiding uninitialized first-frame reads. HINT write timing matches the scaled path.

Four TEST03 scenes × two cameras: tested preserved road A, road B on fork, horizontal scroll and HUD. 48 mixed Z/X/Mode/Start transitions passed. In one 600-video-frame steering test, scaled mode completed 116 main updates, unscaled 113 (about 2.6% fewer). This is an experimental visual mode with measurable extra CPU work; default scaled mode avoids preparing these tables. No claim of zero cost or exhaustive country coverage.
