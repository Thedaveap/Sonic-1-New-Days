; ---------------------------------------------------------------------------
; Sprite mappings - Title screen menu that replaces "PRESS START BUTTON"
; ---------------------------------------------------------------------------

Map_PSBMenu_internal:	mappingsTable
	mappingsTableEntry.w	.selection0
	mappingsTableEntry.w	.selection1
	mappingsTableEntry.w	.selection2
	mappingsTableEntry.w	.selection3
	mappingsTableEntry.w	.selection4

.selection0:	spriteHeader	; START GAME
	spritePiece	$0C, $00-$C, 1, 1, $00, 0, 0, 2, 0

	spritePiece	$1C, $00-$C, 4, 1, $01, 0, 0, 2, 0
	spritePiece	$3C, $00-$C, 4, 1, $05, 0, 0, 2, 0
	spritePiece	$5C, $00-$C, 4, 1, $09, 0, 0, 2, 0
	spritePiece	$7C, $00-$C, 4, 1, $0D, 0, 0, 2, 0

	spritePiece	$1C, $0C-$C, 4, 1, $11, 0, 0, 1, 0
	spritePiece	$3C, $0C-$C, 4, 1, $15, 0, 0, 1, 0
	spritePiece	$5C, $0C-$C, 4, 1, $19, 0, 0, 1, 0
	spritePiece	$7C, $0C-$C, 4, 1, $1D, 0, 0, 1, 0

	spritePiece	$1C, $18-$C, 4, 1, $21, 0, 0, 1, 0
	spritePiece	$3C, $18-$C, 4, 1, $25, 0, 0, 1, 0
	spritePiece	$5C, $18-$C, 4, 1, $29, 0, 0, 1, 0
	spritePiece	$7C, $18-$C, 4, 1, $2D, 0, 0, 1, 0

	spritePiece	$1C, $24-$C, 4, 1, $31, 0, 0, 1, 0
	spritePiece	$3C, $24-$C, 4, 1, $35, 0, 0, 1, 0
	spritePiece	$5C, $24-$C, 4, 1, $39, 0, 0, 1, 0
	spritePiece	$7C, $24-$C, 4, 1, $3D, 0, 0, 1, 0
	
	spritePiece	$1C, $30-$C, 4, 1, $41, 0, 0, 1, 0
	spritePiece	$3C, $30-$C, 4, 1, $45, 0, 0, 1, 0
	spritePiece	$5C, $30-$C, 4, 1, $49, 0, 0, 1, 0
	spritePiece	$7C, $30-$C, 4, 1, $4D, 0, 0, 1, 0
.selection0_End

.selection1:	spriteHeader	; LEVEL SELECT
	spritePiece	$0C, $0C-$C, 1, 1, $00, 0, 0, 2, 0

	spritePiece	$1C, $00-$C, 4, 1, $01, 0, 0, 1, 0
	spritePiece	$3C, $00-$C, 4, 1, $05, 0, 0, 1, 0
	spritePiece	$5C, $00-$C, 4, 1, $09, 0, 0, 1, 0
	spritePiece	$7C, $00-$C, 4, 1, $0D, 0, 0, 1, 0

	spritePiece	$1C, $0C-$C, 4, 1, $11, 0, 0, 2, 0
	spritePiece	$3C, $0C-$C, 4, 1, $15, 0, 0, 2, 0
	spritePiece	$5C, $0C-$C, 4, 1, $19, 0, 0, 2, 0
	spritePiece	$7C, $0C-$C, 4, 1, $1D, 0, 0, 2, 0

	spritePiece	$1C, $18-$C, 4, 1, $21, 0, 0, 1, 0
	spritePiece	$3C, $18-$C, 4, 1, $25, 0, 0, 1, 0
	spritePiece	$5C, $18-$C, 4, 1, $29, 0, 0, 1, 0
	spritePiece	$7C, $18-$C, 4, 1, $2D, 0, 0, 1, 0
	
	spritePiece	$1C, $24-$C, 4, 1, $31, 0, 0, 1, 0
	spritePiece	$3C, $24-$C, 4, 1, $35, 0, 0, 1, 0
	spritePiece	$5C, $24-$C, 4, 1, $39, 0, 0, 1, 0
	spritePiece	$7C, $24-$C, 4, 1, $3D, 0, 0, 1, 0
	
	spritePiece	$1C, $30-$C, 4, 1, $41, 0, 0, 1, 0
	spritePiece	$3C, $30-$C, 4, 1, $45, 0, 0, 1, 0
	spritePiece	$5C, $30-$C, 4, 1, $49, 0, 0, 1, 0
	spritePiece	$7C, $30-$C, 4, 1, $4D, 0, 0, 1, 0
.selection1_End

.selection2:	spriteHeader	; CREDITS
	spritePiece	$0C, $18-$C, 1, 1, $00, 0, 0, 2, 0

	spritePiece	$1C, $00-$C, 4, 1, $01, 0, 0, 1, 0
	spritePiece	$3C, $00-$C, 4, 1, $05, 0, 0, 1, 0
	spritePiece	$5C, $00-$C, 4, 1, $09, 0, 0, 1, 0
	spritePiece	$7C, $00-$C, 4, 1, $0D, 0, 0, 1, 0

	spritePiece	$1C, $0C-$C, 4, 1, $11, 0, 0, 1, 0
	spritePiece	$3C, $0C-$C, 4, 1, $15, 0, 0, 1, 0
	spritePiece	$5C, $0C-$C, 4, 1, $19, 0, 0, 1, 0
	spritePiece	$7C, $0C-$C, 4, 1, $1D, 0, 0, 1, 0

	spritePiece	$1C, $18-$C, 4, 1, $21, 0, 0, 2, 0
	spritePiece	$3C, $18-$C, 4, 1, $25, 0, 0, 2, 0
	spritePiece	$5C, $18-$C, 4, 1, $29, 0, 0, 2, 0
	spritePiece	$7C, $18-$C, 4, 1, $2D, 0, 0, 2, 0
	
	spritePiece	$1C, $24-$C, 4, 1, $31, 0, 0, 1, 0
	spritePiece	$3C, $24-$C, 4, 1, $35, 0, 0, 1, 0
	spritePiece	$5C, $24-$C, 4, 1, $39, 0, 0, 1, 0
	spritePiece	$7C, $24-$C, 4, 1, $3D, 0, 0, 1, 0
	
	spritePiece	$1C, $30-$C, 4, 1, $41, 0, 0, 1, 0
	spritePiece	$3C, $30-$C, 4, 1, $45, 0, 0, 1, 0
	spritePiece	$5C, $30-$C, 4, 1, $49, 0, 0, 1, 0
	spritePiece	$7C, $30-$C, 4, 1, $4D, 0, 0, 1, 0
.selection2_End


.selection3:	spriteHeader	; CREDITS
	spritePiece	$0C, $24-$C, 1, 1, $00, 0, 0, 2, 0

	spritePiece	$1C, $00-$C, 4, 1, $01, 0, 0, 1, 0
	spritePiece	$3C, $00-$C, 4, 1, $05, 0, 0, 1, 0
	spritePiece	$5C, $00-$C, 4, 1, $09, 0, 0, 1, 0
	spritePiece	$7C, $00-$C, 4, 1, $0D, 0, 0, 1, 0

	spritePiece	$1C, $0C-$C, 4, 1, $11, 0, 0, 1, 0
	spritePiece	$3C, $0C-$C, 4, 1, $15, 0, 0, 1, 0
	spritePiece	$5C, $0C-$C, 4, 1, $19, 0, 0, 1, 0
	spritePiece	$7C, $0C-$C, 4, 1, $1D, 0, 0, 1, 0

	spritePiece	$1C, $18-$C, 4, 1, $21, 0, 0, 1, 0
	spritePiece	$3C, $18-$C, 4, 1, $25, 0, 0, 1, 0
	spritePiece	$5C, $18-$C, 4, 1, $29, 0, 0, 1, 0
	spritePiece	$7C, $18-$C, 4, 1, $2D, 0, 0, 1, 0
	
	spritePiece	$1C, $24-$C, 4, 1, $31, 0, 0, 2, 0
	spritePiece	$3C, $24-$C, 4, 1, $35, 0, 0, 2, 0
	spritePiece	$5C, $24-$C, 4, 1, $39, 0, 0, 2, 0
	spritePiece	$7C, $24-$C, 4, 1, $3D, 0, 0, 2, 0
	
	spritePiece	$1C, $30-$C, 4, 1, $41, 0, 0, 1, 0
	spritePiece	$3C, $30-$C, 4, 1, $45, 0, 0, 1, 0
	spritePiece	$5C, $30-$C, 4, 1, $49, 0, 0, 1, 0
	spritePiece	$7C, $30-$C, 4, 1, $4D, 0, 0, 1, 0
.selection3_End

.selection4:	spriteHeader	; CREDITS
	spritePiece	$0C, $30-$C, 1, 1, $00, 0, 0, 2, 0

	spritePiece	$1C, $00-$C, 4, 1, $01, 0, 0, 1, 0
	spritePiece	$3C, $00-$C, 4, 1, $05, 0, 0, 1, 0
	spritePiece	$5C, $00-$C, 4, 1, $09, 0, 0, 1, 0
	spritePiece	$7C, $00-$C, 4, 1, $0D, 0, 0, 1, 0

	spritePiece	$1C, $0C-$C, 4, 1, $11, 0, 0, 1, 0
	spritePiece	$3C, $0C-$C, 4, 1, $15, 0, 0, 1, 0
	spritePiece	$5C, $0C-$C, 4, 1, $19, 0, 0, 1, 0
	spritePiece	$7C, $0C-$C, 4, 1, $1D, 0, 0, 1, 0

	spritePiece	$1C, $18-$C, 4, 1, $21, 0, 0, 1, 0
	spritePiece	$3C, $18-$C, 4, 1, $25, 0, 0, 1, 0
	spritePiece	$5C, $18-$C, 4, 1, $29, 0, 0, 1, 0
	spritePiece	$7C, $18-$C, 4, 1, $2D, 0, 0, 1, 0
	
	spritePiece	$1C, $24-$C, 4, 1, $31, 0, 0, 1, 0
	spritePiece	$3C, $24-$C, 4, 1, $35, 0, 0, 1, 0
	spritePiece	$5C, $24-$C, 4, 1, $39, 0, 0, 1, 0
	spritePiece	$7C, $24-$C, 4, 1, $3D, 0, 0, 1, 0
	
	spritePiece	$1C, $30-$C, 4, 1, $41, 0, 0, 2, 0
	spritePiece	$3C, $30-$C, 4, 1, $45, 0, 0, 2, 0
	spritePiece	$5C, $30-$C, 4, 1, $49, 0, 0, 2, 0
	spritePiece	$7C, $30-$C, 4, 1, $4D, 0, 0, 2, 0
.selection4_End
	even