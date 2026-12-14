; Keep the tail-call convention of the brake handlers and the original
; JSR convention for the character animations. Evaluate view on every hit.
brake_p1:
 move.b #$0f,d0
 bra.s local_p1
brake_p2:
 move.b #$0f,d0
 bra.s local_p2
camera_p1:
 move.b #$18,d0
 bra.s local_p1
camera_p2:
 move.b #$18,d0
 bra.s local_p2
police_p1:
 move.b #$17,d0
 bra.s local_p1
police_p2:
 move.b #$17,d0
 bra.s local_p2
; The repeating course effect is created by a road script. Its timer
; continues even off camera. Remember which road spawned it.
course_sound_init:
 move.l #$114a,(a0)
 move.b $b4(a5),8(a0)
 jmp $1142.w
course_sound_tick:
 move.b #$1a,d0
 tst.b 8(a5)
 bne.s local_p2
local_p1:
 cmpi.b #1,$ff827f
 beq.s .mute
 jmp $470.w
.mute:
 rts
local_p2:
 tst.b $ff827f
 beq.s .mute
 jmp $470.w
.mute:
 rts
