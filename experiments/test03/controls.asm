control_hook:
 jsr $884.w
 jsr extended_keys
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
 jsr $3aa2.l
 clr.w $ffb834
 move.b #1,$ff827c
 rts
.objects:
 jmp $3aa.w
