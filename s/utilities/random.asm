; CREDITS
; Posted on EAB
; Author:	Photon of Scoopex
;		https://eab.abime.net/showpost.php?p=679652&postcount=6
; History: 
;		April 2022 FmJ
;		* Remade and added ball X and Y position to the mix in RndW.
;		* Added stack push/pop for d5

; Out:  d0.w
RndW:
	move.l	d5,-(sp)

	move.w	CUSTOM+VHPOSR,d0
	move.b	$bfd800,d5				; Event counter
	and.b	Ball0+hSprBobTopLeftYPos,d5

	move.b	d5,-(sp)				; Shift byte to the left
	move.w	(sp)+,d5
	move.b	$bfd900,d5				; Set event counter
	
	or.b	Ball0+hSprBobTopLeftXPos,d5

	eor.w	d5,d0

	move.l	(sp)+,d5
	rts

; Out:  d0.b
RndB:
	move.l	d5,-(sp)

	move.b	$dff007,d0				;Hpos
	move.b	$bfd800,d5				;event counter

	eor.b	d5,d0

	move.l	(sp)+,d5
	rts