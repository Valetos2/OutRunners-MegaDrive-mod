; The flag sweep is a separate road event from the checkpoint music.
flags_sound:
 move.b #$29,d0
 tst.b $b4(a5)
 bne.w local_p2
 bra.w local_p1
demo_audio:
 move.b #2,$ff827f
 move.l #$a4f0,$ffff809a.w
 rts
collision_sound:
 bsr audio_a3
 bne.s .done
 jsr $510.w
 move.b #$c,$a01c02
 jsr $526.w
.done:
 rts
hard_collision_sound:
 bsr audio_a3
 bne.s .done
 jsr $510.w
 move.b #$13,$a01c02
 jsr $526.w
.done:
 rts
special_collision_sound:
 bsr audio_a3
 bne.s .done
 jsr $510.w
 move.b $39(a5),$a01c01
 move.b #$c,$a01c02
 jsr $526.w
.done:
 rts
rival_sound:
 bsr audio_a3
 bne.s .done
 jsr $510.w
 move.b #$c,$a01c01
 jsr $526.w
.done:
 rts
sound440:
 cmpi.l #$f106,(sp)
 beq.s .filter
 cmpi.l #$ebe0,(sp)
 beq.s .filter
 cmpi.l #$edb4,(sp)
 beq.s .filter
 cmpi.l #$f696,(sp)
 bne.s .normal
.filter:
 bsr audio_a2
 bne.s .done
.normal:
 jsr $510.w
 tst.b $a01c19
 beq.w .play
 jmp $44e.w
.play:
 jmp $492.w
.done:
 rts
sound470:
 cmpi.l #$f60e,(sp)
 beq.w .filter
 cmpi.l #$f634,(sp)
 beq.w .filter
 cmpi.l #$f662,(sp)
 beq.w .filter
 cmpi.l #$f6c0,(sp)
 beq.w .filter
 cmpi.l #$f6fc,(sp)
 beq.w .filter
 cmpi.l #$f238,(sp)
 beq.s .filter
 cmpi.l #$10c9c,(sp)
 beq.s .p2
 cmpi.l #$10c5a,(sp)
 beq.s .p1
 cmpi.l #$1041a,(sp)
 bne.s .normal
 cmpi.b #2,$ff827f
 beq.s .normal
 btst #0,$32(a0)
 bne.s .p2
.p1:
 cmpi.b #1,$ff827f
 beq.s .done
 bra.s .normal
.p2:
 tst.b $ff827f
 beq.s .done
 bra.s .normal
.filter:
 bsr audio_a2
 bne.s .done
.normal:
 jsr $510.w
 tst.b $a01c19
 beq.w .play
 jmp $47a.w
.play:
 jmp $492.w
.done:
 rts
audio_a3:
 cmpi.b #2,$ff827f
 beq.s .done
 cmpa.w #$8a00,a3
 beq.s .p2
 tst.b $ff827f
 rts
.p2:
 cmpi.b #1,$ff827f
.done:
 rts
audio_a2:
 cmpi.b #2,$ff827f
 beq.s .done
 cmpa.w #$8a00,a2
 beq.s .p2
 tst.b $ff827f
 rts
.p2:
 cmpi.b #1,$ff827f
.done:
 rts
engine_p1:
 cmpi.b #1,$ff827f
 beq.s .mute
 move.b #$11,$a01c0b
 rts
.mute:
 clr.b $a01c0b
 rts
engine_p2:
 tst.b $ff827f
 beq.s .mute
 move.b #$11,$a01c0d
 rts
.mute:
 clr.b $a01c0d
 rts
checkpoint_sound:
 cmpi.b #2,$ff827f
 beq.s .play
 tst.b $ff827f
 bne.s .p2
 tst.b $b4(a5)
 bne.s .done
 bra.s .play
.p2:
 tst.b $b4(a5)
 beq.s .done
.play:
 cmpi.b #$b,$ff81ee
 bne.s .regular
 jmp $197c.w
.regular:
 move.b #$28,d0
 jsr $470.w
.done:
 jmp $199e.w
