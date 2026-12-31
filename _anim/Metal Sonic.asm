metalani:	macro anim
		dc.w	anim-MetalAniData
		endm

MetalAniData:
	metalani	MetalAni_Walk	;  0 ;   0
	metalani	MetalAni_Run		;  1 ;   1
	metalani	MetalAni_Roll	;  2 ;   2
	metalani	MetalAni_Roll2	;  3 ;   3
	metalani	MetalAni_Push	;  4 ;   4
	metalani	MetalAni_Wait	;  5 ;   5
	metalani	MetalAni_Balance	;  6 ;   6
	metalani	MetalAni_Balance	;  6 ;   6
	metalani	MetalAni_LookUp	;  7 ;   7
	metalani	MetalAni_Duck	;  8 ;   8
	metalani	MetalAni_Dummy1	; 10 ;  $A
	metalani	MetalAni_Dummy2	; 11 ;  $B
	metalani	MetalAni_Dummy3	; 12 ;  $C
	metalani	MetalAni_Dummy3	; 12 ;  $C
	metalani	MetalAni_Stop	; 13 ;  $D
	metalani	MetalAni_Float	; 14 ;  $E
	metalani	MetalAni_Float2	; 15 ;  $F
	metalani	MetalAni_Spring	; 16 ; $10
	metalani	MetalAni_Hang	; 17 ; $11
	metalani	MetalAni_Blink	; 18 ; $12
	metalani	MetalAni_Blink2	; 19 ; $13
	metalani	MetalAni_Hang2	; 20 ; $14
	metalani	MetalAni_Bubble	; 21 ; $15
	metalani	MetalAni_DeathBW	; 22 ; $16
	metalani	MetalAni_Drown	; 23 ; $17
	metalani	MetalAni_Death	; 24 ; $18
	metalani  MetalAni_Hurt	; 25 ; $19
	metalani	MetalAni_Hurt2	; 26 ; $1A
	metalani	MetalAni_Slide	; 27 ; $1B
	metalani	MetalAni_Blank	; 28 ; $1C
	metalani	MetalAni_Dummy4	; 29 ; $1D
	metalani	MetalAni_Dummy5	; 30 ; $1E
	metalani	MetalAni_Spindash	;  9 ;   9
	metalani	MetalAni_HaulAss	; 31 ; $1F
	metalani	MetalAni_Fly		; 32 ; $20
	metalani	MetalAni_Fall	;  5 ;   5

MetalAni_Walk:	dc.b $FF,4,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
	even
MetalAni_Run:	dc.b $FF,$2E,$2F,$30,$31,$FF,$FF,$FF,$FF,$FF
	even
MetalAni_Roll:	dc.b   1,$18,$19,$18,$1A,$18,$1B,$18,$1C,$FF
	even
MetalAni_Roll2:	dc.b   1,$19,$1A,$18,$1B,$1C,$18,$FF
	even
MetalAni_Push:	dc.b $FD,$63,$64,$65,$66,$FF,$FF,$FF,$FF,$FF
	even
MetalAni_Wait:	dc.b   7,  1,  1,  1,  1,  1,  1,  1,  1,  1,  1,  3,  2,  1,  1,  1
		dc.b   1,  1,  1,  1,  1,  3,  2,  1,  1,  1,  1,  1,  1,  1,  1,  1
		dc.b   5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5,  5
		dc.b   6,  7,  8,  7,  8,  7,  8,  7,  8,  7,  8,  6,$FE,$1C
	even
MetalAni_Balance:	dc.b   9,$69,$69,$6A,$6A,$69,$69,$6A,$6A,$69,$69,$6A,$6A,$69,$69,$6A
			dc.b $6A,$69,$69,$6A,$6A,$69,$6A,$FF
	even
MetalAni_LookUp:	dc.b $3F,  4,$FF
	even
MetalAni_Duck:		dc.b $3F,$5B,$FF
	even
MetalAni_Spindash:	dc.b   0,$60,$61,$62,$FF
	even
MetalAni_Dummy1:	dc.b $3F,$82,$FF
	even
MetalAni_Dummy2:	dc.b   7,  8,  8,  9,$FD,  5
	even
MetalAni_Dummy3:	dc.b   7,  9,$FD,  5
	even
MetalAni_Stop:		dc.b   7,$67,$68,$67,$68,$FD,  0
	even
MetalAni_Float:		dc.b   9,$6E,$73,$FF
	even
MetalAni_Float2:	dc.b   9,$6E,$6F,$70,$71,$72,$FF
	even
MetalAni_Spring:	dc.b   3,$59,$5A,$59,$5A,$59,$5A,$59,$5A,$59,$5A,$59,$5A,$FD,  18
	even
MetalAni_Hang:		dc.b   5,$6C,$6D,$FF
	even
MetalAni_Blink:		dc.b  $F,  1,  2,  3,$FE,  1
	even
MetalAni_Blink2:	dc.b  $F,  1,  2,$FE,  1
	even
MetalAni_Hang2:		dc.b $13,$85,$86,$FF
	even
MetalAni_Bubble:	dc.b  $B,$74,$74,$12,$13,$FD,  0
	even
MetalAni_DeathBW:	dc.b $20,$5D,$FF
	even
MetalAni_Drown:		dc.b $2F,$5D,$FF
	even
MetalAni_Death:		dc.b   3,$5D,$FF
	even
MetalAni_Hurt:		dc.b   3,$5D,$FF
	even
MetalAni_Hurt2:		dc.b   3,$5C,$FF
	even
MetalAni_Slide:		dc.b   9,$6B,$5C,$FF
	even
MetalAni_Blank:		dc.b $77,  0,$FD,  0
	even
MetalAni_Dummy4:	dc.b   3,  1,  2,  3,  4,  5,  6,  7,  8,$FF
	even
MetalAni_Dummy5:	dc.b   3,  1,  2,  3,  4,  5,  6,  7,  8,$FF
	even
MetalAni_HaulAss:	dc.b $FF,$32,$33,$FF
			dc.b $FF,$FF,$FF,$FF,$FF,$FF
	even
MetalAni_Fly:		dc.b   1,$5E,$5F,$FF
	even
MetalAni_Fall:		dc.b   1,$8B,$8C,$FF
	even