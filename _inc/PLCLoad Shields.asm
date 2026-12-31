PLCLoad_Shields:
		moveq	#0,d0
		move.b	obFrame(a0),d0
		cmp.b	shield_prev_frame(a0),d0
		beq.s	locret_199E8
		move.b	d0,shield_prev_frame(a0)
<<<<<<< Updated upstream
		movea.l	shield_plc(a0),a2
=======
<<<<<<< HEAD
		lea	(shield_plc).l,a2
=======
		movea.l	shield_plc(a0),a2
>>>>>>> 42a0dc4b618d7141990692f694d681e5acdaa3c4
>>>>>>> Stashed changes
		move.l	shield_art(a0),d6				; load uncompressed graphics pointer to d6
		move.w	vram_art,d4
		jsr	(LoadDynPLC).l				; load DPLCs
		
locret_199E8:
		jmp	(DisplaySprite).l
; End of function PLCLoad_Shields