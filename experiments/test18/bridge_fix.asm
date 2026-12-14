bridge_clip:
 cmpi.l #$14ac5c,$18(a5)
 beq.s .pass
 cmpi.l #$14ac8c,$18(a5)
 beq.s .pass
 cmpi.w #$80,d1
 bcs.s .reject
 cmpi.w #$1c0,d1
 bcc.s .reject
.pass:
 jmp $1025e.l
.reject:
 jmp $10276.l
