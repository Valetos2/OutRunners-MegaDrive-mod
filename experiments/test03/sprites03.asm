; D0 != 0 identifies a P1 ending actor, independent of screen position.
ending_actor:
 cmpa.w #$89c0,a5
 bne.s .function
 btst #1,$ff81f6
 beq.s .no
 moveq #1,d0
 rts
.function:
 move.l (a5),d0
 cmpi.l #$5b08e,d0
 bcs.s .no
 cmpi.l #$5dc3e,d0
 bcc.s .no
 moveq #1,d0
 rts
.no:
 moveq #0,d0
 rts
sprite_select:
 movea.w 4(a1),a5
 cmpi.l #$b498,$ff808c
 bne.s .normal
 bsr ending_actor
 tst.l d0
 bne.s .normal
 cmpi.w #$f0,$28(a5)
 bcs.s .normal
 moveq #0,d0
 rts
.normal:
 move.l $1c(a5),d0
 rts
sprite_second:
 cmpi.l #$b498,$ff808c
 bne.s .normal
 bsr ending_actor
 tst.l d0
 beq.s .done
.normal:
 move.l $20(a5),d0
.done:
 rts
sprite_y:
 cmpi.l #$b498,$ff808c
 bne.s .original
 move.l d0,-(sp)
 bsr ending_actor
 tst.l d0
 beq.s .road
 move.w $28(a5),d0
 cmpi.w #4,d0
 bcs.s .store
 addi.w #96,d0
 bra.s .store
.road:
 move.w $28(a5),d0
 subi.w #128,d0
 muls.w #200,d0
 divs.w #88,d0
 addi.w #128,d0
 cmpa.w #$8980,a5
 bne.s .store
 subi.w #16,d0
.store:
 move.w d0,(a0)
 move.l (sp)+,d0
 add.w d1,(a0)+
 rts
.original:
 move.w $28(a5),(a0)
 add.w d1,(a0)+
 rts
sprite_y_second:
 move.w $2a(a5),(a0)
 cmpi.l #$b498,$ff808c
 bne.s .done
 cmpi.w #4,(a0)
 bcs.s .done
 addi.w #96,(a0)
.done:
 add.w d1,(a0)+
 rts
