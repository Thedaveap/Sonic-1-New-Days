; ----------------------------------------------------------------------------
; Object 1B - Speed booster from CPZ
; ----------------------------------------------------------------------------
speedbooster_boostspeed =	objoff_30
; Sprite_222AC:
SpeedBooster:
	moveq	#0,d0
	move.b	obRoutine(a0),d0
	move.w	Obj1B_Index(pc,d0.w),d1
	jmp	Obj1B_Index(pc,d1.w)
; ===========================================================================
; off_222BA:
Obj1B_Index:
	dc.w Obj1B_Init-Obj1B_Index	; 0
	dc.w Obj1B_Main-Obj1B_Index	; 2
; ---------------------------------------------------------------------------
; word_222BE:
Obj1B_BoosterSpeeds:
	dc.w $1000
	dc.w  $A00
; ===========================================================================
; loc_222C2:
Obj1B_Init:
	addq.b	#2,obRoutine(a0) ; => Obj1B_Main
	move.l	#Map_SpeedBooster,obMap(a0)
	move.w	#ArtTile_SpeedBooster|Tile_Pal4,obGfx(a0)
	ori.b	#4,obRender(a0)
	move.b	#$20,obActWid(a0)
	move.b	#1,obPriority(a0)
	move.b	obSubtype(a0),d0
	andi.w	#2,d0
	move.w	Obj1B_BoosterSpeeds(pc,d0.w),speedbooster_boostspeed(a0)

; loc_222F8:
Obj1B_Main:
	move.b	(v_framecount+1).w,d0
	andi.b	#2,d0
	move.b	d0,obFrame(a0)
	move.w	obX(a0),d0
	move.w	d0,d1
	subi.w	#$10,d0
	addi.w	#$10,d1
	move.w	obY(a0),d2
	move.w	d2,d3
	subi.w	#$10,d2
	addi.w	#$10,d3

	lea	(v_player).w,a1 ; a1=character
	btst	#1,obStatus(a1)
	bne.s	+
	move.w	obX(a1),d4
	cmp.w	d0,d4
	blo.w	+
	cmp.w	d1,d4
	bhs.w	+
	move.w	obY(a1),d4
	cmp.w	d2,d4
	blo.w	+
	cmp.w	d3,d4
	bhs.w	+
	bsr.w	Obj1B_GiveBoost
+
	jmp	(RememberState).l

; ===========================================================================
; sub_22388:
Obj1B_GiveBoost:
	move.w	obVelX(a1),d0
	btst	#0,obStatus(a0)
	beq.s	+
	neg.w	d0 ; d0 = absolute value of character's x velocity
+
	cmpi.w	#$1000,d0		; is the character already going super fast?
	bge.s	Obj1B_GiveBoost_Done	; if yes, branch to not change the speed
	move.w	speedbooster_boostspeed(a0),obVelX(a1)	; make the character go super fast
	bclr	#0,obStatus(a1)	; turn him right
	btst	#0,obStatus(a0)		; was that the correct direction?
	beq.s	+		; if yes, branch
	bset	#0,obStatus(a1)	; turn him left
	neg.w	obVelX(a1)	; make the boosting direction left
+
	move.w	#$F,locktime(a1)	; don't let him turn around for a few frames
	move.w	obVelX(a1),obInertia(a1)	; update his obInertia value
	bclr	#5,obStatus(a1)
; loc_223D8:
Obj1B_GiveBoost_Done:
	move.w	#sfx_Spring,d0 ; spring boing sound
	jmp	(QueueSound2).l
; ===========================================================================
; -------------------------------------------------------------------------------
; sprite obMap
; -------------------------------------------------------------------------------
Map_SpeedBooster:	include "_maps/obj1B.asm"
; ===========================================================================
