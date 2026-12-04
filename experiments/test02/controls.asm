control_hook:
 jsr $884.w
 jsr cheat_keys
 tst.b $ff827c
 beq.s .intro
 cmpi.l #$76b2,$ff809a
 bne.s .intro
 clr.b $ff827c
 jsr $7d06.l
 bra.w .objects
.intro:
 btst #5,$ff8082
 beq.s .title
 cmpi.l #$730a,$ff809a
 bne.s .attract
 move.b #1,$ff827c
 bra.w .objects
.attract:
 cmpi.l #$76b2,$ff809a
 bne.s .title
 tst.b $ffb714
 bne.w .objects
 jsr $7d06.l
 bra.w .objects
.title:
 cmpi.l #$3a78,$ff809a
 bne.w .objects
 btst #5,$ff8082
 beq.w .objects
 move.w #$2700,sr
 move.w #$8004,4(a6)
 move.w #$8134,4(a6)
 jsr $7c0.w
 jsr $1052.w
 jsr $109a.w
 jsr $1088.w
 jsr $ac0.w
 clr.l $ff8114
 clr.l $ff8118
 clr.l $ff811c
 clr.w $ff8112
 move.w #$101,$ff8120
 move.w #$60,d0
 jsr $7ec.w
 move.w #$101,$ff8122
 move.w #$8060,d0
 jsr $7ec.w
 move.l #$71e8,$ff809a
 jsr $71e8.l
 move.b #1,$ff827c
 rts
.objects:
 jmp $3aa.w
