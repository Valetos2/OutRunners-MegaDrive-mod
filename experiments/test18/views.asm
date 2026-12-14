; Restore the saved pause text as usual, except for an isolated arrow
; in the CPU box. Never blank a label, a real P2 prompt or either timer.
restore_hud:
 bsr.s .native
 btst #1,$ffff81ef.w
 beq.s .done
 lea $ffffed24.w,a0
 cmpi.l #$40ef40c1,(a0)
 bne.s .done
 cmpi.l #$40f140c2,$80(a0)
 bne.s .done
 cmpi.l #$50ef40c3,$100(a0)
 bne.s .done
 moveq #6,d0
.scan:
 cmpi.w #$40ef,4(a0)
 bne.s .done
 cmpi.w #$40f1,$84(a0)
 bne.s .done
 cmpi.w #$50ef,$104(a0)
 bne.s .done
 addq.l #2,a0
 dbra d0,.scan
 move.w #$40ef,$ffffed26.w
 move.w #$40f1,$ffffeda6.w
 move.w #$50ef,$ffffee26.w
.done:
 rts
.native:
 move.w #5,d0
.copy:
 move.l (a0)+,(a1)
 move.l (a0)+,4(a1)
 move.l (a0)+,8(a1)
 move.l (a0)+,12(a1)
 move.w (a0)+,16(a1)
 lea 128(a1),a1
 dbra d0,.copy
 rts
change_view:
 movem.l d0-d7/a0-a6,-(sp)
 move.w sr,-(sp)
 ori.w #$700,sr
 move.w #$8004,$c00004
 move.w #$8134,$c00004
 move.b d0,$ff827f
 ; Recreate the original RAM HINT program only when returning to split view.
 cmpi.b #2,d0
 bne.w .full
 movem.l $ff810a,d0-d5
 movem.l d0-d5,-(sp)
 clr.l $ff8114
 clr.l $ff8118
 clr.l $ff811c
 move.l #$4fe4e,$ff810a
 move.l #$ffc800,$ff810e
 move.w #$2380,$ff8112
 jsr $c00.w
 movem.l (sp)+,d0-d5
 movem.l d0-d5,$ff810a
 ; Native DMA uploads only 88 road rows per half; reset HUD HScroll
 ; rows left behind by the previous fullscreen table.
 move.l #$79600002,$c00004
 moveq #23,d0
 moveq #0,d1
.hud_top:
 move.l d1,$c00000
 dbra d0,.hud_top
 move.l #$7b200002,$c00004
 moveq #23,d0
.hud_bottom:
 move.l d1,$c00000
 dbra d0,.hud_bottom
 move.w #$d8,$ff8280
 move.w #$d8,$ff8288
 bra.s .setup
.full:
 clr.w $ffd918
 move.w #$4ef9,$ffc800
 move.l #hint,$ffc802
 move.l #table_a,$ffc808
 move.w #$148,$ff8280
 move.w #$148,$ff8288
.setup:
 move.w #$8a00,$c00004
 ; VBlank re-enables display after final upload. HINT stays disabled until then.
 move.b #1,$ff8277
 jsr $8e4.w
 jsr $510.w
 clr.b $a01c0b
 clr.b $a01c0d
 jsr $526.w
 move.w (sp)+,sr
 movem.l (sp)+,d0-d7/a0-a6
 rts
native_vblank:
 tst.b $ff8277
 bne.s .transition
 move.l #$40000010,4(a6)
 jmp $b4a0.l
.transition:
 move.l #$40000010,4(a6)
 jsr $b4a0.l
 cmpi.w #4,$ff8098
 bne.s .done
 move.w #$8014,4(a6)
 move.w #$8174,4(a6)
 clr.b $ff8277
.done:
 rts
 ; Leave the original time-critical split DMA chain intact.
full_dispatch:
 cmpi.w #4,$ff8098
 beq.s .upload
 jmp $b4a0.l
.upload:
 jsr $510.w
stage_sprite_dma:
 cmpi.l #$b498,$ff808c
 bne.s .ready
 cmpi.b #2,$ff827f
 beq.s .ready
 cmpi.w #$5a08,$ffd918
 bne.s .ready
 ; DMA starts 16 bytes before the generated entries. Mirror HUD masks.
 movem.l d0-d3,-(sp)
 movem.l $ff8280,d0-d3
 movem.l d0-d3,$ffd9f0
 movem.l (sp)+,d0-d3
 jsr alternate_sat_dma
 bra.w stage_p1_dma
.ready:
 jsr original_sat_dma
 bra.w stage_p1_dma
stage_p1_dma:
 cmpi.l #$b498,$ff808c
 bne.s .native
 cmpi.b #1,$ff827f
 beq.s .skip
 cmpi.b #2,$ff827f
 beq.s .native
 cmpi.w #$5a08,$ffd918
 beq.s .snapshot
 cmpi.w #$5a07,$ffd918
 bne.s .native
.snapshot:
 jsr snapshot_p1_dma
 bra.s .skip
.native:
 jsr original_p1_dma
.skip:
 bra.w stage_p2_dma
stage_p2_dma:
 cmpi.l #$b498,$ff808c
 bne.s .native
 tst.b $ff827f
 beq.s .skip
 cmpi.b #2,$ff827f
 beq.s .native
 cmpi.w #$5a08,$ffd918
 beq.s .snapshot
 cmpi.w #$5a07,$ffd918
 bne.s .native
.snapshot:
 jsr snapshot_p2_dma
 bra.s .skip
.native:
 jsr original_p2_dma
.skip:
 move.l #$40000010,4(a6)
 jsr $b806.l
 jmp $526.w

; Crossing the P2 finish changes the car handler, even if the horizon
; has stopped moving. Invalidate the cached background for two updates
; so both alternating banks get rebuilt by the current native renderer.
p2_goal:
 move.l #$16c8,$ffff8a00.w
 move.b #2,$ffffacb0.w
 rts

; The final native demo update has selected bank B. Freeze the lower
; viewport in both banks before the title fade alternates them again.
demo_lock:
 movem.l d0/a0-a1,-(sp)
 lea $fffffac0.w,a0
 lea $fffff3c0.w,a1
 moveq #87,d0
.copy:
 move.l (a0)+,(a1)+
 dbra d0,.copy
 movem.l (sp)+,d0/a0-a1
 bset #0,$ffff81f0.w
 rts
