extended_keys:
 movem.l d0-d3/a0,-(sp)
 move.w sr,-(sp)
 ori.w #$700,sr
 lea $a10003,a0
 move.b #0,(a0)
 nop
 nop
 nop
 nop
 move.b #$40,(a0)
 nop
 nop
 nop
 nop
 move.b #0,(a0)
 nop
 nop
 nop
 nop
 move.b (a0),d1
 andi.b #$f,d1
 move.b #$40,(a0)
 nop
 nop
 nop
 nop
 move.b (a0),d0
 move.b #0,(a0)
 nop
 nop
 nop
 nop
 move.b (a0),d2
 andi.b #$f,d2
 move.b #$40,(a0)
 move.w (sp)+,sr
 clr.b $ff827b
 tst.b d1
 bne.s .absent
 cmpi.b #$f,d2
 bne.s .absent
 move.b #1,$ff827b
 not.b d0
 andi.b #$f,d0
 bra.s .edges
.absent:
 moveq #0,d0
.edges:
 move.b $ff8278,d1
 not.b d1
 and.b d0,d1
 move.b d1,$ff8279
 move.b d0,$ff8278
 cmpi.l #$b498,$ff808c
 bne.s .clear
 btst #0,$ff81f5
 beq.s .resume
 btst #2,d1
 beq.s .loss
 move.b #1,$ff827a
.loss:
 btst #1,d1
 beq.s .done
 move.b #2,$ff827a
 bra.s .done
.resume:
 tst.b $ff827a
 beq.s .done
 bsr debug_finish
.clear:
 clr.b $ff827a
.done:
 movem.l (sp)+,d0-d3/a0
 rts
debug_finish:
 movem.l d0-d7/a0-a5,-(sp)
 move.b $ff827a,d7
 clr.b $ff827a
 ; Do not restart an ending that has already begun.
 move.b $ff81f6,d0
 andi.b #6,d0
 bne.s .done
 lea $ffa990,a5
 jsr $139a.w
 lea $ffab90,a5
 jsr $139a.w
 move.l $ff8994,$ff8984
 move.l $ff8a14,$ff8a04
 bclr #0,$ff81f6
 cmpi.b #2,d7
 bne.s .done
 bset #0,$ff81f6
.done:
 movem.l (sp)+,d0-d7/a0-a5
 rts
checkpoint_sound:
 tst.b $b4(a5)
 bne.s .done
 cmpi.b #$b,$ff81ee
 bne.s .regular
 jmp $197c.w
.regular:
 move.b #$28,d0
 jsr $470.w
.done:
 jmp $199e.w
