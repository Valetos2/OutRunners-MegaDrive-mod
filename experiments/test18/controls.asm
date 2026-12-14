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
 btst #7,$ff8082
 beq.s .title
 cmpi.l #$71e8,$ff809a
 beq.s .pending
 cmpi.l #$730a,$ff809a
 bne.s .attract
.pending:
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
 cmpi.b #2,$ff827c
 beq.s .qr_start
 btst #7,$ff8082
 beq.w .objects
.qr_start:
 ; Do not process the same edge again in $3A78 (120 frame hold).
 bclr #7,$ff8082
 move.b #1,$ff827c
 btst #7,$ffb842
 bne.s .already
 jsr $3aa2.l
.already:
 clr.w $ffb834
 rts
.objects:
 ; Only the live race generates scroll banks. Results call $808 and
 ; wait inside $86E before main_tail can run. Never block that wait.
 cmpi.l #$ace0,$ffff809a.w
 seq $ffff826f.w
 jmp $3aa.w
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

 ; SEGA fades for several frames inside $4490 without normal input.
sega_fade_wait:
 jsr $86e.w
 jsr $884.w
 btst #7,$ffff8080.w
 beq.s .resume
 move.b #1,$ffff827c.w
.resume:
 jmp $b06.w

; During title waits, sample TH only on frames without the normal read.
; Leave all regular input edges intact for the cheat code.
sample_start:
 lea $a10003,a0
 move.b #0,(a0)
 nop
 nop
 nop
 nop
 move.b (a0),d0
 move.b #$40,(a0)
 btst #5,d0
 rts
title_wait:
 cmpi.w #4,$ffff8098.w
 bls.s .out
 tst.b $ffffb714.w
 bne.s .out
 cmpi.l #$730a,$ffff809a.w
 beq.s .read
 cmpi.l #$76b2,$ffff809a.w
 bne.s .out
.read:
 bsr.s sample_start
 bne.s .out
 move.b #1,$ffff827c.w
.out:
 rts
