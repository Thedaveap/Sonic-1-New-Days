knuxani:	macro anim
		dc.w	anim-AniKnuckles_
		endm

AniKnuckles_:
		knuxani AniKnuckles00
		knuxani AniKnuckles01
		knuxani AniKnuckles02
		knuxani AniKnuckles03
		knuxani AniKnuckles04
		knuxani AniKnuckles05
		knuxani AniKnuckles06
		knuxani AniKnuckles06
		knuxani AniKnuckles07
		knuxani AniKnuckles08
		knuxani AniKnuckles0A
		knuxani AniKnuckles0B
		knuxani AniKnuckles0C
		knuxani AniKnuckles0D
		knuxani AniKnuckles0D
		knuxani AniKnuckles0E
		knuxani AniKnuckles0F
		knuxani AniKnuckles10
		knuxani AniKnuckles11
		knuxani AniKnuckles12
		knuxani AniKnuckles13
		knuxani AniKnuckles14
		knuxani AniKnuckles15
		knuxani AniKnuckles16
		knuxani AniKnuckles17
		knuxani AniKnuckles18
		knuxani AniKnuckles19
		knuxani AniKnuckles1A
		knuxani AniKnuckles1B
		knuxani AniKnuckles1C
		knuxani AniKnuckles1D
		knuxani AniKnuckles1E
		knuxani AniKnuckles09
		knuxani AniKnuckles01
		knuxani AniKnuckles1F
		knuxani AniKnuckles21
		knuxani AniKnuckles22
		knuxani AniKnuckles23
		knuxani AniKnuckles24

AniKnuckles00:	dc.b  $FF,   7,   8,   1,   2,   3,   4,   5,   6, $FF
AniKnuckles01:	dc.b  $FF, $21, $22, $23, $24, $FF, $FF, $FF, $FF, $FF
AniKnuckles02:	dc.b  $FE, $9A, $96, $9A, $97, $9A, $98, $9A, $99, $FF
AniKnuckles03:	dc.b  $FE, $9A, $96, $9A, $97, $9A, $98, $9A, $99, $FF
AniKnuckles04:	dc.b  $FD, $CE, $CF, $D0, $D1, $FF, $FF, $FF, $FF, $FF
AniKnuckles05:	dc.b    5, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56
		dc.b  $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56
		dc.b  $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $D2, $D2, $D2, $D3, $D3, $D3, $D2, $D2, $D2
		dc.b  $D3, $D3, $D3, $D2, $D2, $D2, $D3, $D3, $D3, $D2, $D2, $D2, $D3, $D3, $D3, $D2, $D2, $D2, $D3, $D3
		dc.b  $D3, $D2, $D2, $D2, $D3, $D3, $D3, $D2, $D2, $D2, $D3, $D3, $D3, $D2, $D2, $D2, $D3, $D3, $D3, $D2
		dc.b  $D2, $D2, $D3, $D3, $D3, $D4, $D4, $D4, $D4, $D4, $D7, $D8, $D9, $DA, $DB, $D8, $D9, $DA, $DB, $D8
		dc.b  $D9, $DA, $DB, $D8, $D9, $DA, $DB, $D8, $D9, $DA, $DB, $D8, $D9, $DA, $DB, $D8, $D9, $DA, $DB, $D8
		dc.b  $D9, $DA, $DB, $DC, $DD, $DC, $DD, $DE, $DE, $D8, $D7, $FF
AniKnuckles06:	dc.b    3, $9F, $9F, $A0, $A0, $A1, $A1, $A2, $A2, $A3, $A3, $A4, $A4, $A5, $A5, $A5, $A5, $A5, $A5, $A5
		dc.b  $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A6, $A6, $A6, $A7, $A7, $A7, $A8, $A8, $A9, $A9, $AA, $AA
		dc.b  $FE,   6
AniKnuckles07:	dc.b    5, $D5, $D6, $FE,   1
AniKnuckles08:	dc.b    5, $9B, $9C, $FE,   1
AniKnuckles09:	dc.b    0, $86, $87, $86, $88, $86, $89, $86, $8A, $86, $8B, $FF
AniKnuckles0A:	dc.b    9, $BA, $C5, $C6, $C6, $C6, $C6, $C6, $C6, $C7, $C7, $C7, $C7, $C7, $C7, $C7, $C7, $C7, $C7, $C7
		dc.b  $C7, $FD,   0
AniKnuckles0B:	dc.b   $F, $8F, $FF
AniKnuckles0C:	dc.b    3, $A1, $A1, $A2, $A2, $A3, $A3, $A4, $A4, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $A5
		dc.b  $A5, $A5, $A5, $A5, $A6, $A6, $A6, $A7, $A7, $A7, $A8, $A8, $A9, $A9, $AA, $AA, $FE,   6
AniKnuckles0D:	dc.b    3, $9D, $9E, $9F, $A0, $FD,   0
AniKnuckles0E:	dc.b    7, $C0, $FF
AniKnuckles0F:	dc.b    5, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $C8, $C9, $FF
AniKnuckles10:	dc.b  $2F, $8E, $FD,   0
AniKnuckles11:	dc.b    1, $AE, $AF, $FF
AniKnuckles12:	dc.b   $F, $43, $43, $43, $FE,   1
AniKnuckles13:	dc.b    5, $B1, $B2, $B2, $B2, $B3, $B4, $FE,   1
AniKnuckles14:	dc.b  $13, $91, $FF
AniKnuckles15:	dc.b   $B, $B0, $B0,   3,   4, $FD,   0
AniKnuckles16:	dc.b  $20, $AC, $FF
AniKnuckles17:	dc.b  $20, $AD, $FF
AniKnuckles18:	dc.b  $20, $AB, $FF
AniKnuckles19:	dc.b    9, $8C, $FF
AniKnuckles1A:	dc.b  $40, $8D, $FF
AniKnuckles1B:	dc.b    9, $8C, $FF
AniKnuckles1C:	dc.b  $77,   0, $FF
AniKnuckles1D:	dc.b  $13, $D0, $D1, $FF
AniKnuckles1E:	dc.b    3, $CF, $C8, $C9, $CA, $CB, $FE,   4
AniKnuckles20:	dc.b  $1F, $C0, $FF
AniKnuckles21:	dc.b    7, $CA, $CB, $FE,   1
AniKnuckles22:	dc.b   $F, $CD, $FD,   0
AniKnuckles23:	dc.b   $F, $9C, $FD,   0
AniKnuckles24:	dc.b    7, $B1, $B3, $B3, $B3, $B3, $B3, $B3, $B2, $B3,	$B4, $B3, $FE,   4
AniKnuckles1F:	dc.b    2, $EB, $EB, $EC, $ED, $EC, $ED, $EC, $ED, $EC,	$ED, $EC, $ED, $FD,   0
	even
