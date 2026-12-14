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
 cmpi.b #3,$ffffb715.w
 bne.s .race
 btst #2,d1
 beq.w .done
 move.l a1,-(sp)
 bsr.w menu_progress
 movea.l (sp)+,a1
 beq.w .done
 jsr sram_reset
 bra.w .done
.race:
 cmpi.l #$b498,$ff808c
 bne.w .done
 bsr.w arcade_duo
 beq.w .done
 move.b d1,d2
 andi.b #3,d2
 beq.s .x
 eor.b d2,$ff8276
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

; Compare the CRC-checked save mirrored at boot, including unlock-only data.
; X writes a valid default slot, which is not progress.
menu_progress:
 move.b $ff807f,d0
 andi.b #3,d0
 bne.s .done
 lea $404.w,a0
 lea $ffff8000.w,a1
 moveq #14,d0
.loop:
 cmpm.l (a0)+,(a1)+
 dbne d0,.loop
.done:
 rts

; Title VBlank, after initial VSRAM. Refresh while visible because the title also clears plane A.
menu_prompt:
 movem.l d0-d2/a0-a1,-(sp)
 jsr title_wait
 moveq #0,d2
 cmpi.l #$76b2,$ff809a
 bne.s .check
 tst.b $ffb714
 beq.s .check
 ; Phase 3 publishes the three captions at the same VBlank.
 cmpi.b #3,$ffffb715.w
 bne.s .check
 tst.b $ff827b
 beq.s .check
 bsr.w menu_progress
 beq.s .check
 moveq #-1,d2
.check:
 tst.b d2
 bne.s .draw
 cmpi.b #$ff,$ff8276
 bne.s .exit
.draw:
 move.b d2,$ff8276
 ; Stage 3 uploads $FF5980 to $C000 after this hook. Write the
 ; caption into that same map so it participates in the menu transition.
 cmpi.w #3,$ffffb6fc.w
 bne.s .direct
 lea $ff5a02.l,a1
 lea .caption(pc),a0
 moveq #14,d0
.map:
 move.w (a0)+,d1
 and.w d2,d1
 move.w d1,(a1)+
 dbra d0,.map
 bra.s .exit
.direct:
 move.l #$40820003,4(a6)
 tst.b d2
 beq.s .blank
 lea .caption(pc),a0
 moveq #6,d0
.next:
 move.l (a0)+,(a6)
 dbra d0,.next
 move.w (a0),(a6)
 bra.s .exit
.blank:
 moveq #6,d0
.clear:
 move.l d2,(a6)
 dbra d0,.clear
 move.w d2,(a6)
.exit:
 movem.l (sp)+,d0-d2/a0-a1
 lea $8054.l,a0
 rts
.caption:
 ; Build translates the caption to the menu's existing font.
 dc.w @DELETE_CAPTION@
