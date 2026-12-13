; ===========================================================================
; ---------------------------------------------------------------------------
; Object 03 - Fire Shield
; ---------------------------------------------------------------------------

vram_art:	equ $32
shield_plc:	equ $34
shield_art:	equ $36
shield_prev_frame:	equ $38

Obj_FireShield:
		moveq	#0,d0					; clear d0
		move.b	obRoutine(a0),d0			; get current routine number
		move.w	Fire_Index(pc,d0.w),d1			; find appropriate entry in jump table
		jmp	Fire_Index(pc,d1.w)			; jump there
; ===========================================================================
; Obj01_Index:
Fire_Index:	dc.w Obj_FireShield_Init-Fire_Index			; 0 - object init
		dc.w Obj_FireShield_Main-Fire_Index			; 2 - main mode
; ===========================================================================

Obj_FireShield_Init:
		move.l	#Map_FireShield,obMap(a0)
		move.l	#DPLC_FireShield,shield_plc(a0)				; Used by PLCLoad_Shields
		move.l	#ArtUnc_FireShield,shield_art(a0)			; Used by PLCLoad_Shields
		move.b	#4,obRender(a0)
		move.b	#1,obPriority(a0)
		move.b	#$18,obActWid(a0)
;		move.b	#$18,height_pixels(a0)
		move.w	#ArtTile_Shield,obGfx(a0)
		move.w	#ArtTile_Shield*$20,vram_art(a0)	; Used by PLCLoad_Shields
		btst	#7,(v_player+obGfx).w
		beq.s	loc_195F0
		bset	#7,obGfx(a0)

loc_195F0:
		move.w	#1,obAnim(a0)				; Clear obAnim and set prev_obAnim to 1
		move.b	#-1,shield_prev_frame(a0)		; Reset shield_prev_frame (used by PLCLoad_Shields)
		addq.b	#2,obRoutine(a0)

Obj_FireShield_Main:
		tst.b	(v_invinc).w	; Is player invincible?
		bne.w	locret_19690				; If so, do not display and do not update variables
		cmpi.b	#$1C,(v_player+obAnim).w				; Is player in their 'blank' obAnimation?
		beq.s	locret_19690				; If so, do not display and do not update variables
		tst.b	(v_shield).w	; Should the player still have a shield?
		beq.w	Obj_FireShield_Destroy			; If not, change to Insta-Shield
		btst	#6,(v_player+obStatus).w		; Is player underwater?
		bne.s	Obj_FireShield_DestroyUnderwater	; If so, branch
		move.w	(v_player+obX).w,obX(a0)
		move.w	(v_player+obY).w,obY(a0)
		tst.b	obAnim(a0)				; Is shield in its 'dashing' state?
		bne.s	.nothighobPriority			; If so, do not update orientation or allow changing of the obPriority art_tile bit
		move.b	(v_player+obStatus).w,obStatus(a0)			; Inherit obStatus
		andi.b	#1,obStatus(a0)				; Limit inheritance to 'orientation' bit
		andi.w	#$7FFF,obGfx(a0)
		tst.w	(v_player+obGfx).w
		bpl.s	.nothighobPriority
		ori.w	#$8000,obGfx(a0)

	.nothighobPriority:
		lea	(Ani_FireShield).l,a1
		jsr	(AnimateSprite).l
		move.b	#1,obPriority(a0)		; Layer shield over player sprite
		cmpi.b	#$F,obFrame(a0)		; Are these the frames that display in front of the player?
		blo.s	.overplayer			; If so, branch
		move.b	#4,obPriority(a0)		; If not, layer shield behind player sprite

	.overplayer:
		bsr.w	PLCLoad_Shields
		jmp	(DisplaySprite).l
; ---------------------------------------------------------------------------

locret_19690:
		rts
; ---------------------------------------------------------------------------

Obj_FireShield_DestroyUnderwater:
;		andi.b	#$8E,obStatus_secondary(a2)	; Sets obStatus_Shield, obStatus_FireShield, obStatus_LtngShield, and obStatus_BublShield to 0
;		jsr	(AllocateObject).l		; Set up for a new object
;		bne.w	Obj_FireShield_Destroy		; If that can't happen, branch
;		move.l	#Obj_FireShield_Dissipate,(a1)	; Create dissipate object
;		move.w	obX(a0),obX(a1)		; Put it at shields' obX
;		move.w	obY(a0),obY(a1)		; Put it at shields' obY

Obj_FireShield_Destroy:
;		andi.b	#$8E,obStatus_secondary(a2)	; Sets obStatus_Shield, obStatus_FireShield, obStatus_LtngShield, and obStatus_BublShield to 0
;		move.l	#Obj_InstaShield,(a0)		; Replace the Fire Shield with the Insta-Shield
		rts
		
Ani_FireShield:
		dc.w byte_19A06-Ani_FireShield
		dc.w byte_19A1A-Ani_FireShield
byte_19A06:	dc.b    1,   0,  $F,   1, $10,   2, $11,   3, $12,   4, $13,   5, $14,   6, $15,   7, $16,   8,	$17, $FF
byte_19A1A:	dc.b    1,   9,  $A,  $B,  $C,  $D,  $E,   9,  $A,  $B,  $C,  $D,  $E, $FD,   0
		even

PLCLoad_Shields:
		moveq	#0,d0
		move.b	obFrame(a0),d0
		cmp.b	shield_prev_frame(a0),d0
		beq.s	locret_199E8
		move.b	d0,shield_prev_frame(a0)
		movea.l	shield_plc(a0),a2
		add.w	d0,d0
		adda.w	(a2,d0.w),a2
		move.w	(a2)+,d5
		subq.w	#1,d5
		bmi.s	locret_199E8
		move.w	vram_art(a0),d4

PLCLoad_Shields_ReadEntry:
		moveq	#0,d1
		move.w	(a2)+,d1
		move.w	d1,d3
		lsr.w	#8,d3
		andi.w	#$F0,d3
		addi.w	#$10,d3
		andi.w	#$FFF,d1
		lsl.l	#5,d1
		add.l	shield_art(a0),d1
		move.w	d4,d2
		add.w	d3,d4
		add.w	d3,d4
		jsr	(Add_To_DMA_Queue).l
		dbf	d5,PLCLoad_Shields_ReadEntry

locret_199E8:
		rts
; End of function PLCLoad_Shields
