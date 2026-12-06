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
 ; Original has no country-radio progression: native station B is pre-stage.
 btst #2,$ff81ef
 beq.s .send
 moveq #$b,d0
.send:
 move.b d0,$a01c00
 move.l (sp)+,d0
 rts
