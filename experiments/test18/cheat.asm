race_init:
 move.b #2,$ff8276
 clr.l $ff8278
 clr.b $ff827f
 bsr.w arcade_duo
 bne.s .solo
 move.b #2,$ff827f
 move.b #2,$ff827a
.solo:
 clr.b $ff827d
 clr.b $ff827e
 move.l #$ace0,$ff809a
 rts
; Z when Arcade is using two humans. Bit 0 is independent of CPU ownership.
arcade_duo:
 move.b $ff81ef,d0
 andi.b #6,d0
 rts
cheat_keys:
 cmpi.l #$b498,$ff808c
 bne.s .done
 bsr.w arcade_duo
 beq.s .done
 btst #0,$ff81f5
 beq.s .unarm
 move.b $ff8080,d0
 andi.b #$70,d0
 cmpi.b #$70,d0
 bne.s .released
 move.b #1,$ff827e
 rts
.released:
 tst.b d0
 bne.s .done
 tst.b $ff827e
 beq.s .done
 move.b #1,$ff827d
 clr.b $ff827e
 rts
.unarm:
 clr.b $ff827e
.done:
 rts
timer_hook:
 tst.b $ff827d
 bne.w .skip
 btst #1,$ff81f7
 beq.w .skip
 jmp $f3b4.l
.skip:
 jmp $f3d8.l
collision_hook:
 tst.b $ff827d
 beq.s .normal
 cmpa.w #$8980,a3
 beq.s .done
.normal:
 tst.b 8(a3)
 bne.s .done
 jmp $10ab4.l
.done:
 rts
special_hook:
 tst.b $ff827d
 beq.s .normal
 cmpa.w #$8980,a3
 beq.s .done
.normal:
 move.b #8,8(a3)
 jmp $10b88.l
.done:
 rts
rival_hook:
 tst.b $ff827d
 bne.s .done
 tst.b $ff8988
 bne.s .done
 jmp $fa38.l
.done:
 rts
friction_hook:
 tst.b $ff827d
 beq.s .normal
 cmpa.w #$8980,a2
 beq.s .skip
.normal:
 tst.b 8(a2)
 bne.s .skip
 jmp $f0bc.l
.skip:
 jmp $f128.l
edge_hook:
 tst.b $ff827d
 beq.s .normal
 cmpa.w #$8980,a2
 beq.s .skip
.normal:
 tst.b 8(a2)
 bne.s .skip
 jmp $f0e6.l
.skip:
 jmp $f128.l
