; Optional policy for Arcade duels. Reuse the stock winner selector and
; name entry, including the native tie rule. Never change record RAM here.
record_threshold:
 move.l d1,-(sp)
 move.b $ff81ef,d1
 andi.b #6,d1
 bne.s .native
 move.l #$7fffffff,d0
.native:
 move.l (sp)+,d1
 cmpi.b #$40,$ffaefc
 rts
