; During name entry only, make pen 2 white within the portrait.
; Restore the original green before TIME/LAP and the scrolling route map.
name_highlight:
 move.l (a0)+,(a1)+
 move.l (a0),(a1)
 btst #1,$ffffb615.w
 bne.s .lower
 move.w #$eee,$ffff8794.w
 move.w #$c044,$ffffef24.w
 move.w #$8e6,$ffff8824.w
 bra.s .done
.lower:
 move.w #$c044,$ffffef70.w
 move.w #$eee,$ffff8870.w
 move.w #$c044,$ffffeffc.w
 move.w #$8e6,$ffff88fc.w
.done:
 lea $ffffb616.w,a0
 rts
