# Car-ending regression results

All 18 outcomes completed in both ROMs (36 runs).

Each car is initialized with native AB28, then enters native post-braking transition 153C.
The donor track is kept. This isolates car animations; it is not a country-finish scene test.
Captured emulator frame counts differ because rendering workload differs. Screenshots at equal frame numbers may show different animation phases.

| Car ID | Result | Original frames | TEST03 frames | Completed both |
|---|---|---:|---:|---|
| 0 | win | 408 | 473 | yes |
| 0 | loss | 498 | 577 | yes |
| 1 | win | 441 | 480 | yes |
| 1 | loss | 339 | 370 | yes |
| 2 | win | 507 | 577 | yes |
| 2 | loss | 507 | 573 | yes |
| 3 | win | 447 | 506 | yes |
| 3 | loss | 468 | 520 | yes |
| 4 | win | 330 | 384 | yes |
| 4 | loss | 807 | 928 | yes |
| 5 | win | 888 | 982 | yes |
| 5 | loss | 654 | 711 | yes |
| 6 | win | 435 | 481 | yes |
| 6 | loss | 405 | 443 | yes |
| 7 | win | 615 | 678 | yes |
| 7 | loss | 225 | 254 | yes |
| 8 | win | 399 | 436 | yes |
| 8 | loss | 342 | 370 | yes |

Composite P1 ending mappings are both visible and receive the same +96-pixel Y translation.
Original offscreen sentinels 0..3 stay offscreen. Car physics and original animation code are unchanged.
Remaining review: real country finishes, unusual sprite overlap, every palette transition and real hardware.
