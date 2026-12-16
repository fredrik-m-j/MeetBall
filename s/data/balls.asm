; No multiplexing - use 3 maps
Breachball0Map:
	dc.l	Spr_Ball0Anim0		; Address to anim index 0 in CHIP ram
	dc.l	Spr_Ball0Anim1		; Address to anim index 1 in CHIP ram
	dc.l	Spr_Ball0Anim2		; Address to anim index 2 in CHIP ram
	dc.l	Spr_Ball0Anim3		; Address to anim index 3 in CHIP ram
	dc.l	Spr_Ball0Anim4		; Address to anim index 4 in CHIP ram
	dc.l	Spr_Ball0Anim5		; Address to anim index 5 in CHIP ram
	dc.l	Spr_Ball0Anim6		; Address to anim index 6 in CHIP ram
	dc.l	Spr_Ball0Anim7		; Address to anim index 7 in CHIP ram
Breachball1Map:
	dc.l	Spr_Ball1Anim0		; Address to anim index 0 in CHIP ram
	dc.l	Spr_Ball1Anim1		; Address to anim index 1 in CHIP ram
	dc.l	Spr_Ball1Anim2		; Address to anim index 2 in CHIP ram
	dc.l	Spr_Ball1Anim3		; Address to anim index 3 in CHIP ram
	dc.l	Spr_Ball1Anim4		; Address to anim index 4 in CHIP ram
	dc.l	Spr_Ball1Anim5		; Address to anim index 5 in CHIP ram
	dc.l	Spr_Ball1Anim6		; Address to anim index 6 in CHIP ram
	dc.l	Spr_Ball1Anim7		; Address to anim index 7 in CHIP ram
Breachball2Map:
	dc.l	Spr_Ball2Anim0		; Address to anim index 0 in CHIP ram
	dc.l	Spr_Ball2Anim1		; Address to anim index 1 in CHIP ram
	dc.l	Spr_Ball2Anim2		; Address to anim index 2 in CHIP ram
	dc.l	Spr_Ball2Anim3		; Address to anim index 3 in CHIP ram
	dc.l	Spr_Ball2Anim4		; Address to anim index 4 in CHIP ram
	dc.l	Spr_Ball2Anim5		; Address to anim index 5 in CHIP ram
	dc.l	Spr_Ball2Anim6		; Address to anim index 6 in CHIP ram
	dc.l	Spr_Ball2Anim7		; Address to anim index 7 in CHIP ram


GenericBallBob:  
	dc.l	0			; hAddress
	dc.l	-1			; hSpriteAnimMap - not used
	dc.l	tBob			; hType
	dc.b	-1			; hIndex - offset into animation map
	dc.b	-1			; hLastIndex - not used
	dc.b	-1			; hMoveIndex - not used
	dc.b	-1			; hMoveLastIndex - not used
	dc.l	-1			; hPlayerScore - not used
	dc.l	-1			; hPlayerBat - not used
	dc.l	0			; hSprBobMaskAddress
	dc.l	DEFAULT_MASK		; hBobBlitMasks

	dc.w	0			; hSprBobTopLeftXPos
	dc.w	0			; hSprBobTopLeftYPos
	dc.w	0			; hSprBobBottomRightXPos
	dc.w	0			; hSprBobBottomRightYPos
	dc.w	0			; hSprBobXCurrentSpeed
	dc.w	0			; hSprBobYCurrentSpeed
	dc.w	0			; hSprBobXSpeed
	dc.w	0			; hSprBobYSpeed
	dc.w	7			; hSprBobHeight
	dc.w	7			; hSprBobWidth
	dc.w	0			; hSprBobAccentCol1
	dc.w	0			; hSprBobAccentCol2
	dc.w	0			; hBobLeftXOffset
	dc.w	0			; hBobRightXOffset
	dc.w	0			; hBobTopYOffset
	dc.w	0			; hBobBottomYOffset
	dc.w	BALL_MODULO		; hBobBlitSrcModulo
	dc.w	BALL_MODULO		; hBobBlitDestModulo
	dc.w	BALL_BLITSIZE		; hBobBlitSize
