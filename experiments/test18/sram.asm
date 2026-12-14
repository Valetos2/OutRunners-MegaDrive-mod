; Banked SRAM $200001..$203fff, odd bytes. First 256 bytes hold two slots.
; OR06, version 1, length 61, sequence BE16, ten 6-byte records + flags, CRC16.
sram_boot:
 jsr $3de.w
 move.w sr,-(sp)
 ori.w #$700,sr
 move.b #1,$a130f1
 movem.l d0-d7/a0-a5,-(sp)
 bsr.w sram_find
 cmpa.l #0,a4
 beq.s .done
 lea 16(a4),a0
 lea $ff8000,a1
 moveq #59,d0
.copy:
 move.b (a0),(a1)+
 addq.l #2,a0
 dbra d0,.copy
 move.b (a0),d0
 andi.b #3,d0
 move.b d0,$ff807f
.done:
 move.b #0,$a130f1
 movem.l (sp)+,d0-d7/a0-a5
 move.w (sp)+,sr
 move.w #$5a5a,$ff804c
 rts
sram_car:
 bset #0,$ff807f
 bra.w sram_save
sram_song:
 bset #1,$ff807f
 bra.w sram_save
sram_name:
 move.w d0,4(a0)
 swap d0
 move.b d0,3(a0)
 bra.w sram_save
sram_reset:
 move.w sr,-(sp)
 ori.w #$700,sr
 move.b #1,$a130f1
 movem.l d0-d7/a0-a5,-(sp)
 lea $404.w,a0
 lea $ff8000,a1
 moveq #14,d0
.copy:
 move.l (a0)+,(a1)+
 dbra d0,.copy
 clr.b $ff807f
 clr.w $ff803c
 move.b #0,$200001
 move.b #0,$200101
 bsr.w sram_save
 moveq #8,d0
 jsr $470.w
 movem.l (sp)+,d0-d7/a0-a5
 move.w (sp)+,sr
 rts
sram_save:
 move.w sr,-(sp)
 ori.w #$700,sr
 move.b #1,$a130f1
 movem.l d0-d7/a0-a5,-(sp)
 bsr.w sram_find
 ; Skip writing an unchanged valid payload.
 cmpa.l #0,a4
 beq.s .write
 lea 16(a4),a0
 lea $ff8000,a1
 moveq #59,d0
.compare:
 move.b (a1)+,d1
 cmp.b (a0),d1
 bne.s .write
 addq.l #2,a0
 dbra d0,.compare
 move.b $ff807f,d1
 andi.b #3,d1
 cmp.b (a0),d1
 beq.w .done
.write:
 addq.w #1,d6
 move.b #0,(a3)
 move.b #1,8(a3)
 move.b #61,10(a3)
 move.w d6,d0
 lsr.w #8,d0
 move.b d0,12(a3)
 move.b d6,14(a3)
 lea 16(a3),a0
 lea $ff8000,a1
 moveq #59,d0
.copy:
 move.b (a1)+,(a0)
 addq.l #2,a0
 dbra d0,.copy
 move.b $ff807f,d0
 andi.b #3,d0
 move.b d0,(a0)
 lea 8(a3),a1
 bsr.w sram_crc
 move.w d3,d0
 lsr.w #8,d0
 move.b d0,138(a3)
 move.b d3,140(a3)
 ; Commit signature last; first byte is the validity marker.
 move.b #$52,2(a3)
 move.b #$30,4(a3)
 move.b #$36,6(a3)
 move.b #$4f,(a3)
.done:
 move.b #0,$a130f1
 movem.l (sp)+,d0-d7/a0-a5
 move.w (sp)+,sr
 rts
sram_find:
 suba.l a4,a4
 moveq #-1,d6
 lea $200001,a0
 bsr.w sram_validate
 tst.b d0
 beq.s .second
 movea.l a0,a4
 move.w d1,d6
.second:
 lea $200101,a0
 bsr.w sram_validate
 tst.b d0
 beq.s .target
 cmpa.l #0,a4
 beq.s .select
 move.w d1,d2
 sub.w d6,d2
 ble.s .target
.select:
 movea.l a0,a4
 move.w d1,d6
.target:
 lea $200001,a3
 cmpa.l #$200001,a4
 bne.s .done
 lea $200101,a3
.done:
 rts
sram_validate:
 moveq #0,d0
 cmpi.b #$4f,(a0)
 bne.w .bad
 cmpi.b #$52,2(a0)
 bne.w .bad
 cmpi.b #$30,4(a0)
 bne.w .bad
 cmpi.b #$36,6(a0)
 bne.w .bad
 cmpi.b #1,8(a0)
 bne.w .bad
 cmpi.b #61,10(a0)
 bne.w .bad
 lea 8(a0),a1
 bsr.w sram_crc
 moveq #0,d1
 move.b 138(a0),d1
 lsl.w #8,d1
 move.b 140(a0),d1
 cmp.w d3,d1
 bne.s .bad
 move.b 12(a0),d1
 lsl.w #8,d1
 move.b 14(a0),d1
 moveq #1,d0
 rts
.bad:
 moveq #0,d0
 rts
sram_crc:
 move.w #$ffff,d3
 moveq #64,d2
.byte:
 moveq #0,d0
 move.b (a1),d0
 addq.l #2,a1
 lsl.w #8,d0
 eor.w d0,d3
 moveq #7,d1
.bit:
 add.w d3,d3
 bcc.s .next
 eori.w #$1021,d3
.next:
 dbra d1,.bit
 dbra d2,.byte
 rts
