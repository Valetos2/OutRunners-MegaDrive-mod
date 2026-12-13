; After boot font upload, before running the SEGA animation or starting music.
atlas_screen:
 movem.l d0-d7/a0-a5,-(sp)
 move.w #$8004,4(a6)
 move.w #$8134,4(a6)
 move.w #$8f02,4(a6)
 move.l #$c0000000,4(a6)
 moveq #0,d0
 moveq #31,d1
.black:
 move.l d0,(a6)
 dbra d1,.black
 move.l #$c0040000,4(a6)
 move.w #$eee,(a6)
 move.l #$60000000,4(a6)
 lea qr_tiles,a0
 move.w #(qr_grid-qr_tiles)/4-1,d1
.tiles:
 move.l (a0)+,(a6)
 dbra d1,.tiles
 move.l #$40000003,4(a6)
 move.w #895,d1
.grid:
 move.l (a0)+,(a6)
 dbra d1,.grid
 move.w #$8174,4(a6)
 move.w #299,d7
.loop:
 jsr $884.w
 btst #7,$ffff8080.w
 bne.s .skip
.visible:
 move.w 4(a6),d0
 btst #3,d0
 bne.s .visible
.blank:
 move.w 4(a6),d0
 btst #3,d0
 beq.s .blank
 dbra d7,.loop
 bra.s .done
.skip:
 move.b #2,$ffff827c.w
.done:
 move.w #$8134,4(a6)
 move.l #$c0040000,4(a6)
 move.w #0,(a6)
 jsr $1052.w
 jsr $884.w
 btst #7,$ffff8080.w
 beq.s .released
 move.b #2,$ffff827c.w
.released:
 jsr $1088.w
 movem.l (sp)+,d0-d7/a0-a5
 lea $ffff8114.w,a0
 clr.l (a0)+
 rts
