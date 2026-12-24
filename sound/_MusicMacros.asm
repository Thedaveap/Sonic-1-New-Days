PlayAudio: macro sound
		move.w	#sound,d0				; set sound
		jmp	(QueueSound2).l				; play it
	endm