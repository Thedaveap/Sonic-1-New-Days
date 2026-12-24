
; Obj01_Normal:
Obj_FireShield:
		moveq	#0,d0					; clear d0
		move.b	obRoutine(a0),d0			; get current routine number
		move.w	Fire_Index(pc,d0.w),d1			; find appropriate entry in jump table
		jmp	Fire_Index(pc,d1.w)			; jump there
; ===========================================================================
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
		move.w	#ArtTile_Shield,obGfx(a0)
		move.w	#ArtTile_Shield*tile_size,vram_art(a0)	; Used by PLCLoad_Shields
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
		bne.s	.nothighobPriority			; If so, do not update orientation or allow changing of the obPriority obGfx bit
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
; ---------------------------------------------------------------------------

locret_19690:
		rts
; ---------------------------------------------------------------------------

Obj_FireShield_DestroyUnderwater:
;		andi.b	#$8E,obStatus_secondary(a2)	; Sets Status_Shield, Status_FireShield, Status_LtngShield, and Status_BublShield to 0
;		jsr	(AllocateObject).l		; Set up for a new object
;		bne.w	Obj_FireShield_Destroy		; If that can't happen, branch
;		move.l	#Obj_FireShield_Dissipate,(a1)	; Create dissipate object
;		move.w	obX(a0),obX(a1)		; Put it at shields' obX
;		move.w	obY(a0),obY(a1)		; Put it at shields' obY

Obj_FireShield_Destroy:
;		andi.b	#$8E,obStatus_secondary(a2)	; Sets Status_Shield, Status_FireShield, Status_LtngShield, and Status_BublShield to 0
;		move.l	#Obj_InstaShield,(a0)		; Replace the Fire Shield with the Insta-Shield
		rts