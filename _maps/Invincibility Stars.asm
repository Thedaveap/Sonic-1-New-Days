; --------------------------------------------------------------------------------
; Sprite mappings - output from ClownMapEd - MapMacros format
; --------------------------------------------------------------------------------

.offsets:	mappingsTable
	mappingsTableEntry.w	.frame0
	mappingsTableEntry.w	.frame1
	mappingsTableEntry.w	.frame2
	mappingsTableEntry.w	.frame3
	mappingsTableEntry.w	.frame4
	mappingsTableEntry.w	.frame5
	mappingsTableEntry.w	.frame6
	mappingsTableEntry.w	.frame7
	mappingsTableEntry.w	.frame8

.frame0:	spriteHeader
.frame0_End

.frame1:	spriteHeader
	spritePiece -4, -8, 1, 1, 0, 0, 0, 0, 0
.frame1_End

.frame2:	spriteHeader
	spritePiece -4, -8, 1, 1, 1, 0, 0, 0, 0
.frame2_End

.frame3:	spriteHeader
	spritePiece -4, -8, 1, 2, 2, 0, 0, 0, 0
.frame3_End

.frame4:	spriteHeader
	spritePiece -4, -8, 1, 2, 4, 0, 0, 0, 0
.frame4_End

.frame5:	spriteHeader
	spritePiece -4, -8, 1, 2, 6, 0, 0, 0, 0
.frame5_End

.frame6:	spriteHeader
	spritePiece -8, -8, 2, 2, 8, 0, 0, 0, 0
.frame6_End

.frame7:	spriteHeader
	spritePiece -8, -8, 2, 2, 12, 0, 0, 0, 0
.frame7_End

.frame8:	spriteHeader
	spritePiece -16, -16, 4, 4, 16, 0, 0, 0, 0
.frame8_End

	even
