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
 cmpi.l #$76b2,$ff809a
 bne.s .race
 tst.b $ffb714
 beq.s .race
 btst #2,d1
 beq.w .done
 jsr sram_reset
 bra.w .done
.race:
 cmpi.l #$b498,$ff808c
 bne.w .done
 move.b d1,d2
 andi.b #3,d2
 beq.s .x
 eor.b d2,$ff8276
 cmpi.b #2,$ff827f
 beq.s .x
 jsr prepare_both
.x:
 btst #2,d1
 beq.s .mode
 eori.b #2,$ff827a
.mode:
 move.b $ff827a,d0
 btst #3,$ff8278
 beq.s .request
 moveq #1,d0
.request:
 cmp.b $ff827f,d0
 beq.s .done
 bsr change_view
.done:
 movem.l (sp)+,d0-d3/a0
 rts
