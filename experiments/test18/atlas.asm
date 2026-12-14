; Shared boot / attract / results / credits entry, after the font DMA
; and region check. Use the original level-6 sound tail even while
; constructing the screen. No H interrupts or racing video callbacks.
atlas_screen:
 ; Keep the small system stack free for the VBlank interrupt.
 movem.l d0-d7/a0-a5,$ff7a00
 move.l $ffff808c.w,-(sp)
 move.l #atlas_vint,$ffff808c.w
 move.w #$8004,4(a6)
 move.w #$8134,4(a6)
 jsr $884.w
 btst #7,$ffff8080.w
 bne.w .skip
 move.w #$2500,sr
 move.w #$8f02,4(a6)
 ; Temporary tables in unused VRAM. Leave the SEGA and title data alone.
 move.l #$82208405,4(a6)
 move.l #$854c8d27,4(a6)
 move.l #$40000010,4(a6)
 move.l #0,(a6)
 move.l #$c0000000,4(a6)
 move.l #0,(a6)
 move.w #0,(a6)
 move.l #$48000001,4(a6)
 lea qr_tiles,a0
 move.w #(qr_grid-qr_tiles)/4-1,d1
.tiles:
 move.l (a0)+,(a6)
 dbra d1,.tiles
 move.l #$40000002,4(a6)
 move.w #895,d1
.grid:
 move.l (a0)+,(a6)
 dbra d1,.grid
 ; Repack menu letters with their original pixel shapes and one blank
 ; column between glyphs. Two tiles per column, baseline shifted by 4.
 lea $ff7000,a1
 move.w #639,d1
.clear:
 clr.l (a1)+
 dbra d1,.clear
 lea qr_text,a0
.char:
 moveq #0,d0
 move.w (a0)+,d0
 beq.s .upload
 swap d0
 btst #30,d0
 beq.s .read
 move.l #$08000001,d0
.read:
 move.l d0,4(a6)
 lea $ff7010,a1
 adda.w (a0)+,a1
 move.w (a0)+,d2
 moveq #32,d3
 sub.w d2,d3
 moveq #7,d4
.row:
 move.l (a6),d0
 move.l d0,d1
 lsr.l d2,d0
 lsl.l d3,d1
 or.l d1,64(a1)
 or.l d0,(a1)+
 dbra d4,.row
 bra.s .char
.upload:
 move.l #$70000001,4(a6)
 lea $ff7000,a1
 move.w #639,d1
.url:
 move.l (a1)+,(a6)
 dbra d1,.url
 move.w #$8174,4(a6)
 move.w #300,d7
.loop:
 tst.b $ffff827c.w
 bne.s .skip
.visible:
 move.w 4(a6),d0
 btst #3,d0
 bne.s .visible
.blank:
 move.w 4(a6),d0
 btst #3,d0
 beq.s .blank
 move.w #300,d0
 sub.w d7,d0
 move.w d7,d5
 subq.w #1,d5
 bmi.s .finish
 cmp.w d5,d0
 bls.s .fade
 move.w d5,d0
.fade:
 cmpi.w #4,d0
 bcc.s .hold
 add.w d0,d0
 lea .shades(pc),a0
 move.l #$c0040000,4(a6)
 move.w (a0,d0.w),(a6)
.hold:
 dbra d7,.loop
 bra.s .done
.finish:
 move.l #$c0040000,4(a6)
 move.w #0,(a6)
 bra.s .done
.skip:
 move.b #2,$ffff827c.w
.done:
 move.w #$8134,4(a6)
 move.l #$c0040000,4(a6)
 move.w #0,(a6)
 jsr $1052.w
 move.w #$2700,sr
 jsr $884.w
 btst #7,$ffff8080.w
 beq.s .released
 move.b #2,$ffff827c.w
.released:
 jsr $1088.w
 move.l (sp)+,$ffff808c.w
 movem.l $ff7a00,d0-d7/a0-a5
 lea $ffff8114.w,a0
 clr.l (a0)+
 rts
.shades:
 dc.w $444,$888,$ccc,$eee

; The native VBlank prologue already saved the registers. Do not disturb
; the VDP latch while the main thread is streaming QR tiles.
atlas_vint:
 jsr $884.w
 btst #7,$ffff8080.w
 beq.s .tick
 move.b #2,$ffff827c.w
.tick:
 jmp map_vint
