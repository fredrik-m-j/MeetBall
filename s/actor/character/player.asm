; Bat0:
; 	dc.l	0			; hAddress
; 	dc.l	0			; hSize +/- height/width
; 	dc.l	tBob		; hType
; 	dc.l	VerticalBatZones	; hFunctionlistAddress - bounce routines
; 	dc.l	0			; hPlayerScore
; 	dc.l	0			; hPlayerBat
; 	dc.l	0			; hSprBobMaskAddress
; 	dc.l	DEFAULT_MASK	; hBobBlitMasks

; 	dc.w	0			; hSprBobTopLeftXPos
; 	dc.w	0			; hSprBobTopLeftYPos
; 	dc.w	0			; hSprBobBottomRightXPos
; 	dc.w	0			; hSprBobBottomRightYPos
; 	dc.w    0			; hSprBobXCurrentSpeed
; 	dc.w    0			; hSprBobYCurrentSpeed
; 	dc.w    0			; hSprBobXSpeed
; 	dc.w    BAT_DEFAULTSPEED			; hSprBobYSpeed
; 	dc.w	BAT_VERT_DEFAULTHEIGHT	; hSprBobHeight
; 	dc.w	7			; hSprBobWidth
; 	dc.w	$151		; hSprBobAccentCol1
; 	dc.w 	$393		; hSprBobAccentCol2
; 	dc.w	0			; hBobLeftXOffset
; 	dc.w	0			; hBobRightXOffset
; 	dc.w	BAT_VERTICALMARGIN		; hBobTopYOffset
; 	dc.w	BAT_VERTICALMARGIN		; hBobBottomYOffset
; 	dc.w	0			; hBobBlitSrcModulo
; 	dc.w	BAT_VERTICAL_MODULO	; hBobBlitDestModulo
; 	dc.w	(64*(BAT_VERT_DEFAULTHEIGHT+BAT_VERTICALMARGIN+BAT_VERTICALMARGIN)*4)+1	; hBobBlitSize
; 	dc.w	0			; hBatEffects
; 	dc.w	0			; hBatGunCooldown

; Bat1:
; 	dc.l	0			; hAddress
; 	dc.l	0			; hSize +/- height/width
; 	dc.l	tBob		; hType
; 	dc.l	VerticalBatZones	; hFunctionlistAddress - bounce routines
; 	dc.l	0			; hPlayerScore
; 	dc.l	0			; hPlayerBat
; 	dc.l	0			; hSprBobMaskAddress
; 	dc.l	DEFAULT_MASK		; hBobBlitMasks

; 	dc.w	0			; hSprBobTopLeftXPos
; 	dc.w	0			; hSprBobTopLeftYPos
; 	dc.w	0			; hSprBobBottomRightXPos
; 	dc.w	0			; hSprBobBottomRightYPos
; 	dc.w    0			; hSprBobXCurrentSpeed
; 	dc.w    0			; hSprBobYCurrentSpeed
; 	dc.w    0			; hSprBobXSpeed
; 	dc.w    BAT_DEFAULTSPEED		; hSprBobYSpeed
; 	dc.w	BAT_VERT_DEFAULTHEIGHT	; hSprBobHeight
; 	dc.w	7			; hSprBobWidth
; 	dc.w	$933		; hSprBobAccentCol1
; 	dc.w 	$d88		; hSprBobAccentCol2
; 	dc.w	0			; hBobLeftXOffset
; 	dc.w	0			; hBobRightXOffset
; 	dc.w	BAT_VERTICALMARGIN		; hBobTopYOffset
; 	dc.w	BAT_VERTICALMARGIN		; hBobBottomYOffset
; 	dc.w	0			; hBobBlitSrcModulo
; 	dc.w	BAT_VERTICAL_MODULO	; hBobBlitDestModulo
; 	dc.w	(64*(BAT_VERT_DEFAULTHEIGHT+BAT_VERTICALMARGIN+BAT_VERTICALMARGIN)*4)+1	; hBobBlitSize
; 	dc.w	0			; hBatEffects
; 	dc.w	0			; hBatGunCooldown

; Bat2:
; 	dc.l	0			; hAddress
; 	dc.l	0			; hSize +/- height/width
; 	dc.l	tBob		; hType
; 	dc.l	HorizBatZones		; hFunctionlistAddress - bounce routines
; 	dc.l	0			; hPlayerScore
; 	dc.l	0			; hPlayerBat
; 	dc.l	0			; hSprBobMaskAddress
; 	dc.l	DEFAULT_MASK		; hBobBlitMasks

; 	dc.w	140			; hSprBobTopLeftXPos
; 	dc.w	244			; hSprBobTopLeftYPos
; 	dc.w	140+41		; hSprBobBottomRightXPos
; 	dc.w	244+7		; hSprBobBottomRightYPos
; 	dc.w    0			; hSprBobXCurrentSpeed
; 	dc.w    0			; hSprBobYCurrentSpeed
; 	dc.w    BAT_DEFAULTSPEED		; hSprBobXSpeed
; 	dc.w    0			; hSprBobYSpeed
; 	dc.w	7			; hSprBobHeight
; 	dc.w	BAT_HORIZ_DEFAULTWIDTH	; hSprBobWidth
; 	dc.w	$666		; hSprBobAccentCol1
; 	dc.w 	$bbb		; hSprBobAccentCol2
; 	;	dc.w	32+1			; hBobLeftXOffset, +1 to get cleaner extended bat
; 	dc.w	BAT_HORIZ_LEFT_OFFSET	; hBobLeftXOffset, (Add +1 to get cleaner extended bat - but incorrect draw)
; 	dc.w	20-1		; hBobRightXOffset,-1 to get cleaner extended bat
; 	dc.w	0			; hBobTopYOffset
; 	dc.w	0			; hBobBottomYOffset
; 	dc.w	0			; hBobBlitSrcModulo
; 	dc.w	BAT_HORIZONTAL_MODULO	; hBobBlitDestModulo
; 	dc.w	BAT_HORIZONTAL_BLITSIZE	; hBobBlitSize
; 	dc.w	0			; hBatEffects
; 	dc.w	0			; hBatGunCooldown

; Bat3:
; 	dc.l	0			; hAddress
; 	dc.l	0			; hSize +/- height/width
; 	dc.l	tBob		; hType
; 	dc.l	HorizBatZones		; hFunctionlistAddress - bounce routines
; 	dc.l	0			; hPlayerScore
; 	dc.l	0			; hPlayerBat
; 	dc.l	0			; hSprBobMaskAddress
; 	dc.l	DEFAULT_MASK		; hBobBlitMasks
	
; 	dc.w	140			; hSprBobTopLeftXPos
; 	dc.w	2			; hSprBobTopLeftYPos
; 	dc.w	140+41		; hSprBobBottomRightXPos
; 	dc.w	2+7			; hSprBobBottomRightYPos
; 	dc.w    0			; hSprBobXCurrentSpeed
; 	dc.w    0			; hSprBobYCurrentSpeed
; 	dc.w    BAT_DEFAULTSPEED		; hSprBobXSpeed
; 	dc.w    0			; hSprBobYSpeed
; 	dc.w	7			; hSprBobHeight
; 	dc.w	BAT_HORIZ_DEFAULTWIDTH	; hSprBobWidth
; 	dc.w	$339		; hSprBobAccentCol1
; 	dc.w 	$88d		; hSprBobAccentCol2
; 	;	dc.w	32+1			; hBobLeftXOffset, +1 to get cleaner extended bat
; 	dc.w	BAT_HORIZ_LEFT_OFFSET	; hBobLeftXOffset, (Add +1 to get cleaner extended bat - but incorrect draw)
; 	dc.w	20-1		; hBobRightXOffset,-1 to get cleaner extended bat
; 	dc.w	0			; hBobTopYOffset
; 	dc.w	0			; hBobBottomYOffset
; 	dc.w	0			; hBobBlitSrcModulo
; 	dc.w	BAT_HORIZONTAL_MODULO	; hBobBlitDestModulo
; 	dc.w	BAT_HORIZONTAL_BLITSIZE	; hBobBlitSize
; 	dc.w	0			; hBatEffects
; 	dc.w	0			; hBatGunCooldown








InitPlayers:
	lea		Player0(a5),a1
	jsr		EnableMenuBat

	; Default to joystick controls and player 0
	clr.b	Player0Enabled(a5)

	IFD		ENABLE_DEBUG_PLAYERS
	clr.b	Player1Enabled(a5)		; All CONTROL_JOYSTICK
	clr.b	Player2Enabled(a5)
	clr.b	Player3Enabled(a5)
	ENDIF

	rts

ResetPlayers:
	lea		Player0(a5),a0
	clr.w	P_Batsize(a0)
	move.w	#BAT_THICKNESS,A_Width(a0)
	move.w	#BAT_VERT_DEFAULTHEIGHT,A_Height(a0)
	move.w	#312,d0
	move.w	d0,A_X(a0)
	add.w	A_Width(a0),d0
	move.w	d0,A_X_Right(a0)
	
	tst.b	UserIntentState(a5)		; Demo?
	bgt		.demo0
	move.w	#DISP_HEIGHT/2-BAT_VERT_DEFAULTHEIGHT/2,d0	; Middle Y
	bra		.bat0StartPos
.demo0
	move.w	#DISP_HEIGHT-BAT_VERT_DEFAULTHEIGHT-BAT_VERTICAL_BOARDMARGIN,d0	; Hardcode bottom Y
.bat0StartPos
	move.w	d0,A_Y(a0)
	add.w	A_Height(a0),d0
	move.w	d0,A_Y_Bottom(a0)
	clr.l	A_Y_CurrentSpeed(a0)
	move.l	#BAT_DEFAULTSPEED,A_Y_Speed(a0)
	move.l	#VerticalBatZones,P_BatZonesPtr(a0)
	clr.w	P_BatEffects(a0)
	clr.w	P_BatGunCooldown(a0)

	
	lea		Player1(a5),a0
	clr.w	P_Batsize(a0)
	move.w	#BAT_THICKNESS,A_Width(a0)
	move.w	#BAT_VERT_DEFAULTHEIGHT,A_Height(a0)
	moveq	#1,d0
	move.w	d0,A_X(a0)
	add.w	A_Width(a0),d0
	move.w	d0,A_X_Right(a0)
	
	tst.b	UserIntentState(a5)		; Demo?
	bgt		.demo1
	move.w	#DISP_HEIGHT/2-BAT_VERT_DEFAULTHEIGHT/2,d0	; Middle Y
	bra		.bat1StartPos
.demo1
	move.w	#DISP_HEIGHT-BAT_VERT_DEFAULTHEIGHT-BAT_VERTICAL_BOARDMARGIN,d0	; Hardcode bottom Y
.bat1StartPos
	move.w	d0,A_Y(a0)
	add.w	A_Height(a0),d0
	move.w	d0,A_Y_Bottom(a0)
	clr.l	A_Y_CurrentSpeed(a0)
	move.l	#BAT_DEFAULTSPEED,A_Y_Speed(a0)
	move.l	#VerticalBatZones,P_BatZonesPtr(a0)
	clr.w	P_BatEffects(a0)
	clr.w	P_BatGunCooldown(a0)

	lea		Player2(a5),a0
	clr.w	P_Batsize(a0)
	move.w	#BAT_HORIZ_DEFAULTWIDTH,A_Width(a0)
	move.w	#BAT_THICKNESS,A_Height(a0)
	move.w	#DISP_WIDTH/2-BAT_HORIZ_DEFAULTWIDTH/2,d0
	move.w	d0,A_X(a0)
	add.w	#BAT_HORIZ_DEFAULTWIDTH,d0
	move.w	d0,A_X_Right(a0)
	move.w	#248,d0
	move.w	d0,A_Y(a0)
	add.w	A_Height(a0),d0
	move.w	d0,A_Y_Bottom(a0)
	clr.l	A_X_CurrentSpeed(a0)
	move.l	#BAT_DEFAULTSPEED,A_X_Speed(a0)
	move.w	#32,P_Bob+Bob_X_LeftOffset(a0)
	move.w	#20-1,P_Bob+Bob_X_RightOffset(a0)
	move.l	#HorizBatZones,P_BatZonesPtr(a0)
	clr.w	P_BatEffects(a0)
	clr.w	P_BatGunCooldown(a0)

	lea		Player3(a5),a0
	clr.w	P_Batsize(a0)
	move.w	#BAT_HORIZ_DEFAULTWIDTH,A_Width(a0)
	move.w	#BAT_THICKNESS,A_Height(a0)
	move.w	#DISP_WIDTH/2-BAT_HORIZ_DEFAULTWIDTH/2,d0
	move.w	d0,A_X(a0)
	add.w	#BAT_HORIZ_DEFAULTWIDTH,d0
	move.w	d0,A_X_Right(a0)
	move.w	#1,d0
	move.w	d0,A_Y(a0)
	add.w	A_Height(a0),d0
	move.w	d0,A_Y_Bottom(a0)
	clr.l	A_X_CurrentSpeed(a0)
	move.l	#BAT_DEFAULTSPEED,A_X_Speed(a0)
	move.w	#32+1,P_Bob+Bob_X_LeftOffset(a0)	; +1 to get cleaner extended bat
	move.w	#20-1,P_Bob+Bob_X_RightOffset(a0)
	move.l	#HorizBatZones,P_BatZonesPtr(a0)
	clr.w	P_BatEffects(a0)
	clr.w	P_BatGunCooldown(a0)

	rts

InitPlayerBobs:
	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(29-BAT_VERTICALMARGIN-12)*4)+30,d1		; line 30 - offsets

	lea		Bat0BobPtr(a5),a0
	move.l	d1,(a0)
	move.l	d1,a0
	move.l	#$09f00000,d0
	move.w	#BAT_VERTICAL_MODULO,d2
	move.w	#BAT_VERTICAL_BLITSIZE,d3
	lea		Bat0ActiveBob,a4
	bsr		CopyBlitToActiveBob

	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(29-BAT_VERTICALMARGIN-12)*4)+32,d1		; line 30 - offsets

	move.l	d1,Bat0BobMaskPtr(a5)
	move.l	d1,a0
	move.l	#$09f00000,d0
	move.w	#BAT_VERTICAL_MODULO,d2
	move.w	#BAT_VERTICAL_BLITSIZE,d3
	lea		Bat0ActiveBobMask,a4
	bsr		CopyBlitToActiveBob

	lea		Player0(a5),a1
	move.w	#BAT_VERTICALMARGIN,P_Bob+Bob_Y_TopOffset(a1)
	move.w	#BAT_VERTICALMARGIN,P_Bob+Bob_Y_BottomOffset(a1)
	move.l	#Bat0ActiveBob,P_Bob+Bob_Gfx(a1)
	add.l	#2*4*12,P_Bob+Bob_Gfx(a1)
	move.l	#Bat0ActiveBobMask,P_Bob+Bob_Mask(a1)
	add.l	#2*4*12,P_Bob+Bob_Mask(a1)
	moveq	#DEFAULT_MASK,d0
	move.l	d0,P_Bob+Bob_Blitmasks(a1)
	move.w	#BAT_VERTICAL_MODULO,P_Bob+Bob_DestModulo(a1)
	move.w	#(64*(33+BAT_VERTICALMARGIN+BAT_VERTICALMARGIN)*4)+1,P_Bob+Bob_Blitsize(a1)

	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(29-BAT_VERTICALMARGIN-12)*4)+34,d1		; line 30 - offsets

	lea		Bat1BobPtr(a5),a0
	move.l	d1,(a0)
	move.l	d1,a0
	move.w	#BAT_VERTICAL_MODULO,d2
	move.w	#BAT_VERTICAL_BLITSIZE,d3
	lea		Bat1ActiveBob,a4
	move.l	#$09f00000,d0
	bsr		CopyBlitToActiveBob

	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(29-BAT_VERTICALMARGIN-12)*4)+36,d1		; line 30 - offsets

	move.l	d1,Bat1BobMaskPtr(a5)
	move.l	d1,a0
	move.w	#BAT_VERTICAL_MODULO,d2
	move.w	#BAT_VERTICAL_BLITSIZE,d3
	lea		Bat1ActiveBobMask,a4
	move.l	#$09f00000,d0
	bsr		CopyBlitToActiveBob

	lea		Player1(a5),a1
	move.w	#BAT_VERTICALMARGIN,P_Bob+Bob_Y_TopOffset(a1)
	move.w	#BAT_VERTICALMARGIN,P_Bob+Bob_Y_BottomOffset(a1)
	move.l	#Bat1ActiveBob,P_Bob+Bob_Gfx(a1)
	add.l	#2*4*12,P_Bob+Bob_Gfx(a1)
	move.l	#Bat1ActiveBobMask,P_Bob+Bob_Mask(a1)
	add.l	#2*4*12,P_Bob+Bob_Mask(a1)
	moveq	#DEFAULT_MASK,d0
	move.l	d0,P_Bob+Bob_Blitmasks(a1)
	move.w	#BAT_VERTICAL_MODULO,P_Bob+Bob_DestModulo(a1)
	move.w	#(64*(33+BAT_VERTICALMARGIN+BAT_VERTICALMARGIN)*4)+1,P_Bob+Bob_Blitsize(a1)

	move.l	BobsBitmapbasePtr(a5),d1

	lea		Bat2BobPtr(a5),a0
	move.l	d1,(a0)
	move.l	d1,a0
	move.l	#$19f01000,d0			; +1 to get cleaner extended bat
	move.w	#BAT_HORIZONTAL_MODULO,d2
	move.w	#BAT_HORIZONTAL_BLITSIZE,d3
	lea		Bat2ActiveBob,a4
	bsr		CopyBlitToActiveBob

	move.l	BobsBitmapbasePtr(a5),d1
	add.l	#BAT_HORIZONTAL_BYTEWIDTH,d1

	move.l	d1,Bat2BobMaskPtr(a5)
	move.l	d1,a0
	move.l	#$19f01000,d0			; +1 to get cleaner extended bat
	move.w	#BAT_HORIZONTAL_MODULO,d2
	move.w	#BAT_HORIZONTAL_BLITSIZE,d3
	lea		Bat2ActiveBobMask,a4
	bsr		CopyBlitToActiveBob

	lea		Player2(a5),a1
	move.w	#BAT_HORIZ_LEFT_OFFSET,P_Bob+Bob_X_LeftOffset(a1)	; Add +1 to get cleaner extended bat - but incorrect draw
	move.w	#BAT_HORIZ_RIGHT_OFFSET,P_Bob+Bob_X_RightOffset(a1)	; ––"––
	move.l	#Bat2ActiveBob,P_Bob+Bob_Gfx(a1)
	move.l	#Bat2ActiveBobMask,P_Bob+Bob_Mask(a1)
	moveq	#DEFAULT_MASK,d0
	move.l	d0,P_Bob+Bob_Blitmasks(a1)
	move.w	#BAT_HORIZONTAL_MODULO,P_Bob+Bob_DestModulo(a1)
	move.w	#BAT_HORIZONTAL_BLITSIZE,P_Bob+Bob_Blitsize(a1)

	move.l	BobsBitmapbasePtr(a5),d1
	addi.l	#RL_SIZE*7*4,d1

	lea		Bat3BobPtr(a5),a0
	move.l	d1,(a0)
	move.l	d1,a0
	move.l	#$19f01000,d0			; +1 to get cleaner extended bat
	move.w	#BAT_HORIZONTAL_MODULO,d2
	move.w	#BAT_HORIZONTAL_BLITSIZE,d3
	lea		Bat3ActiveBob,a4
	bsr		CopyBlitToActiveBob

	move.l	BobsBitmapbasePtr(a5),d1
	addi.l	#RL_SIZE*7*4+BAT_HORIZONTAL_BYTEWIDTH,d1

	move.l	d1,Bat3BobMaskPtr(a5)
	move.l	d1,a0
	move.l	#$19f01000,d0			; +1 to get cleaner extended bat
	move.w	#BAT_HORIZONTAL_MODULO,d2
	move.w	#BAT_HORIZONTAL_BLITSIZE,d3
	lea		Bat3ActiveBobMask,a4
	bsr		CopyBlitToActiveBob

	lea		Player3(a5),a1
	move.w	#BAT_HORIZ_LEFT_OFFSET,P_Bob+Bob_X_LeftOffset(a1)	; Add +1 to get cleaner extended bat - but incorrect draw
	move.w	#BAT_HORIZ_RIGHT_OFFSET,P_Bob+Bob_X_RightOffset(a1)	; ––"––
	move.l	#Bat3ActiveBob,P_Bob+Bob_Gfx(a1)
	move.l	#Bat3ActiveBobMask,P_Bob+Bob_Mask(a1)
	moveq	#DEFAULT_MASK,d0
	move.l	d0,P_Bob+Bob_Blitmasks(a1)
	move.w	#BAT_HORIZONTAL_MODULO,P_Bob+Bob_DestModulo(a1)
	move.w	#BAT_HORIZONTAL_BLITSIZE,P_Bob+Bob_Blitsize(a1)

	rts


; In:	a6 = address to CUSTOM $dff000
RestorePlayerAreas:
	move.l	d3,-(sp)

	tst.b	Player0Enabled(a5)
	bmi.s	.player1
	moveq	#DEFAULT_MASK,d3
	bsr		RestoreBat0Area
.player1
	tst.b	Player1Enabled(a5)
	bmi.s	.player2
	moveq	#DEFAULT_MASK,d3
	bsr		RestoreBat1Area
.player2
	tst.b	Player2Enabled(a5)
	bmi.s	.player3
	bsr		RestoreBat2Area
.player3
	tst.b	Player3Enabled(a5)
	bmi.s	.done
	bsr		RestoreBat3Area
.done
	move.l	(sp)+,d3
	rts

; Out:	d0.w	= Number of players
SetPlayerCount:
	moveq	#0,d0

	tst.b	Player0Enabled(a5)
	bmi.s	.player1
	addq.w	#1,d0
.player1
	tst.b	Player1Enabled(a5)
	bmi.s	.player2
	addq.w	#1,d0
.player2
	tst.b	Player2Enabled(a5)
	bmi.s	.player3
	addq.w	#1,d0
.player3
	tst.b	Player3Enabled(a5)
	bmi.s	.done
	addq.w	#1,d0
.done
	move.w	d0,PlayerCount

	rts

; Try to make the score and shop items balanced for the player(s).
BalanceScoring:
	moveq	#0,d0
	move.w	PlayerCount,d0

	; Balance scores for hitting bricks
	lea		RandomBrickStructs(a5),a0	; Adjust points for hitting random bricks
	moveq	#MAX_RANDOMBRICKS,d1
	subq.w	#1,d1
.randomBrickLoop
	move.l	d0,BrickPoints(a0)
	add.l	#BricksStruct_SizeOf,a0
	dbf		d1,.randomBrickLoop

	lea		StaticBrickMap,a0		; Adjust points for hitting static bricks
.staticBrickLoop
	move.l	(a0)+,a1
	cmpa.l	#StaticBrickMapEND,a0
	beq		.enemyScoring

	move.l	d0,BrickPoints(a1)		; Includes IndestructableGrey, but that gets filtered out in CheckBrickHit
	bra		.staticBrickLoop

.enemyScoring
	lea		EnemyStructs,a0
	move.w	#ENEMIES_DEFAULTMAX,d1
	subq.w	#1,d1
.enemyLoop
	move.l	d0,hPlayerScore(a0)
	lea		ENEMY_STRUCTSIZE(a0),a0
	dbf		d1,.enemyLoop

	; Balance powerups
	moveq	#PWR_EXTRAPOINTS_BASEVALUE,d1
	mulu.w	d0,d1
	move.l	d1,PwrExtraPointsValue(a5)

	; Balance shop items
	move.l	#SHOPITEM_BALL_BASEVALUE,d1
	divs.w	d0,d1
	ext.l	d1
	lea		ItemExtraBall,a0
	move.l	d1,hItemValue0(a0)

	move.l	#SHOPITEM_STEAL_BASEVALUE,d1
	divu.w	d0,d1
	lea		ItemStealFromPlayer0,a0
	move.l	d1,hItemValue0(a0)
	lea		ItemStealFromPlayer1,a0
	move.l	d1,hItemValue0(a0)
	lea		ItemStealFromPlayer2,a0
	move.l	d1,hItemValue0(a0)
	lea		ItemStealFromPlayer3,a0
	move.l	d1,hItemValue0(a0)

	moveq	#SHOPITEM_POINTS_BASEVALUE,d1
	mulu.w	d0,d1
	lea		ItemExtraPointsSmall,a0
	move.l	d1,hItemValue0(a0)

	moveq	#SHOPITEM_BIGPOINTS_BASEVALUE,d1
	mulu.w	d0,d1
	lea		ItemExtraPointsBig,a0
	move.l	d1,hItemValue0(a0)

	rts

; In:	a6 = address to CUSTOM $dff000
InitialBlitPlayers:
	movem.l	a2-a4,-(sp)

	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2

	tst.b	Player3Enabled(a5)
	bmi.s	.isPlayer2Enabled

	lea		Player3(a5),a3
	bsr		CookieBlitToScreenNEW

.isPlayer2Enabled
	tst.b	Player2Enabled(a5)
	bmi.s	.isPlayer1Enabled

	lea		Player2(a5),a3
	bsr		CookieBlitToScreenNEW

.isPlayer1Enabled
	tst.b	Player1Enabled(a5)
	bmi.s	.isPlayer0Enabled

	lea		Player1(a5),a3
	bsr		CookieBlitToScreenNEW

.isPlayer0Enabled
	tst.b	Player0Enabled(a5)
	bmi.s	.exit

	lea		Player0(a5),a3
	bsr		CookieBlitToScreenNEW

.exit
	movem.l	(sp)+,a2-a4
	rts

; Updates player positions based on joystick or keyboard input.
; Checks for ball release.
PlayerUpdates:
	; Performance optimization - skip M68k ABI calling convention

	moveq	#0,d6

	tst.b	Player0Enabled(a5)
	bmi.s	.player1

	lea		CUSTOM+JOY1DAT,a2
	bsr		agdJoyDetectMovement

	lea		Player0(a5),a4
	bsr		UpdatePlayerVerticalPos
	
	bsr		GunCooldown

	move.b	Player0AfterHitCount(a5),d6
	beq		.checkPlayer0Fire
	subq.b	#1,Player0AfterHitCount(a5)

.checkPlayer0Fire
	bsr		CheckPlayer0Fire
	tst.b	d0
	bne.s	.player1
	bsr		CheckBallRelease
	bsr		CheckFireGun
	
	tst.b	d6
	beq		.player1
	bsr		CheckPlayer0Spin
.player1
	tst.b	Player1Enabled(a5)
	bmi.s	.player2
	beq.s	.joy0

	move.w	#PLAYER1_KEYUP,d0
	move.w	#PLAYER1_KEYDOWN,d1
	bsr		DetectUpDown
	bra.s	.updatePlayer1

.joy0
	lea		CUSTOM+JOY0DAT,a2
	bsr		agdJoyDetectMovement
.updatePlayer1
	lea		Player1(a5),a4
	bsr		UpdatePlayerVerticalPos

	bsr		GunCooldown

	move.b	Player1AfterHitCount(a5),d6
	beq		.checkPlayer1Fire
	subq.b	#1,Player1AfterHitCount(a5)

.checkPlayer1Fire
	bsr		CheckPlayer1Fire
	tst.b	d0
	bne.s	.player2
	bsr		CheckBallRelease
	bsr		CheckFireGun

	tst.b	d6
	beq		.player2
	bsr		CheckPlayer1Spin

.player2
	tst.b	Player2Enabled(a5)
	bmi.s	.player3
	beq.s	.joy2

	move.w	#PLAYER2_KEYLEFT,d0
	move.w	#PLAYER2_KEYRIGHT,d1
	bsr		DetectLeftRight
	bra.s	.updatePlayer2

.joy2	; In parallel port
	move.b	CIAA+ciaprb,d3			; Unlike Joy0/1 these bits need no decoding
.updatePlayer2
	lea		Player2(a5),a4
	bsr		UpdatePlayerHorizontalPos	; Process Joy2

	bsr		GunCooldown

	move.b	Player2AfterHitCount(a5),d6
	beq		.checkPlayer2Fire
	subq.b	#1,Player2AfterHitCount(a5)

.checkPlayer2Fire
	bsr		CheckPlayer2Fire
	tst.b	d0
	bne.s	.player3
	bsr		CheckBallRelease
	bsr		CheckFireGun

	tst.b	d6
	beq		.player3
	bsr		CheckPlayer2Spin

.player3
	tst.b	Player3Enabled(a5)
	bmi.s	.exit
	beq.s	.joy3

	move.w	#PLAYER3_KEYLEFT,d0
	move.w	#PLAYER3_KEYRIGHT,d1
	bsr		DetectLeftRight
	bra.s	.updatePlayer3
.joy3	; In parallel port
	move.b	CIAA+ciaprb,d3
	lsr.b	#4,d3
.updatePlayer3
	lea		Player3(a5),a4
	bsr		UpdatePlayerHorizontalPos	; Process Joy3 in upper nibble

	bsr		GunCooldown

	move.b	Player3AfterHitCount(a5),d6
	beq		.checkPlayer3Fire
	subq.b	#1,Player3AfterHitCount(a5)

.checkPlayer3Fire
	bsr		CheckPlayer3Fire
	tst.b	d0
	bne.s	.exit
	bsr		CheckBallRelease
	bsr		CheckFireGun

	tst.b	d6
	beq		.exit
	bsr		CheckPlayer3Spin
.exit
	rts


CpuUpdates:
	IFND	ENABLE_DEBUG_PLAYERS
	lea		Player0(a5),a4
	bsr		CpuVerticalUpdate

	move.b	Player0AfterHitCount(a5),d6
	beq		.cpuPlayer1
	subq.b	#1,Player0AfterHitCount(a5)
	move.b	#JOY_DOWN,d3			; Let player 0 demonstrate spin
	bsr		CheckPlayer0Spin
.cpuPlayer1
	ENDIF

	lea		Player1(a5),a4
	bsr		CpuVerticalUpdate
	lea		Player2(a5),a4
	bsr		CpuHorizontalUpdate
	lea		Player3(a5),a4
	bsr		CpuHorizontalUpdate
	rts

; In:	a4 = Adress to player struct
CpuVerticalUpdate:
	lea		AllBalls+hAllBallsBall0,a0
	move.l	(a0),a0
	move.w	A_Y(a0),d0

	move.w	A_Height(a4),d1			; Try to catch at middle of bat
	lsr.w	d1
	subq.w	#1,d1
	sub.w	d1,d0

	move.w	d0,A_Y(a4)
	add.w	A_Height(a4),d0
	move.w	d0,A_Y_Bottom(a4)

	move.w	#24,d3					; Reached the top?
	sub.w	A_Y(a4),d3
	bpl.s	.setTop

	move.w	#DISP_HEIGHT-24,d3		; Reached the bottom?
	sub.w	A_Y_Bottom(a4),d3
	bls.s	.setBottom

	bra		.exit

.setTop
	move.w	#24,d1
	move.w	d1,A_Y(a4)
	add.w	A_Height(a4),d1
	move.w	d1,A_Y_Bottom(a4)
	bra.s	.exit
.setBottom
	move.w	#DISP_HEIGHT-24,d1
	move.w	d1,A_Y_Bottom(a4)
	sub.w	A_Height(a4),d1
	move.w	d1,A_Y(a4)

.exit
	bsr		CheckBallRelease
	bsr		CheckFireGun
	move.w	#4,A_Y_CurrentSpeed(a4)	; Fake speed to get redraw

	rts

; In:	a4 = Adress to player struct
CpuHorizontalUpdate:
	lea		AllBalls+hAllBallsBall0,a0
	move.l	(a0),a0
	move.w	A_X(a0),d0

	move.w	A_Width(a4),d1			; Try to catch at middle of bat
	lsr.w	d1
	subq.w	#1,d1
	sub.w	d1,d0

	move.w	d0,A_X(a4)
	add.w	A_Width(a4),d0
	move.w	d0,A_X_Right(a4)

	move.w	#DISP_WIDTH-32,d1		; Reached the right?
	sub.w	A_X_Right(a4),d1
	bls.s	.setRight

	move.w	#32,d1
	sub.w	A_X(a4),d1				; Reached the left?
	bpl.w	.setLeft

	bra		.exit

.setRight
	move.w	#DISP_WIDTH-32,d1
	move.w	d1,A_X_Right(a4)
	sub.w	A_Width(a4),d1
	move.w	d1,A_X(a4)
	bra.s	.exit
.setLeft
	move.w	#32,d1
	move.w	d1,A_X(a4)
	add.w	A_Width(a4),d1
	move.w	d1,A_X_Right(a4)
.exit
	bsr		CheckBallRelease
	bsr		CheckFireGun
	move.w	#4,A_X_CurrentSpeed(a4)	; Fake speed to get redraw
	
	rts


; Updates player position given joystick input.
; In:	d3 = Joystic direction bits
; In:	a4 = Adress to player struct
UpdatePlayerVerticalPos:
	cmpi.b	#JOY_NOTHING,d3
	bne		.checkUpDown

	move.w	A_Y_CurrentSpeed(a4),d0	; Check slowdown
	beq		.exit
	bmi		.neg
	subq.w	#1,d0
	bra		.downConfirmed
.neg
	addq.w	#1,d0
	bra		.upConfirmed

.checkUpDown
	move.w	A_Y_Speed(a4),d0
	btst.l	#JOY_UP_BIT,d3
	bne		.down

	neg.w	d0

.upConfirmed	
	move.w	#24,d1					; Reached the top?
	sub.w	A_Y(a4),d1
	bpl		.setTop
	
	bra		.update

.down	btst.l	#JOY_DOWN_BIT,d3
	bne		.exit

.downConfirmed
	move.w	#DISP_HEIGHT-24,d1		; Reached the bottom?
	sub.w	A_Y_Bottom(a4),d1
	bls		.setBottom
.update
	move.w	d0,A_Y_CurrentSpeed(a4)
	beq		.exit
	add.w	d0,A_Y(a4)
	add.w	d0,A_Y_Bottom(a4)

	bsr		CheckVerticalPlayerMove

	bra		.exit

.setTop
	move.w	#24,d1
	move.w	d1,A_Y(a4)
	add.w	A_Height(a4),d1
	move.w	d1,A_Y_Bottom(a4)
	bra		.exit
.setBottom
	move.w	#DISP_HEIGHT-24,d1
	move.w	d1,A_Y_Bottom(a4)
	sub.w	A_Height(a4),d1
	move.w	d1,A_Y(a4)
.exit
	rts

; Moving bat could have consequences.
; In:	d0.w = Bat current speed
; In:	a4 = Address to player
CheckVerticalPlayerMove:
	movem.l	d2-d3/d7/a2,-(sp)

	lea		AllBalls+hAllBallsBall0,a1
.ballLoop
	move.l	(a1)+,d7				; Found ball?
	beq		.exit
	move.l	d7,a0

	tst.w	A_State(a0)				; Stationary?
	bpl		.ballLoop
	cmpa.l	A_OwnerPtr(a0),a4		; ... on this bat?
	bne		.ballLoop

	add.w	d0,A_Y(a0)				; ... then follow this bat.
	add.w	d0,A_Y_Bottom(a0)

	; Ball getting sqashed?
	moveq	#0,d1
	moveq	#0,d2
	move.w	A_Y(a0),d3
	move.w	d3,d2
	swap	d3
	move.w	A_X(a0),d3
	move.w	d3,d1

	; Check upper wall first.
	addq.w	#BALL_DIAMETER/2,d1		; Middle ball X

	lsr.w	#3,d1					; To GAMEAREA column
	lsr.w	#3,d2					; To GAMEAREA row

	lea		GAMEAREA_ROW_LOOKUP,a2
	add.b	d2,d2
	add.b	d2,d2
	add.l	d2,a2
	move.l	(a2),a2					; Row found

	tst.b	(a2,d1.w)				; Collision?
	beq		.checkLowerWall

	addq.w	#BALL_DIAMETER/2,A_Y(a0)	; For better looks - adjust Y
	addq.w	#BALL_DIAMETER/2,A_Y_Bottom(a0)

	bra		.moveBallX

.checkLowerWall
	swap	d3						; Restore Y
	move.w	d3,d2
	addq.w	#BALL_DIAMETER,d2		; Bottom ball
	lsr.w	#3,d2					; To GAMEAREA row

	lea		GAMEAREA_ROW_LOOKUP,a2
	add.b	d2,d2
	add.b	d2,d2
	add.l	d2,a2
	move.l	(a2),a2					; Row found

	tst.b	(a2,d1.l)				; Collision?
	beq		.nextBall

	subq.w	#BALL_DIAMETER/2,A_Y(a0)	; For better looks - adjust Y
	subq.w	#BALL_DIAMETER/2,A_Y_Bottom(a0)

.moveBallX
	cmpa.l	#Variables+Player0,a4	; Set new ball X
	bne		.player1
	move.w	#305,d3
	bra		.moveBallAtLower
.player1
	move.w	#8,d3
.moveBallAtLower
	move.w	d3,A_X(a0)
	addq.w	#BALL_DIAMETER,d3
	move.w	d3,A_X_Right(a0)

.nextBall
	move.l	a0,a2					; It was held on the bat - update sprite
	move.l	d0,-(sp)				; Save batspeed for next iteration
	bsr		MoveSprite
	move.l	(sp)+,d0

	bra		.ballLoop
.exit
	movem.l	(sp)+,d2-d3/d7/a2
	rts

; Updates player position given joystick input.
; In:	d3 = Joystic direction bits
; In:	a4 = Adress to player
UpdatePlayerHorizontalPos:
	cmpi.b	#JOY_NOTHING,d3
	bne		.something

	move.w	A_X_CurrentSpeed(a4),d0	; Check slowdown
	beq		.exit
	bmi		.neg
	subq.w	#1,d0
	bra		.rightConfirmed
.neg
	addq.w	#1,d0
	bra		.leftConfirmed

.something
	; Following btst.l are in range of .b
	; m68k-lint-disable-next-line suspicious/partial-register-write
	move.b	d3,d7
	and.b	#$0f,d7

	move.w	A_X_Speed(a4),d0
;right
	btst.l	#JOY_RIGHT_BIT,d7
	bne		.left

.rightConfirmed
	move.w	#DISP_WIDTH-32,d1		; Reached the right?
	sub.w	A_X_Right(a4),d1
	bls		.setRight
	bra		.update
	
.left  	btst.l	#JOY_LEFT_BIT,d7
	bne.s	.exit

	neg.w	d0

.leftConfirmed
	move.w	#32,d1
	sub.w	A_X(a4),d1				; Reached the left?
	bpl		.setLeft

.update
	move.w	d0,A_X_CurrentSpeed(a4)
	beq		.exit
	add.w	d0,A_X(a4)
	add.w	d0,A_X_Right(a4)

	bsr		CheckHorizontalPlayerMove

	bra		.exit

.setRight
	move.w	#DISP_WIDTH-32,d1
	move.w	d1,A_X_Right(a4)
	sub.w	A_Width(a4),d1
	move.w	d1,A_X(a4)
	bra		.exit
.setLeft
	move.w	#32,d1
	move.w	d1,A_X(a4)
	add.w	A_Width(a4),d1
	move.w	d1,A_X_Right(a4)

.exit
	rts


; Moving bat could have consequences.
; In:	d0.w = Bat current speed
; In:	a4 = Address to player
CheckHorizontalPlayerMove:
	movem.l	d2-d3/d7/a2,-(sp)

	lea		AllBalls+hAllBallsBall0,a1
.ballLoop
	move.l	(a1)+,d7				; Found ball?
	beq		.exit
	move.l	d7,a0

	tst.w	A_State(a0)				; Stationary?
	bpl		.ballLoop
	cmpa.l	A_OwnerPtr(a0),a4		; ... on this bat?
	bne		.ballLoop

	add.w	d0,A_X(a0)				; ... then follow this bat.
	add.w	d0,A_X_Right(a0)

	; Ball getting sqashed?
	moveq	#0,d1
	moveq	#0,d2
	move.w	A_X(a0),d3				; Keep ball X & Y
	swap	d3
	move.w	A_Y(a0),d3
	move.w	d3,d2
	bpl		.yOk					; Ball leaving top of screen?
	moveq	#0,d2
	moveq	#0,d3
.yOk
	swap	d3
	move.w	d3,d1

	addq.w	#BALL_DIAMETER/2,d2		; Middle ball Y

	lsr.w	#3,d1					; To GAMEAREA column
	lsr.w	#3,d2					; To GAMEAREA row

	cmp.b	#3,d1					; Check left bound
	bhi		.leftBoundOk
	moveq	#3,d1
.leftBoundOk
	lea		GAMEAREA_ROW_LOOKUP,a2
	add.b	d2,d2
	add.b	d2,d2
	add.l	d2,a2
	move.l	(a2),a2					; Row found

	tst.b	(a2,d1.w)				; Collision?
	beq		.checkRightWall

	addq.w	#BALL_DIAMETER/2,A_X(a0)	; For better looks - adjust X
	addq.w	#BALL_DIAMETER/2,A_X_Right(a0)

	bra		.moveBallY

.checkRightWall
	sub.l	d1,a2					; Still on same row

	moveq	#40+1+1-4,d1			; Right wall column
	tst.b	(a2,d1.w)				; Collision?
	beq		.nextBall

	subq.w	#BALL_DIAMETER/2,A_X(a0)	; For better looks - adjust X
	subq.w	#BALL_DIAMETER/2,A_X_Right(a0)

.moveBallY
	cmpa.l	#Variables+Player2,a4	; Set new ball Y
	bne		.player3
	move.w	#255-8-7,d3
	bra		.moveBallAtUpper
.player3
	move.w	#8,d3
.moveBallAtUpper
	move.w	d3,A_Y(a0)
	addq.w	#BALL_DIAMETER,d3
	move.w	d3,A_Y_Bottom(a0)

.nextBall
	move.l	a0,a2					; It was held on the bat - update sprite
	move.l	d0,-(sp)				; Save batspeed for next iteration
	bsr		MoveSprite
	move.l	(sp)+,d0

	bra		.ballLoop
.exit
	movem.l	(sp)+,d2-d3/d7/a2
	rts


; In:	a4 = Adress to bat struct
CheckBallRelease:
	move.l	d7,-(sp)

	lea		AllBalls+hAllBallsBall0,a1
.glueBallLoop
	move.l	(a1)+,d7				; Found ball?
	beq.s	.exit
	move.l	d7,a0

	tst.w	A_State(a0)				; Stationary?
	bpl.s	.glueBallLoop
	cmpa.l	A_OwnerPtr(a0),a4		; ... on this bat?
	bne.s	.glueBallLoop

	move.l	A_X_Speed(a0),A_X_CurrentSpeed(a0)	; ... then release it.
	move.l	A_Y_Speed(a0),A_Y_CurrentSpeed(a0)
	move.w	#BALL_MOVING,A_State(a0)
	move.b	#1,B_LeavingBat(a0)		; Give it 2 frames

	st		Paused(a5)				; TODO: Any way to do this only once?

	bra.s	.glueBallLoop
.exit
	move.l	(sp)+,d7
	rts

; In:	a4 = Adress to player struct
GunCooldown:
	tst.w	P_BatGunCooldown(a4)
	beq.s	.exit
	subq.w	#1,P_BatGunCooldown(a4)
.exit
	rts

; In:	a4 = Adress to player struct
CheckFireGun:
	move.w	P_BatEffects(a4),d0
	and.b	#BAT_EFFECT_GUN,d0
	beq.s	.exit

	tst.w	P_BatGunCooldown(a4)
	bne.s	.exit

	bsr		AddBullet

	lea		SFX_SHOT_STRUCT,a0
	bsr		PlaySample
.exit
	rts

; Draws current game level on gamescreen & backing screen
DrawLevelCounter:
	move.l	a2,-(sp)

	lea		THISLEVEL_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	move.w	LevelCount(a5),d0
	bsr		Binary2Decimal
	subq.l	#1,a1					; Overwrite nulltermination
	COPYSTR	a0,a1

	move.l	GAMESCREEN_Ptr(a5),a2
	lea     (RL_SIZE*17*4)+1+RL_SIZE(a2),a2
	bsr		DrawStringBufferSimple

	move.l 	GAMESCREEN_BackPtr(a5),a2
	lea     (RL_SIZE*17*4)+1+RL_SIZE(a2),a2
	bsr		DrawStringBufferSimple

	move.l	(sp)+,a2
	rts

; Out:	d0.b = Zero if firebutton pressed, JOY_NOTHING if not.
CheckAllPossibleFirebuttons:
	move.b	#JOY_NOTHING,d0

	tst.b	KeyArray+KEY_RIGHTSHIFT	; Player 0
	bne		.fire
	; was:
	; btst	#7,CIAA					; Joy1 button0 pressed?
	; beq		.fire
	;------------------------------
	tst.b	CIAA					; Joy1 button0 pressed?
	bpl		.fire
	;------------------------------

	tst.b	KeyArray+PLAYER1_KEYFIRE	; Player 1
	bne		.fire
	btst	#6,CIAA					; Joy0 button0 pressed?
	beq		.fire

	tst.b	KeyArray+PLAYER2_KEYFIRE	; Player 2
	bne		.fire
	btst.b	#JOY2_FIRE0_BIT,CIAB+ciapra
	beq		.fire

	tst.b	KeyArray+PLAYER3_KEYFIRE
	bne		.fire
	btst.b	#JOY3_FIRE0_BIT,CIAB+ciapra
	beq		.fire

	bra		.exit
.fire
	moveq	#0,d0
.exit
	rts

; Awaits configured player buttons.
AwaitAllFirebuttonsReleased:
.l1
	bsr		CheckFirebuttons		; Await firebutton release
	tst.b	d0
	beq.s	.l1
	rts

; Checks configured player buttons.
; Out:	d0.b = Zero if firebutton pressed, JOY_NOTHING if not.
CheckFirebuttons:
	bsr		CheckPlayer0Fire
	tst.b	d0
	beq.s	.done
	bsr		CheckPlayer1Fire
	tst.b	d0
	beq.s	.done
	bsr		CheckPlayer2Fire
	tst.b	d0
	beq.s	.done
	bsr		CheckPlayer3Fire
.done
	rts

; Checks configured player button.
; Out:	d0 = Zero if firebutton pressed, JOY_NOTHING if not.
CheckPlayer0Fire:
	move.b	#JOY_NOTHING,d0

	tst.b	Player0Enabled(a5)
	bmi.s	.exit
	; was:
	; btst	#7,CIAA					; Joy1 button0 pressed?
	; bne.s	.exit
	;------------------------------
	tst.b	CIAA					; Joy1 button0 pressed?
	bmi.s	.exit
	;------------------------------

	moveq	#0,d0
.exit
	rts

; Checks configured player button.
; Out:	d0 = Zero if firebutton pressed, JOY_NOTHING if not.
CheckPlayer1Fire:
	move.b	#JOY_NOTHING,d0

	tst.b	Player1Enabled(a5)
	bmi.s	.exit
	beq.s	.joy0

	tst.b	KeyArray+PLAYER1_KEYFIRE
	beq		.exit
	bra.s	.player1Fire
.joy0
	btst	#6,CIAA					; Joy0 button0 pressed?
	bne.s	.exit

.player1Fire
	moveq	#0,d0
.exit
	rts

; Checks configured player button.
; Out:	d0 = Zero if firebutton pressed, JOY_NOTHING if not.
CheckPlayer2Fire:
	move.b	#JOY_NOTHING,d0

	tst.b	Player2Enabled(a5)
	bmi.s	.exit
	beq.s	.joy2
 
	tst.b	KeyArray+PLAYER2_KEYFIRE
	beq		.exit
	bra.s	.player2Fire
.joy2
	btst.b	#JOY2_FIRE0_BIT,CIAB+ciapra
	bne.s	.exit

.player2Fire
	moveq	#0,d0
.exit
	rts

; Checks configured player button.
; Out:	d0 = Zero if firebutton pressed, JOY_NOTHING if not.
CheckPlayer3Fire:
	move.b	#JOY_NOTHING,d0

	tst.b	Player3Enabled(a5)
	bmi.s	.exit
	beq.s	.joy3

	tst.b	KeyArray+PLAYER3_KEYFIRE
	beq		.exit
	bra.s	.player3Fire
.joy3
	btst.b	#JOY3_FIRE0_BIT,CIAB+ciapra
	bne.s	.exit

.player3Fire
	moveq	#0,d0
.exit
	rts

; In:	d3 = Joystick direction bits
; In:	d6.b = Framecount for spin - THRASHED
; In:	a4 = Adress to player struct
CheckPlayer0Spin:
	cmpi.b	#JOY_NOTHING,d3
	beq		.done

	; lsl.w	#8,d6 -	stack-word-shift-eight
	move.b	d6,-(sp)
	; m68k-lint-disable-next-line suspicious/partial-register-write
	move.w	(sp)+,d6
	clr.b	d6

	move.l	Player0AfterHitBall(a5),a0	; a0 is a ball that bounced off of Bat0

; Up	
	btst.l	#JOY_UP_BIT,d3
	bne		.down

	move.w	A_X(a0),d2				; Spin ball upwards
	addq.w	#BALL_DIAMETER/2,d2
	move.w	A_Y_Bottom(a0),d3		; "Grab" ball from bottom

	sub.l	d6,A_Y_CurrentSpeed(a0)
	bmi		.ballUpJoyUp
	sub.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballUpJoyUp
	add.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords

.down
	move.w	A_X(a0),d2				; Spin ball downwards
	addq.w	#BALL_DIAMETER/2,d2
	move.w	A_Y(a0),d3				; "Grab" ball from top

	add.l	d6,A_Y_CurrentSpeed(a0)
	bmi		.ballUpJoyDown
	add.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballUpJoyDown
	sub.l	d6,A_X_CurrentSpeed(a0)

.saveLineCoords
	move.w	A_X(a4),d0				; Let "grabpoint" be middle of bat
	move.w	A_Height(a4),d1
	lsr.w	d1						; Half of bat-height
	add.w	A_Y(a4),d1

	move.w	d0,SpinBat0X(a5)
	move.w	d1,SpinBat0Y(a5)
	move.w	d2,SpinBat0BallX(a5)
	move.w	d3,SpinBat0BallY(a5)

.done
	rts

; In:	d3.b = Joystick direction bits
; In:	d6.b = Framecount for spin - THRASHED
; In:	a4 = Adress to bat struct
CheckPlayer1Spin:
	cmpi.b	#JOY_NOTHING,d3
	beq		.done

	; lsl.w	#8,d6 -	stack-word-shift-eight
	move.b	d6,-(sp)
	; m68k-lint-disable-next-line suspicious/partial-register-write
	move.w	(sp)+,d6
	clr.b	d6

	move.l	Player1AfterHitBall(a5),a0	; a0 is a ball that bounced off of Bat1

; Up
	btst.l	#JOY_UP_BIT,d3
	bne		.down

	move.w	A_X_Right(a0),d2		; Spin ball upwards
	subq.w	#BALL_DIAMETER/2,d2
	bpl		.validUpX				; Check for negative value
	moveq	#0,d2
.validUpX
	move.w	A_Y_Bottom(a0),d3		; "Grab" ball from bottom

	sub.l	d6,A_Y_CurrentSpeed(a0)
	bmi		.ballUpJoyUp
	add.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballUpJoyUp
	sub.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords

.down
	move.w	A_X_Right(a0),d2		; Spin ball downwards
	subq.w	#BALL_DIAMETER/2,d2
	bpl		.validDownX				; Check for negative value
	moveq	#0,d2
.validDownX
	move.w	A_Y(a0),d3				; "Grab" ball from top

	add.l	d6,A_Y_CurrentSpeed(a0)
	bmi		.ballUpJoyDown
	sub.l	d6,A_X_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballUpJoyDown
	add.l	d6,A_X_CurrentSpeed(a0)

.saveLineCoords
	move.w	A_X_Right(a4),d0		; Let "grabpoint" be middle of bat
	move.w	A_Height(a4),d1
	lsr.w	d1						; Half of bat-height
	add.w	A_Y(a4),d1

	move.w	d0,SpinBat1X(a5)
	move.w	d1,SpinBat1Y(a5)
	move.w	d2,SpinBat1BallX(a5)
	move.w	d3,SpinBat1BallY(a5)

.done
	rts

; In:	d3 = Joystick direction bits
; In:	d6.b = Framecount for spin - THRASHED
; In:	a4 = Adress to player struct
CheckPlayer2Spin:
	cmpi.b	#JOY_NOTHING,d3
	beq		.done

	; lsl.w	#8,d6 -	stack-word-shift-eight
	move.b	d6,-(sp)
	; m68k-lint-disable-next-line suspicious/partial-register-write
	move.w	(sp)+,d6
	clr.b	d6

	move.l	Player2AfterHitBall(a5),a0	; a0 is a ball that bounced off of Bat2

; Left
	btst.l	#JOY_LEFT_BIT,d3
	bne		.right

	move.w	A_X_Right(a0),d2		; "Grab" ball from right side
	move.w	A_Y_Bottom(a0),d3		; Spin ball leftwards
	subq.w	#BALL_DIAMETER/2,d3

	sub.l	d6,A_X_CurrentSpeed(a0)
	bmi		.ballLeftJoyLeft
	sub.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballLeftJoyLeft
	add.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords

.right
	move.w	A_X(a0),d2				; "Grab" ball from left side
	move.w	A_Y_Bottom(a0),d3		; Spin ball rightwards
	subq.w	#BALL_DIAMETER/2,d3

	add.l	d6,A_X_CurrentSpeed(a0)
	bmi		.ballLeftJoyRight
	add.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballLeftJoyRight
	sub.l	d6,A_Y_CurrentSpeed(a0)

.saveLineCoords
	move.w	A_Width(a4),d0			; Let "grabpoint" be middle of bat
	lsr.w	d0						; Half of bat-width
	add.w	A_X(a4),d0
	move.w	A_Y(a4),d1

	move.w	d0,SpinBat2X(a5)
	move.w	d1,SpinBat2Y(a5)
	move.w	d2,SpinBat2BallX(a5)
	move.w	d3,SpinBat2BallY(a5)

.done
	rts

; In:	d3 = Joystick direction bits
; In:	d6.b = Framecount for spin - THRASHED
; In:	a4 = Adress to player struct
CheckPlayer3Spin:
	cmpi.b	#JOY_NOTHING,d3
	beq		.done

	; lsl.w	#8,d6 -	stack-word-shift-eight
	move.b	d6,-(sp)
	; m68k-lint-disable-next-line suspicious/partial-register-write
	move.w	(sp)+,d6
	clr.b	d6

	move.l	Player3AfterHitBall(a5),a0	; a0 is a ball that bounced off of Bat3

; Left
	btst.l	#JOY_LEFT_BIT,d3
	bne		.right

	move.w	A_X_Right(a0),d2		; "Grab" ball from right side
	move.w	A_Y_Bottom(a0),d3		; Spin ball leftwards
	subq.w	#BALL_DIAMETER/2,d3
	bpl		.validLeftY				; Check for negative value
	moveq	#0,d3
.validLeftY

	sub.l	d6,A_X_CurrentSpeed(a0)
	bmi		.ballLeftJoyLeft
	add.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballLeftJoyLeft
	sub.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords

.right
	move.w	A_X(a0),d2				; "Grab" ball from left side
	move.w	A_Y_Bottom(a0),d3		; Spin ball rightwards
	subq.w	#BALL_DIAMETER/2,d3
	bpl		.validRightY			; Check for negative value
	moveq	#0,d3
.validRightY
	
	add.l	d6,A_X_CurrentSpeed(a0)
	bmi		.ballLeftJoyRight
	sub.l	d6,A_Y_CurrentSpeed(a0)
	bra		.saveLineCoords
.ballLeftJoyRight
	add.l	d6,A_Y_CurrentSpeed(a0)

.saveLineCoords
	move.w	A_Width(a4),d0			; Let "grabpoint" be middle of bat
	lsr.w	d0						; Half of bat-width
	add.w	A_X(a4),d0
	move.w	A_Y_Bottom(a4),d1

	move.w	d0,SpinBat3X(a5)
	move.w	d1,SpinBat3Y(a5)
	move.w	d2,SpinBat3BallX(a5)
	move.w	d3,SpinBat3BallY(a5)

.done
	rts

; Clear previously drawn line using XOR.
; In:	a0 = Address to line coordinates between bat and ball
; In:	a6 = address to CUSTOM $dff000
SpinlineXOr:
	moveq	#0,d0
	moveq	#0,d1
	moveq	#0,d2
	moveq	#0,d3

	move.l	a0,-(sp)				; Preserve for easy clearing of coords later

	move.w	(a0)+,d0
	move.w	(a0)+,d1
	move.w	(a0)+,d2
	move.w	(a0),d3

	move.l	GAMESCREEN_Ptr(a5),a0
	lea		RL_SIZE(a0),a0
	; was:
	; move.l	#RL_SIZE*4,d4
	;------------------------------
	moveq	#(RL_SIZE*4)/2,d4		; Bitplane width
	add.b	d4,d4
	;------------------------------
	bsr		SimplelineXor

	move.l	(sp)+,a0

	rts