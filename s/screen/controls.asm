InitControlscreen:
	lea		Bat0,a1
	bsr		EnableMenuBat

	; Default to joystick controls and player 0
	clr.b	Player0Enabled(a5)

	IFD		ENABLE_DEBUG_PLAYERS
	clr.b	Player1Enabled(a5)		; All CONTROL_JOYSTICK
	clr.b	Player2Enabled(a5)
	clr.b	Player3Enabled(a5)
	ENDIF

	jsr		ResetPlayers
	bsr		ResetBalls
	move.l	#Spr_Ball0,Ball0
	bsr		MoveBall0ToOwner

	bsr		ClearBackscreen
	bsr		DrawControlscreenButtons
	bsr		DrawControlscreenBats
	bsr		DrawControlscreenBallspeed
	bsr		DrawControlscreenRampup
	bsr		DrawControlscreenControlsText
	bsr 	DrawControlscreenFireToStartText
	bsr 	DrawControlscreenCurrentControls

	bsr		AppendControlsCopper
	lea		Copper_MISC,a1
	jsr		LoadCopper

	rts

ShowControlscreen:
	bsr		InitControlscreen
	bsr		AwaitAllFirebuttonsReleased

	clr.b	Game_VblCount(a5)

.controlsFrame
	cmpi.b	#1,Game_VblCount(a5)
	blt		.controlsFrame			; Wait for VBL
	bhi		.frameOverrun

	tst.b	KeyArray+KEY_ESCAPE		; Exit controls on ESC?
	bne		.escape

	bsr		CheckPlayerSelectionKeys
	bsr		CheckBallspeedKey
	bsr		CheckBallspeedIncreaseKey

	lea		Ball0,a2
	jsr		MoveBallSprite
	bsr		MenuPlayerUpdates
	bsr		CheckFirebuttons
	tst.b	d0						; Start game?
	beq		.start

; frameDone
	clr.b	Game_VblCount(a5)
	IFD		RASTERMONITOR
	move.w	#$000,$dff180
	ENDIF
	bra		.controlsFrame

.start
	move.b	#USERINTENT_PLAY,UserIntentState(a5)	; Game is on!

	lea		Copper_MISC,a0
	lea		hColor00(a0),a0
	move.l	a0,-(sp)
	bsr		GfxAndMusicFadeOut
	move.l	(sp)+,a0
	
	WAITVBL

	jsr		ResetFadePalette
	bra		.exitScreen

.escape
	move.b	#USERINTENT_QUIT,UserIntentState(a5)

	lea		Copper_MISC,a0
	lea		hColor00(a0),a0
	move.l	a0,-(sp)
	jsr		SimpleFadeOut
	move.l	(sp)+,a0

	WAITVBL

	jsr		ResetFadePalette

	bra		.exitScreen

.frameOverrun
	clr.b	Game_VblCount(a5)		; Clear it to wait for next VBL interrupt
	IFD		ENABLE_RASTERMONITOR
	move.w	$f00,COLOR00(a6)
	ENDIF
	bra		.controlsFrame

.exitScreen
	rts

DrawControlscreenControlsText:
	movem.l	d5-d6/a2,-(sp)

	lea		CONTROLS1_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*120*4)+14(a2),a2
	moveq	#RL_SIZE-14,d5
	move.w	#(64*8*4)+7,d6
	bsr		DrawStringBuffer

	moveq	#2,d0					; Finetune
	bsr		BlitShiftRight

	movem.l	(sp)+,d5-d6/a2
	rts
DrawControlscreenFireToStartText:
	movem.l	d5-d6/a2/a5,-(sp)

	lea		CONTROLS2_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*130*4)+15(a2),a2
	moveq	#RL_SIZE-14,d5
	move.w	#(64*8*4)+7,d6

	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6/a2/a5
	rts

ClearControlscreenPlayer0Text:
	move.l  GAMESCREEN_BackPtr(a5),a0
	lea		(RL_SIZE*147*4)+28(a0),a0
	moveq	#RL_SIZE-12,d0
	move.w	#(64*24*4)+6,d1

	bsr		ClearBlitWords
	rts
ClearControlscreenPlayer1Text:
	move.l  GAMESCREEN_BackPtr(a5),a0
	lea		(RL_SIZE*147*4)+2(a0),a0
	moveq	#RL_SIZE-12,d0
	move.w	#(64*28*4)+6,d1

	bsr		ClearBlitWords
	rts
ClearControlscreenPlayer2Text:
	move.l  GAMESCREEN_BackPtr(a5),a0
	add.l	#(RL_SIZE*212*4)+22,a0
	moveq	#RL_SIZE-14,d0
	move.w	#(64*28*4)+7,d1

	bsr		ClearBlitWords
	rts
ClearControlscreenPlayer3Text:
	move.l  GAMESCREEN_BackPtr(a5),a0
	lea		(RL_SIZE*19*4)+22(a0),a0
	moveq	#RL_SIZE-14,d0
	move.w	#(64*28*4)+7,d1

	bsr		ClearBlitWords
	rts

DrawControlscreenPlayer0Joy:
	movem.l	d5/d6/a2,-(sp)

	lea		JOY1_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*148*4)+28+RL_SIZE(a2),a2
	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6
	bsr		DrawStringBuffer

	moveq	#3,d0					; Finetune
	bsr		BlitShiftRight

	move.l  GAMESCREEN_BackPtr(a5),a2 ; Fill background
	lea		(RL_SIZE*147*4)+28(a2),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*10*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	movem.l	(sp)+,d5/d6/a2
	rts
DrawControlscreenPlayer1Joy:
	movem.l	d5/d6/a2,-(sp)

	lea		JOY0_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*148*4)+RL_SIZE+2(a2),a2
	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6
	bsr		DrawStringBuffer

	moveq	#3,d0					; Finetune
	bsr		BlitShiftRight

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	lea		(RL_SIZE*147*4)+2(a2),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*10*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	movem.l	(sp)+,d5/d6/a2
	rts
DrawControlscreenPlayer2Joy:
	movem.l	d5/d6/a2,-(sp)

	lea		JOY2_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1
	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l 	#(RL_SIZE*213*4)+22+RL_SIZE,a2
	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6
	bsr		DrawStringBuffer

	moveq	#3,d0					; Finetune
	bsr		BlitShiftRight

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	add.l	#(RL_SIZE*212*4)+22,a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*10*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	move.l  GAMESCREEN_BackPtr(a5),a2	; Shift
	add.l	#(RL_SIZE*212*4)+22,a2
	moveq	#5,d0
	move.w	#RL_SIZE-12,d5
	move.w	#(64*12*4)+6,d6
	bsr		BlitShiftRight

	movem.l	(sp)+,d5/d6/a2
	rts
DrawControlscreenPlayer3Joy:
	movem.l	d5/d6/a2,-(sp)

	lea		JOY3_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*20*4)+22+RL_SIZE(a2),a2
	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6
	bsr		DrawStringBuffer

	moveq	#3,d0					; Finetune
	bsr		BlitShiftRight

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	lea		(RL_SIZE*19*4)+22(a2),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*10*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	move.l  GAMESCREEN_BackPtr(a5),a2	; Shift
	lea		(RL_SIZE*19*4)+22(a2),a2
	moveq	#5,d0
	move.w	#RL_SIZE-12,d5
	move.w	#(64*12*4)+6,d6
	bsr		BlitShiftRight

	movem.l	(sp)+,d5/d6/a2
	rts

DrawControlscreenPlayer0UpArrow:
	lea		FONT,a0
	lea		("Z"+2)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*100*4)+39(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2   ; Clear opposite arrow
	lea		(RL_SIZE*148*4)+39(a2),a2
	CHRCLR81	a2,40
	rts
DrawControlscreenPlayer0DownArrow:
	lea		FONT,a0
	lea		("Z"+3)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*148*4)+39(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*100*4)+39(a2),a2
	CHRCLR81	a2,40
	rts
ClearControlscreenPlayer0Arrows:
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*100*4)+39(a2),a2
	CHRCLR81	a2,40
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*148*4)+39(a2),a2
	CHRCLR81	a2,40
	rts

DrawControlscreenPlayer1UpArrow:
	lea		FONT,a0
	lea		("Z"+2)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		RL_SIZE*100*4(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2   ; Clear opposite arrow
	lea		RL_SIZE*148*4(a2),a2
	CHRCLR81	a2,40
	rts
DrawControlscreenPlayer1DownArrow:
	lea		FONT,a0
	lea		("Z"+3)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		RL_SIZE*148*4(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		RL_SIZE*100*4(a2),a2
	CHRCLR81	a2,40
	rts
ClearControlscreenPlayer1Arrows:
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		RL_SIZE*100*4(a2),a2
	CHRCLR81	a2,40
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		RL_SIZE*148*4(a2),a2
	CHRCLR81	a2,40
	rts

DrawControlscreenPlayer2LeftArrow:
	lea		FONT,a0
	lea		("Z"+1)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l	#(RL_SIZE*248*4)+16,a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2   ; Clear opposite arrow
	add.l	#(RL_SIZE*248*4)+23,a2
	CHRCLR81	a2,40
	rts
DrawControlscreenPlayer2RightArrow:
	lea		FONT,a0
	lea		("Z"+4)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l	#(RL_SIZE*248*4)+23,a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l	#(RL_SIZE*248*4)+16,a2
	CHRCLR81	a2,40
	rts
ClearControlscreenPlayer2Arrows:
	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l	#(RL_SIZE*248*4)+16,a2
	CHRCLR81	a2,40
	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l	#(RL_SIZE*248*4)+23,a2
	CHRCLR81	a2,40
	rts

DrawControlscreenPlayer3LeftArrow:
	lea		FONT,a0
	lea		("Z"+1)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*4)+16(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2   ; Clear opposite arrow
	lea		(RL_SIZE*4)+23(a2),a2
	CHRCLR81	a2,40
	rts
DrawControlscreenPlayer3RightArrow:
	lea		FONT,a0
	lea		("Z"+4)-$20(a0),a0

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*4)+23(a2),a2
	bsr		DrawSinglePlaneChar
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*4)+16(a2),a2
	CHRCLR81	a2,40
	rts
ClearControlscreenPlayer3Arrows:
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*4)+16(a2),a2
	CHRCLR81	a2,40
	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*4)+23(a2),a2
	CHRCLR81	a2,40
	rts


DrawControlscreenPlayer1Keys:
	movem.l	d5-d6/a2,-(sp)

	lea		UP_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"1",-1(a1)
	clr.b	(a1)

	moveq	#RL_SIZE-12,d5
	move.w	#(64*8*4)+6,d6

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*148*4)+RL_SIZE+1(a2),a2
	bsr		DrawStringBuffer		; Up

	moveq	#5,d0					; Finetune
	bsr		BlitShiftRight

	lea		DOWN_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"Q",-1(a1)
	clr.b	(a1)

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*156*4)+RL_SIZE+1(a2),a2
	bsr		DrawStringBuffer		; Down
   
	moveq	#5,d0					; Finetune
	bsr		BlitShiftRight

	lea		FIRE_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	lea		LSHIFT_STR,a0
	subq.l	#1,a1
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*164*4)+RL_SIZE+1(a2),a2
	bsr		DrawStringBuffer		; Fire

	moveq	#5,d0					; Finetune
	bsr		BlitShiftRight

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	lea		(RL_SIZE*147*4)+2(a2),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*26*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	movem.l	(sp)+,d5/d6/a2
	rts

DrawControlscreenPlayer2Keys:
	movem.l	d5-d6/a2,-(sp)

	lea		LEFT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"K",-1(a1)
	clr.b	(a1)

	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6

	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l 	#(RL_SIZE*213*4)+22+RL_SIZE,a2
	bsr		DrawStringBuffer		; Left

	lea		RIGHT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"L",-1(a1)
	clr.b	(a1)

	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l 	#(RL_SIZE*221*4)+22+RL_SIZE,a2
	bsr		DrawStringBuffer		; Right

	lea		FIRE_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	lea		RAMIGA_STR,a0
	subq.l	#1,a1
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a2
	add.l 	#(RL_SIZE*229*4)+22+RL_SIZE,a2
	bsr		DrawStringBuffer		; Fire

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	add.l	#(RL_SIZE*212*4)+22,a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*26*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	move.l  GAMESCREEN_BackPtr(a5),a2	; Shift
	add.l	#(RL_SIZE*212*4)+22,a2
	moveq	#5,d0
	move.w	#RL_SIZE-12,d5
	move.w	#(64*28*4)+6,d6
	bsr		BlitShiftRight

	movem.l	(sp)+,d5/d6/a2
	rts

DrawControlscreenPlayer3Keys:
	movem.l	d5-d6/a2,-(sp)

	lea		LEFT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"Z",-1(a1)
	clr.b	(a1)

	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*20*4)+22+RL_SIZE(a2),a2
	bsr		DrawStringBuffer		; Left

	lea		RIGHT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.b	#"X",-1(a1)
	clr.b	(a1)

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*28*4)+22+RL_SIZE(a2),a2
	bsr		DrawStringBuffer		; Right

	lea		FIRE_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	lea		LAMIGA_STR,a0
	subq.l	#1,a1
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a2
	lea		(RL_SIZE*36*4)+22+RL_SIZE(a2),a2
	bsr		DrawStringBuffer		; Fire

	move.l  GAMESCREEN_BackPtr(a5),a2	; Fill background
	lea		(RL_SIZE*19*4)+22(a2),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*26*1)+5,d2
	jsr		FillBoxBlit

	lea		11*RL_SIZE(a2),a2
	jsr		FillBoxBlit

	move.l  GAMESCREEN_BackPtr(a5),a2	; Shift
	lea		(RL_SIZE*19*4)+22(a2),a2
	moveq	#5,d0
	move.w	#RL_SIZE-12,d5
	move.w	#(64*28*4)+6,d6
	bsr		BlitShiftRight

	movem.l	(sp)+,d5/d6/a2
	rts

DrawControlscreenButtons:
	move.l	GAMESCREEN_BackPtr(a5),a1
	bsr		DrawEscButton

	lea		BTN_F5_SM,a0			; F5 small
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		RL_SIZE*(3+BTN_HEIGHT_SMALL)*4(a1),a1
   
	WAITBLIT

	move.l	#$09f00000,BLTCON0(a6)
	move.l 	#DEFAULT_MASK,BLTAFWM(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w	#0,BLTAMOD(a6)
	move.w	#RL_SIZE-2,BLTDMOD(a6)
	move.w 	#(64*BTN_HEIGHT_SMALL*4)+1,BLTSIZE(a6)

	lea		BTN_F6_SM,a0			; F6 small
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		RL_SIZE*(3+BTN_HEIGHT_SMALL*2)*4(a1),a1
   
	WAITBLIT

	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w 	#(64*BTN_HEIGHT_SMALL*4)+1,BLTSIZE(a6)


	lea		BTN_F1,a0				; F1
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		(RL_SIZE*(DISP_HEIGHT/2-12)*4)+2(a1),a1
   
	WAITBLIT

	move.l	#$29f02000,BLTCON0(a6)
	move.w	#RL_SIZE-4,BLTDMOD(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w 	#(64*BTN_HEIGHT*4)+2,BLTSIZE(a6)


	lea		BTN_F2,a0				; F2
	move.l	GAMESCREEN_BackPtr(a5),a1
	add.l 	#(RL_SIZE*(DISP_HEIGHT-BTN_HEIGHT-19)*4)+18,a1
   
	WAITBLIT

	move.l	#$19f01000,BLTCON0(a6)
	move.w	#RL_SIZE-4,BLTDMOD(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w 	#(64*BTN_HEIGHT*4)+2,BLTSIZE(a6)


	lea		BTN_F3,a0				; F3
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		(RL_SIZE*(DISP_HEIGHT/2-12)*4)+34(a1),a1
   
	WAITBLIT

	move.l	#$09f00000,BLTCON0(a6)
	move.w	#RL_SIZE-4,BLTDMOD(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w 	#(64*BTN_HEIGHT*4)+2,BLTSIZE(a6)


	lea		BTN_F4,a0				; F4
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		(RL_SIZE*19*4)+18(a1),a1

	WAITBLIT

	move.l	#$19f01000,BLTCON0(a6)
	move.w	#RL_SIZE-4,BLTDMOD(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w 	#(64*BTN_HEIGHT*4)+2,BLTSIZE(a6)
	rts

; Blits active player bats to menu screen.
DrawControlscreenBats:
	movem.l	a2-a4,-(sp)

	move.l	GAMESCREEN_BackPtr(a5),a4
	movea.l	a4,a2

	tst.b	Player3Enabled(a5)
	bmi.s	.isPlayer2Enabled

	lea		Bat3,a3
	jsr		CookieBlitToScreen

.isPlayer2Enabled
	tst.b	Player2Enabled(a5)
	bmi.s	.isPlayer1Enabled

	lea		Bat2,a3
	jsr		CookieBlitToScreen

.isPlayer1Enabled
	tst.b	Player1Enabled(a5)
	bmi.s	.isPlayer0Enabled

	lea		Bat1,a3
	jsr		CookieBlitToScreen

.isPlayer0Enabled
	tst.b	Player0Enabled(a5)
	bmi.s	.exit

	lea		Bat0,a3
	jsr		CookieBlitToScreen
.exit
	movem.l	(sp)+,a2-a4
	rts

DrawControlscreenBallspeed:
	movem.l	d5-d6/a2,-(sp)

	lea		BALLSPEED_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1

	moveq	#0,d0
	move.w	BallspeedBase(a5),d0
	jsr		Binary2Decimal

	move.b	#" ",-1(a1)
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a0
	lea		(RL_SIZE*16*4)+2(a0),a0
	moveq	#RL_SIZE-12,d0
	move.w	#(64*8*4)+6,d1

	bsr		ClearBlitWords

	move.l	a0,a2
	move.l	d0,d5
	move.l	d1,d6
	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6/a2
	rts

DrawControlscreenRampup:
	movem.l	d5-d6/a2,-(sp)

	lea		RAMPUP_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1

	moveq	#0,d0
	move.b	BallspeedFrameCount(a5),d0
	jsr		Binary2Decimal

	move.b	#" ",-1(a1)
	COPYSTR	a0,a1

	move.l  GAMESCREEN_BackPtr(a5),a0
	lea		(RL_SIZE*28*4)+2(a0),a0
	moveq	#RL_SIZE-14,d0
	move.w	#(64*8*4)+7,d1

	bsr		ClearBlitWords

	move.l	a0,a2
	move.l	d0,d5
	move.l	d1,d6
	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6/a2
	rts


CheckBallspeedKey:
	tst.b	KeyArray+KEY_F5
	beq		.exit
	; clr.b	KeyArray+KEY_F5		; Clear the KeyDown

	cmp.w	#USERMAX_BALLSPEED,BallspeedBase(a5)
	blo.s	.ok
	move.w	#MIN_BALLSPEED,BallspeedBase(a5)
.ok
	addq.w	#1,BallspeedBase(a5)
	bsr		DrawControlscreenBallspeed
.exit
	rts

CheckBallspeedIncreaseKey:
	tst.b	KeyArray+KEY_F6
	beq		.exit
	; clr.b	KeyArray+KEY_F6		; Clear the KeyDown

	cmp.b	#MAX_RAMPUP,BallspeedFrameCount(a5)
	blo.s	.ok
	move.b	#MIN_RAMPUP,BallspeedFrameCount(a5)
	subq.b	#1,BallspeedFrameCount(a5)
.ok
	addq.b	#1,BallspeedFrameCount(a5)

	bsr		DrawControlscreenRampup
.exit
	rts

; Player selection routine for F1-F4 keys.
CheckPlayerSelectionKeys:
	movem.l	d2/a2-a4,-(sp)

	move.l	KeyArray+KEY_F1,d2

	move.l	GAMESCREEN_BackPtr(a5),a4
	movea.l	a4,a2

; F1
	tst.b	KeyArray+KEY_F1
	beq		.f2
	clr.b	KeyArray+KEY_F1			; Clear the KeyDown

	bsr		ClearControlscreenPlayer1Text
	lea		Bat1,a3

	tst.b	Player1Enabled(a5)
	bmi.s	.set1Joy
	beq.s	.set1keys

	move.b	#$ff,Player1Enabled(a5)
	jsr		ClearBlitToScreen
	bsr		DisableMenuBat
	bra.s	.f2

.set1keys
	move.b	#CONTROL_KEYBOARD,Player1Enabled(a5)
	bsr		DrawControlscreenPlayer1Keys
	bra.s	.f2
.set1Joy
	move.b	#CONTROL_JOYSTICK,Player1Enabled(a5)
	jsr		CookieBlitToScreen
	bsr		DrawControlscreenPlayer1Joy

	lea		Bat1,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner

.f2
	tst.b	KeyArray+KEY_F2
	beq		.f3
	clr.b	KeyArray+KEY_F2

	bsr		ClearControlscreenPlayer2Text
	lea		Bat2,a3

	tst.b	Player2Enabled(a5)
	bmi.s	.set2Joy
	beq.s	.set2Keys

	move.b	#$ff,Player2Enabled(a5)
	jsr		ClearBlitToScreen
	bsr		DisableMenuBat
	bra.s	.f3

.set2Keys
	move.b	#CONTROL_KEYBOARD,Player2Enabled(a5)
	bsr		DrawControlscreenPlayer2Keys
	bra.s	.f3
.set2Joy
	move.b	#CONTROL_JOYSTICK,Player2Enabled(a5)
	jsr		CookieBlitToScreen
	bsr		DrawControlscreenPlayer2Joy

	lea		Bat2,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner

.f3
	tst.b	KeyArray+KEY_F3
	beq		.f4
	clr.b	KeyArray+KEY_F3

	bsr		ClearControlscreenPlayer0Text
	lea		Bat0,a3

	tst.b	Player0Enabled(a5)
	bmi.s	.set0Joy

	move.b	#$ff,Player0Enabled(a5)
	jsr		ClearBlitToScreen
	bsr		DisableMenuBat
	bra.s	.f4
.set0Joy
	move.b	#CONTROL_JOYSTICK,Player0Enabled(a5)
	jsr		CookieBlitToScreen
	bsr		DrawControlscreenPlayer0Joy

	lea		Bat0,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner

.f4
	tst.b	KeyArray+KEY_F4
	beq		.exit
	clr.b	KeyArray+KEY_F4

	bsr		ClearControlscreenPlayer3Text
	lea		Bat3,a3

	tst.b	Player3Enabled(a5)
	bmi.s	.set3Joy
	beq.s	.set3Keys

	move.b	#$ff,Player3Enabled(a5)
	jsr		ClearBlitToScreen
	bsr		DisableMenuBat
	bra.s	.exit

.set3Keys
	move.b	#CONTROL_KEYBOARD,Player3Enabled(a5)
	bsr		DrawControlscreenPlayer3Keys
	bra.s	.exit
.set3Joy
	move.b	#CONTROL_JOYSTICK,Player3Enabled(a5)
	jsr		CookieBlitToScreen
	bsr		DrawControlscreenPlayer3Joy

	lea		Bat3,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner

.exit
	tst.l	d2
	beq		.done
	jsr		SetPlayerCount
	bsr		SetAdjustedBallspeed
.done
	movem.l	(sp)+,d2/a2-a4
	rts


MenuPlayerUpdates:
	movem.l	d3/a2,-(sp)

	tst.b	Player0Enabled(a5)
	bmi.s	.player1
	beq.s	.joy1

	move.w	#KEY_UP,d0
	move.w	#KEY_DOWN,d1
	jsr		DetectUpDown
	bra.s	.updatePlayer0
.joy1
	lea		CUSTOM+JOY1DAT,a2
	jsr		agdJoyDetectMovement
.updatePlayer0
	cmpi.b	#JOY_NOTHING,d3
	beq.s	.clearPlayer0UD

; 0up
	btst.l	#JOY_UP_BIT,d3
	bne.s	.0down
	bsr		DrawControlscreenPlayer0UpArrow
	bra.s	.player1
.0down
	bsr		DrawControlscreenPlayer0DownArrow
	bra.s	.player1
.clearPlayer0UD
	bsr		ClearControlscreenPlayer0Arrows

.player1
	tst.b	Player1Enabled(a5)
	bmi.s	.player2
	beq.s	.joy0

	move.w	#PLAYER1_KEYUP,d0
	move.w	#PLAYER1_KEYDOWN,d1
	jsr		DetectUpDown
	bra.s	.updatePlayer1

.joy0
	lea		CUSTOM+JOY0DAT,a2
	jsr		agdJoyDetectMovement
.updatePlayer1
	cmpi.b	#JOY_NOTHING,d3
	beq.s	.clearPlayer1UD

; 1up
	btst.l	#JOY_UP_BIT,d3
	bne.s	.1down
	bsr		DrawControlscreenPlayer1UpArrow
	bra.s	.player2
.1down
	bsr		DrawControlscreenPlayer1DownArrow
	bra.s	.player2
.clearPlayer1UD
	bsr		ClearControlscreenPlayer1Arrows

.player2
	tst.b	Player2Enabled(a5)
	bmi.s	.player3
	beq.s	.joy2

	move.w	#PLAYER2_KEYLEFT,d0
	move.w	#PLAYER2_KEYRIGHT,d1
	jsr		DetectLeftRight
	bra.s	.updatePlayer2

.joy2	; In parallel port
	move.b	CIAA+ciaprb,d3			; Unlike Joy0/1 these bits need no decoding
.updatePlayer2
	and.b	#$0f,d3

; 2left
	btst.l	#JOY_LEFT_BIT,d3
	bne.s	.2rite
	bsr		DrawControlscreenPlayer2LeftArrow
	bra.s	.player3
.2rite	
	btst.l	#JOY_RIGHT_BIT,d3
	bne.s	.clearPlayer2LR
	bsr		DrawControlscreenPlayer2RightArrow
	bra.s	.player3
.clearPlayer2LR
	bsr		ClearControlscreenPlayer2Arrows

.player3
	tst.b	Player3Enabled(a5)
	bmi.s	.exit
	beq.s	.joy3

	move.w	#PLAYER3_KEYLEFT,d0
	move.w	#PLAYER3_KEYRIGHT,d1
	jsr		DetectLeftRight
	bra.s	.updatePlayer3
.joy3	; In parallel port
	move.b	CIAA+ciaprb,d3
	lsr.b	#4,d3
.updatePlayer3
	and.b	#$0f,d3

; 3left
	btst.l	#JOY_LEFT_BIT,d3
	bne.s	.3rite
	bsr		DrawControlscreenPlayer3LeftArrow
	bra.s	.exit
.3rite
	btst.l	#JOY_RIGHT_BIT,d3
	bne.s	.clearPlayer3LR
	bsr		DrawControlscreenPlayer3RightArrow
	bra.s	.exit
.clearPlayer3LR
	bsr		ClearControlscreenPlayer3Arrows

.exit
	movem.l	(sp)+,d3/a2
	rts


; In:	a1 = address to bat to enable in menu.
EnableMenuBat:
	lea		Ball0,a0
	bsr		SetBallColor

	move.l	a1,hPlayerBat(a0)
	rts

; Assign ball to a bat that is enabled or disarm ball sprite.
DisableMenuBat:
	tst.b	Player0Enabled(a5)
	bmi.s	.checkPlayer1
	lea		Bat0,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner
	bra.s	.exit
.checkPlayer1
	tst.b	Player1Enabled(a5)
	bmi.s	.checkPlayer2
	lea		Bat1,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner
	bra.s	.exit
.checkPlayer2
	tst.b	Player2Enabled(a5)
	bmi.s	.checkPlayer3
	lea		Bat2,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner
	bra.s	.exit
.checkPlayer3
	tst.b	Player3Enabled(a5)
	bmi.s	.disarmBallZero
	lea		Bat3,a1
	bsr		EnableMenuBat
	bsr		MoveBall0ToOwner
	bra.s	.exit
.disarmBallZero
	clr.l	Spr_Ball0				; No player enabled - disarm ball sprite
.exit
	rts

SetAdjustedBallspeed:
	move.w	#DEFAULT_BALLSPEED+4,d1

	move.w	PlayerCount,d0
	beq		.exit
	subq.w	#1,d0
.l
	subq.w	#4,d1
	dbf		d0,.l

	move.w	d1,BallspeedBase(a5)
	bsr		DrawControlscreenBallspeed
.exit
	rts


AppendControlsCopper:
	move.l	CopperMiscEndPtr(a5),a1

	move.l	#Spr_Ball0,d0			; Set sprite pointers
	move.w	#SPR0PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR0PTH,(a1)+
	move.w	d0,(a1)+
					; Not in use
	move.l	#Spr_Ball1,d0			; Use Ball1 as dummy
	move.w	#SPR1PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR1PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR2PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR2PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR3PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR3PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR4PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR4PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR5PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR5PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR6PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR6PTH,(a1)+
	move.w	d0,(a1)+
	move.l	#Spr_Ball1,d0
	move.w	#SPR7PTL,(a1)+
	move.w	d0,(a1)+
	swap	d0
	move.w	#SPR7PTH,(a1)+
	move.w	d0,(a1)+

	move.l	#COPPERLIST_END,(a1)
	rts

DrawControlscreenCurrentControls:
	tst.b	Player0Enabled(a5)
	bne		.player1
	bsr		DrawControlscreenPlayer0Joy

.player1
	tst.b	Player1Enabled(a5)
	bmi		.player2
	beq		.player1Joy
	bsr		DrawControlscreenPlayer1Keys
	bra		.player2
.player1Joy
	bsr		DrawControlscreenPlayer1Joy

.player2
	tst.b	Player2Enabled(a5)
	bmi		.player3
	beq		.player2Joy
	bsr		DrawControlscreenPlayer2Keys
	bra		.player3
.player2Joy
	bsr		DrawControlscreenPlayer2Joy

.player3
	tst.b	Player3Enabled(a5)
	bmi		.done
	beq		.player3Joy
	bsr		DrawControlscreenPlayer3Keys
	bra		.done
.player3Joy
	bsr		DrawControlscreenPlayer3Joy

.done
	rts