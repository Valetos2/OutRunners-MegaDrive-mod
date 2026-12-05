collision_sound:
 cmpa.w #$8a00,a3
 beq.s .done
 jsr $510.w
 move.b #$c,$a01c02
 jsr $526.w
.done:
 rts
hard_collision_sound:
 cmpa.w #$8a00,a3
 beq.s .done
 jsr $510.w
 move.b #$13,$a01c02
 jsr $526.w
.done:
 rts
special_collision_sound:
 cmpa.w #$8a00,a3
 beq.s .done
 jsr $510.w
 move.b $39(a5),$a01c01
 move.b #$c,$a01c02
 jsr $526.w
.done:
 rts
rival_sound:
 cmpa.w #$8a00,a3
 beq.s .done
 jsr $510.w
 move.b #$c,$a01c01
 jsr $526.w
.done:
 rts
sound440:
 cmpa.w #$8a00,a2
 bne.s .normal
 cmpi.l #$f106,(sp)
 beq.s .done
 cmpi.l #$ef12,(sp)
 beq.s .done
 cmpi.l #$ef32,(sp)
 beq.s .done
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
 cmpa.w #$8a00,a2
 bne.s .normal
 cmpi.l #$f238,(sp)
 beq.s .done
.normal:
 jsr $510.w
 tst.b $a01c19
 beq.w .play
 jmp $47a.w
.play:
 jmp $492.w
.done:
 rts
