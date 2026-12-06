# Audio / gs8: unresolved observations

GST importer now restores Z80 RAM/registers/bank and public YM/PSG registers, based on https://github.com/lutris/gens/blob/master/doc/genecyst_save_file_format.txt . It does not reconstruct internal FM envelope/phase, which the legacy register format does not encode. Therefore imported audio is not a cycle-exact Kega playback and cannot certify a short FM artifact absent further native-boot reproduction.

Gs7 has two calls of command 0x32 from native sequencer return address 0x1D84 in the same frame in both ROMs. Mod: video frame 765; original: 573. The command appears in the native start sequence at 0x1EBA after a 0xEC-update delay (0x1EB4). Two same-frame calls do not explain by themselves two audible Go samples seconds apart. Slower game updates shift this event relative to real-time music. No command was suppressed without confirming which audible phrase it represents.

Gs8: command 0x27 (VR victory) starts at imported mod frame 586, native frame 409. Preceding sound calls include native engine command 0x10 and object command 0; native additionally has opponent sound activity. This is not sufficient to diagnose the user's FM corruption. No speculative sound patch was applied.

The gs8 split-screen visual comparison and scroll log are retained. The alleged rival background jump has not been confidently isolated; initial imported buffer inconsistencies and different elapsed race progress must not be reported as a native bug. This remains open.
