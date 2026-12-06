# TEST07 validation

- Name-entry gs2: 6000-video-frame progression reaches name entry and returns to attract loop without the TEST06 exception. Native completed-name path writes ABC/time and persists them.
- SRAM: two CRC-valid slots, newest generation, cold load, corrupt-newest fallback, invalid defaults and reset pass. Format remains OR06/v1.
- Gs0: steering corruption reproduced at e.g. frame 208 in TEST06-derived build; completed-SAT descriptor snapshot removes the mismatch in the 240-frame comparison. Native split remains unchanged. This is not a proof against every possible SAT timing boundary.
- Backgrounds: six supplied scenes (0,2,4,6,7,8), two cameras, four scale combinations = 48 checks pass. Road values, HUD and HScroll unchanged; flattened background samples stay within each image's height.
- Performance, gs0 steering, 600 video frames: 151 game updates scaled; 137 rear-flat; 147 front-flat; 134 both-flat. Default mode is unchanged in cadence, but experimental flattening now costs up to roughly 11% in this scene. Not hardware cycle validation.
- All 9 cars x win/loss x fullscreen/native split = 36 native ending routines reached completion in their actual finish country. Outcomes are forced at native dispatch 0x1644, after driving to the finish, not in an arbitrary country position. Car initialization includes its current palette, normally supplied by race-start fade. Split capture asserts actual active view. These are comparison recordings of TEST07's two display modes, not 36 separate fresh original-ROM playthroughs.
- Gs4 police/car retreat and rival people/body relationship inspected; gs6 both camera endings inspected. Other per-car animation exceptions may remain; recordings are supplied for review.
- Original radio ABI checks: Original sends command B for pre-stage, Arcade sends leader country.
- Portable assembler build, patch reconstruction and header checksum are verified during packaging.
- Audio gs7/gs8 and rival background in gs8 are NOT marked fixed; see AUDIO_STATUS.md.
