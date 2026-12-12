control_hook:
 jsr $884.w
 jsr poll_music_p2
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
 btst #7,$ff8082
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
 btst #7,$ff8082
 beq.w .objects
 jsr $3aa2.l
 clr.w $ffb834
 move.b #1,$ff827c
 rts
.objects:
 jmp $3aa.w
; Keep P2 unable to join/control, but allow native two-pad music secret.
poll_music_p2:
 movem.l d0-d1/a0-a1,-(sp)
 clr.b $ff8081
 clr.b $ff8083
 cmpi.l #$b498,$ff808c
 bne.s .done
 lea $a10005,a0
 lea $ff8081,a1
 jsr $89a.w
 moveq #1,d0
 moveq #0,d1
 move.b $ff8043,d1
 lsl.b d1,d0
 and.b d0,$ff8081
 clr.b $ff8083
.done:
 movem.l (sp)+,d0-d1/a0-a1
 rts
; Original globe: update the destination on every directional edge,
; including while rotating. Native arrival code loads only the final target.
original_select_input:
 cmpi.b #1,$ffb5bc
 ble.w .native
 btst #2,$ff8082
 bne.s .left
 btst #3,$ff8082
 beq.s .native
 move.w #-2,$ffb592
 addq.w #1,$ffb594
 andi.w #7,$ffb594
 bra.s .target
.left:
 move.w #2,$ffb592
 subq.w #1,$ffb594
 andi.w #7,$ffb594
.target:
 jmp $5738a.l
.native:
 tst.w $ffb592
 beq.s .idle
 jmp $572c2.l
.idle:
 jmp $57338.l

; Opponent selection has a separate count and skip mask.
opponent_select_input:
 cmpi.b #1,$ffb5bd
 ble.w .native
 btst #2,$ff8082
 bne.s .left
 btst #3,$ff8082
 beq.s .native
 move.w #-2,$ffb592
 addq.w #1,$ffb594
 andi.w #7,$ffb594
 bra.s .target
.left:
 move.w #2,$ffb592
 subq.w #1,$ffb594
 andi.w #7,$ffb594
.target:
 jmp $57d56.l
.native:
 tst.w $ffb592
 beq.s .idle
 jmp $57c8e.l
.idle:
 jmp $57d04.l
