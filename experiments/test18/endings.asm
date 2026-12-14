; Called only for a visible fullscreen object. Keep approach perspective
; until it meets the placement chosen for the distant group.
crowd_y:
 movem.l d1-d2,-(sp)
 move.l $ffa9cc,d1
 tst.b $ff8271
 beq.s .route
 move.l $ffabcc,d1
.route:
 subi.l #$3fe8a,d1
 cmpi.l #420,d1
 bhi.s .project
 divu.w #14,d1
 ; TEST10/11 country captures used a 30-line horizon. Preserve the
 ; fraction of the road between that horizon and the HUD, per viewport.
 move.l a0,-(sp)
 lea crowd_limit(pc),a0
 mulu.w #88,d1
 adda.w d1,a0
 move.w $ffffaa18.w,d1
 tst.b $ffff8271.w
 beq.s .h
 move.w $ffffac18.w,d1
 subi.w #112,d1
.h:
 cmpi.w #87,d1
 bls.s .valid
 moveq #30,d1
.valid:
 moveq #0,d2
 move.b (a0,d1.w),d2
 movea.l (sp)+,a0
 tst.w d2
 beq.s .project
 move.l a0,-(sp)
 lea projected_zero(pc),a0
 add.w d0,d0
 move.w (a0,d0.w),d0
 movea.l (sp)+,a0
 cmp.w d2,d0
 ble.s .finish
 move.w d2,d0
 bra.s .finish
.project:
 move.l a0,-(sp)
 lea projected_zero(pc),a0
 add.w d0,d0
 move.w (a0,d0.w),d0
 movea.l (sp)+,a0
.finish:
 addi.w #128,d0
 movem.l (sp)+,d1-d2
 rts
crowd_limit:
 @DEPTH@
sleigh_y:
 move.l a0,-(sp)
 lea projected_zero(pc),a0
 add.w d0,d0
 move.w (a0,d0.w),d0
 movea.l (sp)+,a0
 addi.w #128,d0
 tst.b $ff8271
 bne.s .other
 cmpi.l #$4002e,$ffa9cc
 bra.s .check
.other:
 cmpi.l #$4002e,$ffabcc
.check:
 bne.s .done
 subq.w #8,d0
.done:
 rts

; Carry means D0 is now a VDP coordinate. Members of one interacting
; group use the same translation so authored hand contacts are preserved.
cast_fixed:
 rts
cast_y:
 move.l d1,-(sp)
 move.l (a5),d1
 cmpi.l #$5b534,d1
 beq.w .police
 cmpi.l #$5e0ea,d1
 beq.w .police
 cmpi.l #$5bca0,d1
 beq.w .police
 cmpi.l #$5e86e,d1
 beq.w .police
 cmpi.l #$5bd1e,d1
 beq.w .police
 cmpi.l #$5e8ec,d1
 beq.w .police
 cmpi.l #$5bdc0,d1
 beq.w .police
 cmpi.l #$5e98e,d1
 beq.w .police
 cmpi.l #$5be1c,d1
 beq.w .driver4
 cmpi.l #$5e9ea,d1
 beq.w .driver4
 cmpi.l #$5c0ea,d1
 beq.w .mob4
 cmpi.l #$5ecbe,d1
 beq.w .mob4
 cmpi.l #$5c2a8,d1
 beq.w .mob4
 cmpi.l #$5ee7c,d1
 beq.w .mob4
 cmpi.l #$5c322,d1
 beq.w .mob4
 cmpi.l #$5eef6,d1
 beq.w .mob4
 cmpi.l #$5cb88,d1
 beq.w .fans
 cmpi.l #$5f76e,d1
 beq.w .fans
 cmpi.l #$5ccba,d1
 beq.w .fans
 cmpi.l #$5f8a0,d1
 beq.w .fans
 cmpi.l #$5cd54,d1
 beq.w .camera
 cmpi.l #$5f93a,d1
 beq.w .camera
 cmpi.l #$5d0fe,d1
 beq.w .banner
 cmpi.l #$5fcea,d1
 beq.w .banner
 cmpi.l #$5d124,d1
 beq.w .police
 cmpi.l #$5fd10,d1
 beq.w .police
 cmpi.l #$5d7fc,d1
 beq.w .guards
 cmpi.l #$60420,d1
 beq.w .guards
 cmpi.l #$5db28,d1
 beq.w .trophy
 cmpi.l #$60758,d1
 beq.w .trophy
.native:
 move.l (sp)+,d1
 rts
.driver4:
 cmpi.w #2,4(a5)
 bcs.s .native
.mob4:
 addi.w #229,d0
 bra.s .done
.camera:
 tst.w 8(a5)
 bne.s .native
 cmpi.w #4,4(a5)
 bcs.s .native
 addi.w #228,d0
 bra.s .done
.banner:
 move.w #286,d0
 bra.s .done
.guards:
 addi.w #238,d0
 bra.s .done
.trophy:
 addi.w #234,d0
 bra.s .done
.fans:
.police:
 addi.w #234,d0
.done:
 move.l (sp)+,d1
 ori #1,ccr
 rts

; D0 holds the projected second mapping. During the shove use a larger
; separation from the driver. Finish the descent behind the front row.
partner_y:
 cmpi.l #$5b08e,(a5)
 beq.s .push
 cmpi.l #$5dc3e,(a5)
 beq.s .push
 cmpi.l #$5cd54,(a5)
 beq.s .camera
 cmpi.l #$5f93a,(a5)
 bne.s .done
.camera:
 tst.w 8(a5)
 bne.s .done
 cmpi.w #4,4(a5)
 bcs.s .done
 cmpi.w #6,4(a5)
 bcc.s .done
 addq.w #6,d0
 rts
.push:
 cmpi.w #4,4(a5)
 bne.s .done
 tst.w $3c(a5)
 beq.s .done
 move.w $2a(a5),d0
 tst.b $ff8271
 beq.s .local
 subi.w #112,d0
.local:
 subi.w #198,d0
 beq.s .start
 cmpi.w #0,$3e(a5)
 bge.s .fall
 add.w d0,d0
 bra.s .start
.fall:
 move.w #1,$ffd91a
 subi.w #30,d0
.start:
 addi.w #304,d0
.done:
 rts

; Leave the stock velocity and the entire bouquet state untouched.
toss_p1:
 tst.b $ff827f
 bne.s .normal
 cmpi.w #5,$28(a5)
 rts
.normal:
 cmpi.w #128,$28(a5)
 rts
toss_p2:
 cmpi.b #1,$ff827f
 bne.s .normal
 cmpi.w #117,$28(a5)
 rts
.normal:
 cmpi.w #264,$28(a5)
 rts

; Start the original accelerating fall above the visible frame.
bouquet_p1:
 tst.b $ff827f
 bne.s .native
 move.w #12,$28(a5)
 rts
.native:
 move.w #128,$28(a5)
 rts
bouquet_p2:
 cmpi.b #1,$ff827f
 bne.s .native
 move.w #124,$28(a5)
 rts
.native:
 move.w #244,$28(a5)
 rts
