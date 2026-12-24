; ---------------------------------------------------------------------------
; Animation script - checkpoint
; ---------------------------------------------------------------------------
Ani_Checkpoint:	dc.l .nothit
		dc.l .nobulb
		dc.l .hit
.nothit:	dc.b $3F, 0, afEnd
.nobulb:	dc.b $3F, 1, afEnd
.hit:		dc.b 2, 0, 0, afBack, 2
		even