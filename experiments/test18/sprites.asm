; 8270/71 are temporary classification, set once per object.
sprite_select:
 movea.w 4(a1),a5
 cmpi.l #$b498,$ff808c
 bne.w .normal
 cmpi.b #2,$ff827f
 beq.w .normal
 clr.w $ff8270
 move.l (a5),d0
 ; Winner and Loser share a handler. Their side is encoded in the Y anchor,
 ; not the ordinary scenery flag at +$32. Keep native size and top inset.
 cmpi.l #$1318,d0
 bne.s .world
 move.w $28(a5),d0
 cmpi.w #$f0,d0
 bcs.s .banner
 move.b #1,$ff8271
 subi.w #112,d0
.banner:
 move.w d0,$ff8272
 move.b $ff827f,d0
 cmp.b $ff8271,d0
 bne.w .hide
 bra.w .normal
.world:
 cmpi.l #$5b08e,d0
 bcs.s .ordinary
 cmpi.l #$60822,d0
 bcc.s .ordinary
 move.b #1,$ff8270
 cmpi.l #$5dc3e,d0
 bcs.s .selected
 move.b #1,$ff8271
 bra.s .selected
.ordinary:
 cmpa.w #$8980,a5
 beq.s .p1car
 cmpa.w #$89c0,a5
 beq.s .p1car
 cmpa.w #$8a00,a5
 beq.s .p2car
 cmpa.w #$8a40,a5
 beq.s .p2car
 cmpa.w #$8a80,a5
 beq.s .rival
 cmpa.w #$8ac0,a5
 bcs.s .selected
 move.b $32(a5),d0
 andi.b #1,d0
 move.b d0,$ff8271
 bra.s .selected
.rival:
 cmpi.w #$f0,$28(a5)
 bcs.s .selected
 move.b #1,$ff8271
 bra.s .selected
.p1car:
 tst.l $ff89e0
 beq.s .selected
 move.b #1,$ff8270
 bra.s .selected
.p2car:
 move.b #1,$ff8271
 tst.l $ff8a60
 beq.s .selected
 move.b #1,$ff8270
.selected:
 move.b $ff827f,d0
 cmp.b $ff8271,d0
 bne.w .hide
 move.w $28(a5),d0
 bsr project_y
 move.w d0,$ff8272
 tst.b $ff8270
 beq.s .normal
 tst.l $20(a5)
 beq.s .normal
 move.w $2a(a5),d0
 cmpi.w #4,d0
 bcs.s .second_store
 tst.l $1c(a5)
 beq.s .second_project
 cmpi.w #4,$28(a5)
 bcs.s .second_project
 sub.w $28(a5),d0
 add.w $ff8272,d0
 bra.s .second_store
.second_project:
 bsr project_y
.second_store:
 bsr.w partner_y
 move.w d0,$ff8274
.normal:
 move.l $1c(a5),d0
 rts
.hide:
 moveq #0,d0
 rts
sprite_second:
 cmpi.l #$b498,$ff808c
 bne.s .normal
 cmpi.b #2,$ff827f
 beq.s .normal
 move.b $ff827f,d0
 cmp.b $ff8271,d0
 bne.s .hide
 ; Ordinary world objects use only primary mappings; secondary can be real
 ; parts of ending actors / parked cars, which must stay visible.
 tst.b $ff8270
 beq.s .hide
 cmpi.w #1,$ffd91a
 bne.s .normal
 move.w a0,$ffd91a
.normal:
 move.l $20(a5),d0
 rts
.hide:
 moveq #0,d0
 rts
sprite_y:
 cmpi.l #$b498,$ff808c
 bne.s .original
 cmpi.b #2,$ff827f
 beq.s .original
 move.w $ff8272,(a0)
 add.w d1,(a0)+
 rts
.original:
 move.w $28(a5),(a0)
 add.w d1,(a0)+
 rts
sprite_y_second:
 cmpi.l #$b498,$ff808c
 bne.s .original
 cmpi.b #2,$ff827f
 beq.s .original
 move.w $ff8274,(a0)
 add.w d1,(a0)+
 rts
.original:
 move.w $2a(a5),(a0)
 add.w d1,(a0)+
 rts
project_y:
 ; VDP uses 9-bit Y. Overhead object LSR leaves bit 15 set on negative halves.
 andi.w #$1ff,d0
 cmpi.w #4,d0
 bcs.s .done
 subi.w #128,d0
 tst.b $ff8271
 beq.s .scale
 subi.w #112,d0
.scale:
 cmpi.l #$1011e,(a5)
 beq.w crowd_y
 cmpi.l #$fc78,(a5)
 beq.w sleigh_y
 tst.b $ff8270
 bne.w ending_y
 move.l a0,-(sp)
 lea projected_zero(pc),a0
 add.w d0,d0
 move.w (a0,d0.w),d0
 movea.l (sp)+,a0
 addi.w #128,d0
 tst.b $ff8270
 bne.s .lift
 cmpa.w #$8980,a5
 beq.s .lift
 cmpa.w #$8a00,a5
 bne.s .done
.lift:
 subi.w #16,d0
.done:
 rts
; Keep car graphics DMA descriptors paired with the completed SAT.
sprite_complete:
 clr.l (a0)
 cmpi.l #$b498,$ff808c
 bne.s .done
 cmpi.b #2,$ff827f
 beq.s .done
 movem.l d0-d5,-(sp)
 tst.w $ffd91a
 bpl.s .ordered
 bsr.w behind_crowd
.ordered:
 movem.l $ff816e,d0-d5
 ; Publish the bank and both descriptors together.
 move.w sr,-(sp)
 ori.w #$700,sr
 movem.l d0-d5,$ffd900
 move.w #$5a07,$ffd918
 cmpa.w #$da00,a0
 bcs.s .published
 move.w #$5a08,$ffd918
.published:
 move.w (sp)+,sr
 movem.l (sp)+,d0-d5
.done:
 move.b $ff8106,d0
 rts

; D0 is owner-local screen Y. Keep actors attached to the unscaled parked
; car, then interpolate departing vehicles between the native horizon and
; the fullscreen car anchor (202).
ending_y:
 bsr.w cast_y
 bcs.w cast_fixed
 movem.l d1-d3,-(sp)
 cmpa.w #$8980,a5
 beq.s .p1_actor
 cmpa.w #$8a00,a5
 bne.s .vehicle
 tst.l $ff8a60
 beq.s .vehicle
 cmpi.w #4,$ff8a6a
 bcc.s .actor
 bra.s .vehicle
.p1_actor:
 tst.l $ff89e0
 beq.s .vehicle
 cmpi.w #4,$ff89ea
 bcs.s .vehicle
.actor:
 addi.w #234,d0
 bra.s .done
.vehicle:
 move.w $ffaa18,d1
 tst.b $ff8271
 beq.s .horizon
 move.w $ffac18,d1
 subi.w #112,d1
.horizon:
 ; Sanity fallback for transition frames with non-race horizon values.
 cmpi.w #87,d1
 bls.s .valid
 moveq #40,d1
.valid:
 move.w #96,d3
 sub.w d1,d3
 sub.w d1,d0
 muls.w #200,d1
 divs.w #88,d1
 move.w #202,d2
 sub.w d1,d2
 muls.w d2,d0
 divs.w d3,d0
 add.w d1,d0
 addi.w #128,d0
.done:
 movem.l (sp)+,d1-d3
 rts

; The second bank uses idle space in the split-mode HInterrupt program.
; Native mode rebuilds that program and always writes to the original SAT.
sprite_counts:
 move.w #$60,d5
 move.w #$220,d6
 move.w #$4f,d7
 moveq #3,d4
 cmpi.l #$b498,$ffff808c.w
 beq.s .race_mask
 cmpi.l #$b9e8,$ffff808c.w
 bne.s .done
.race_mask:
 cmpi.b #2,$ffff827f.w
 bne.s .done
 ; Mirror the native pair of masking sprites for the lower 24 HUD lines.
 ; Account for both in the existing 80-sprite budget and link numbering.
 move.l #$01480203,(a0)+
 move.l #1,(a0)+
 move.l #$01480204,(a0)+
 clr.l (a0)+
 move.b #2,$ffff8106.w
 moveq #5,d4
.done:
 rts
sprite_begin:
 clr.b $ff8106
 lea $ffff8290.w,a0
 cmpi.l #$b498,$ff808c
 bne.s .done
 cmpi.b #2,$ff827f
 beq.s .done
 clr.w $ffd91a
 cmpi.w #$5a08,$ffd918
 beq.s .done
 lea $ffffda00.w,a0
.done:
 rts

; The falling passenger uses two adjacent entries. Move that chain to
; the end of the VDP traversal, behind the spectators. A0 is the terminator.
behind_crowd:
 move.l a1,-(sp)
 movea.w $ffd91a,a1
 move.l a0,d0
 sub.l a1,d0
 cmpi.l #24,d0
 bcs.s .done
 cmpi.l #624,d0
 bhi.s .done
 move.b -5(a1),d0
 cmpi.b #3,d0
 bcs.s .done
 move.b 11(a1),-5(a1)
 move.b -5(a0),11(a1)
 move.b d0,-5(a0)
.done:
 movea.l (sp)+,a1
 rts
