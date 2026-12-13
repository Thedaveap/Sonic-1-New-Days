; ---------------------------------------------------------------------------
; Sprite mappings - walls of the special stage
; ---------------------------------------------------------------------------
Map_SSWalls_internal:	mappingsTable
	mappingsTableEntry.w	.straight
	mappingsTableEntry.w	.angled

.straight:	spriteHeader
	spritePiece	-$C, -$C, 3, 3, 0, 0, 0, 0, 0
.straight_End

.angled:	spriteHeader
	spritePiece	-$10, -$10, 4, 4, 0, 0, 0, 0, 0
.angled_End

	even