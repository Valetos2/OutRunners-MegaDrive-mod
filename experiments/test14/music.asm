; Called with Z80 bus already held; D0 remains station number for title lookup.
music_select:
 move.l d0,-(sp)
 cmpi.b #$b,d0
 bne.s .send
 move.b $ffa996,d0
 btst #1,$ff81f6
 bne.s .p2
 tst.b $ffaa55
 beq.s .country
.p2:
 move.b $ffab96,d0
.country:
 move.b d0,$ff81f4
 ; Before the first fork the country byte is zero (no command).
 tst.b d0
 beq.s .pre
 ; Original has no country-radio progression: native station B is pre-stage.
 btst #2,$ff81ef
 beq.s .send
.pre:
 moveq #$b,d0
.send:
 move.b d0,$a01c00
 move.l (sp)+,d0
 rts

; A stored unlock enables sound test, never a permanent race override.
; Read the physical second pad here: $8081 may contain AI steering/buttons.
music_secret:
 btst #1,$ff807f
 bne.w .normal
 move.b $ff8042,d0
 btst d0,$ff8080
 beq.w .normal
 bsr.w arcade_duo
 bne.s .solo
 ; Both physical pads were sampled by $884 this frame.
 move.b $ff8043,d0
 btst d0,$ff8081
 beq.w .normal
 jmp $aec2.l
.solo:
 movem.l d0-d1/a0-a1,-(sp)
 clr.l -(sp)
 movea.l sp,a1
 lea $a10005,a0
 jsr $89a.w
 move.b $ff8043,d0
 btst d0,(sp)
 lea 4(sp),sp
 movem.l (sp)+,d0-d1/a0-a1
 beq.w .normal
 jmp $aec2.l
.normal:
 jmp $aee6.l

; Stock HUD string #$40 = JINGLE BELL, same spelling as sound test.
jingle_title:
 jsr sram_song
 move.w #$101,$ff8120
 moveq #$40,d0
 jsr $7ec.w
 cmpi.b #2,$ff827f
 beq.s .both
 cmpi.b #1,$ff827f
 bne.s .done
.both:
 move.w #$101,$ff8122
 move.w #$8040,d0
 jsr $7ec.w
.done:
 rts
