; ---------------------------------------------------------------------------
; Animation script - Sonic on the title screen
; ---------------------------------------------------------------------------

Ani_TSon:	dc.w .titlesonic-Ani_TSon

.titlesonic:	dc.b 7
		dc.b 1, 2, 3, 4, 5, 6 ; popping up
		dc.b 7, 8 ; finger wagging loop
		dc.b afBack, 2
		even
