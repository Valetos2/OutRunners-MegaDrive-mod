# TEST03 research

## Background scroll timing
TEST02.gs0 reproduced seven backward jumps (3–5 pixels) in 240 frames.
The stage-8 snapshot could precede completion of native scroll generation.
Copy after B4A0 at stage 4, immediately before upload; bank selection is inverted
because B598/B806 has already toggled 81F1. The identical 240-frame replay has
no backward jumps. Both HS and VS remain paired.

Skip unused P2 car graphics DMA at B54C, retaining its simulation. Expand
scroll rows with one source load and repeated register stores. Worst sampled
stage-4 time is 37.20 scanlines within the 38-line NTSC blanking interval;
this is a narrow margin, not an exhaustive hardware timing guarantee.

GST imports include VRAM, CRAM, VSRAM and VDP registers. Resume at the main
loop because pending VDP transfers are not imported. Audio uses a donor state.
