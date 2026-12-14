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

; Map loading used to disable all interrupts and feed the Z80 in bursts.
; Keep level 6 enabled except while the main thread owns the Z80 bus.
map_start:
 move.l #map_vint,$ffff808c.w
 move.w #$2500,sr
 rts
map_vint:
 ; $368 has saved D0-D7/A0-A5 and called ($808C). Skip video work
 ; and use only its sound tail, without touching the VDP command latch.
 addq.l #4,sp
 movem.l (sp)+,d0-d7/a0-a5
 jmp $394.w
map_end:
 move.w #$2700,sr
 move.l #$c6cc,$ffff809a.w
 rts
map_sound_lock:
 move.w #$2700,sr
 jsr $510.w
 move.b #0,$a01c08
 rts
map_dma_lock:
 move.w #$2700,sr
 jsr $510.w
 move.l #$95409680,4(a6)
 rts
map_unlock:
 jsr $526.w
 move.w #$2500,sr
 rts
map_unlock_flags:
 bsr.s map_unlock
 clr.b $ffff81f6.w
 rts
map_unlock_table:
 bsr.s map_unlock
 lea $c684.l,a0
 rts
map_unlock_palette:
 bsr.s map_unlock
 lea $c6a8.l,a0
 rts
