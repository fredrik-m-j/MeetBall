; Ball logic

	; include	'common.asm'

InitBalls:
	; Generic ball bob
	move.l	BobsBitmapbasePtr(a5),d0
	moveq	#28,d1
	add.l	d1,d0
	move.l	d0,d1
	addi.l	#RL_SIZE*(7+5)*4,d1

	lea		GenericBallBob,a0
	move.l	d0,hAddress(a0)
	move.l	d1,hSprBobMaskAddress(a0)

	; Set Ball0
	lea		AllBalls+hAllBallsBall0,a1
	lea		Ball0(a5),a0
	move.l	a0,(a1)
	; ... and sprite pointers
	move.l	#Spr_Ball0,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR0PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	; ... and the rest
	move.l	#Breachball0Map,A_AnimMap(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball1(a5),a0
	move.l	#Spr_Ball1,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR2PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	move.l	#Breachball1Map,A_AnimMap(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball2(a5),a0
	move.l	#Spr_Ball2,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR4PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	move.l	#Breachball2Map,A_AnimMap(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball3(a5),a0
	move.l	#Spr_Ball3,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR1PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball4(a5),a0
	move.l	#Spr_Ball4,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR3PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball5(a5),a0
	move.l	#Spr_Ball5,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR5PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball6(a5),a0
	move.l	#Spr_Ball6,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR6PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	lea		Ball7(a5),a0
	move.l	#Spr_Ball7,B_Spr+Spr_Handle(a0)
	move.l	Copper_SPR7PTL(a5),B_Spr+Spr_CopSpritePtr(a0)
	st		A_Index(a0)				; -1 = ANIMATION OFF
	move.b	#7,A_LastIndex(a0)
	clr.l	A_OwnerPtr(a0)
	move.w	#BALL_HELD,A_State(a0)

	rts

; In:	a6 = address to CUSTOM $dff000
BallUpdates:
	lea		AllBalls,a1
	move.l	(a1)+,d7				; a1 = hAllBallsBall0

	move.l	d7,d6
	moveq	#0,d3
	st		BallsMovingFlag(a5)

.ballLoop
	move.l	(a1)+,a0
	tst.w	A_State(a0)				; Stationary or glued?
	bmi.w	.doneBall

	clr.b	BallsMovingFlag(a5)		; Ball(s) moving flag

	tst.b	GameTick(a5)
	bne.s	.update

	; Ball(s) are in motion but softlock-timer has run out
	addq.w	#1,A_X(a0)				; Prevent soft-lock by moving ball a bit
	addq.w	#2,A_Y(a0)
	addq.w	#1,B_X_Right(a0)
	addq.w	#2,B_Y_Bottom(a0)
	move.b	#SOFTLOCK_FRAMES,GameTick(a5)	; Reset soft-lock timer
.update
; TopLeft
	move.l	A_X(a0),d0
	move.l	A_Y(a0),d1
	add.l	A_X_CurrentSpeed(a0),d0
	add.l	A_Y_CurrentSpeed(a0),d1
	move.l	d0,A_X(a0)
	move.l	d1,A_Y(a0)
; BottomRight
	add.l	#BALL_DIAMETER<<16,d0
	add.l	#BALL_DIAMETER<<16,d1
	move.l	d0,B_X_Right(a0)
	move.l	d1,B_Y_Bottom(a0)

	
	; TODO: done elsewhere???
	
	; Ball moved off-screen?
	; cmp.w   #DISP_WIDTH+BALL_DIAMETER,d0
	; bhs		.lostBall
	; cmp.w   #-BALL_DIAMETER,d0
	; ble		.lostBall
	; cmp.w   #DISP_HEIGHT+BALL_DIAMETER,d1
	; bhs		.lostBall
	; cmp.w   #-BALL_DIAMETER,hSprBobBottomRightYPos(a0)
	; ble		.lostBall



	swap	d0
	cmp.w	#DISP_WIDTH+BALL_DIAMETER,d0
	bhs		.lostBall
	cmp.w	#-BALL_DIAMETER,d0
	ble		.lostBall
	swap	d1
	cmp.w   #DISP_HEIGHT+BALL_DIAMETER,d1
	bhs		.lostBall
	cmp.w   #-BALL_DIAMETER,B_Y_Bottom(a0)
	ble		.lostBall

	bra		.doneBall

.lostBall
	cmp.l	AllBalls,d3				; Lost all balls on GAMEAREA?
	beq		.subBallsLeft
	
	addq.b	#1,d3
	bsr		ResetBallStruct			; Reset sprite
	move.l	B_Spr+Spr_Handle(a0),a2
	clr.l	hVStart(a2)				; Disarm sprite
	clr.l	-4(a1)					; Remove from AllBalls
	bra		.doneBall

.subBallsLeft
	subq.b	#1,BallsLeft(a5)
	move.l	A_OwnerPtr(a0),d0		; Let "ballowner" have next serve

	move.w	#SOFTLOCK_FRAMES<<8+ANTIBOREDOM_SEC,GameTick(a5)	; Reset soft-lock + boredom counters
	bsr		ResetBalls
	bsr		RestorePlayerAreas
	bsr		ClearProtectiveTiles
	bsr		ResetPlayers
	bsr		MoveBall0ToOwner
	bsr		DrawAvailableBalls
	bsr		ClearPowerup
	bsr		ClearActivePowerupEffects
	bsr		InitPlayerBobs
	bsr		InitialBlitPlayers
	bsr		ClearKeyboardFire
	bsr		AwaitAllFirebuttonsReleased
	bra		.exit

.doneBall
	dbf		d7,.ballLoop

	tst.b	BallspeedTick(a5)		; Update speed?
	bne.s	.compactBallList

	move.b  BallspeedFrameCount(a5),BallspeedTick(a5)

	tst.b	BallsMovingFlag(a5)		; Any ball(s) moving?
	bne.s	.compactBallList
	
	bsr		IncreaseBallspeed

.compactBallList
	tst.b	d3						; Any lost extra balls?
	beq.s	.exit

	moveq	#8-1,d7					; TODO: Dynamic number of extra balls?
	lea		AllBalls+hAllBallsBall0,a0
	lea		AllBalls+hAllBallsBall1,a1
.compactLoop	    ; Compact the extra ball list
	move.l	(a1)+,d0

	tst.l	(a0)
	beq.s	.tryMove
	bne.s	.next
.tryMove
	tst.l	d0
	beq.s	.skip
	move.l	d0,(a0)
	clr.l	-4(a1)
.next
	addq.l	#4,a0
.skip
	dbf		d7,.compactLoop

	sub.b	d3,d6
	move.l	d6,AllBalls				; Update number of active balls

	tst.b	InsanoState(a5)
	bmi		.exit

	cmp.b	#2,d6
	bhi		.exit

	bsr		ReassignAndEndInsanoBallz

.exit
	rts


; Whatever balls are left from InsaonoBallz goes into Ball0-2 stucts.
; This might include disarming some of ballsprites 3-7.
ReassignAndEndInsanoBallz:
	movem.l	a2/a3,-(sp)

	lea		AllBalls+hAllBallsBall0,a3
	moveq	#2,d1
.l
	move.l	(a3)+,d0				; Slot empty?
	beq		.insanoOff

	cmp.l	#Variables+Ball0,d0		; Is slot occupied by ball 3-7?
	beq		.setColor
	cmp.l	#Variables+Ball1,d0
	beq		.setColor
	cmp.l	#Variables+Ball2,d0
	beq		.setColor

	lea		Ball0(a5),a0	
	move.l	Ball0+B_Spr+Spr_Handle(a5),a2	; Find available multiball - check sprite pointer
	tst.l	(a2)
	beq		.checkAvailableBall
	lea		Ball1(a5),a0
	move.l	B_Spr+Spr_Handle(a0),a2
	tst.l	(a2)
	beq		.checkAvailableBall
	lea		Ball2(a5),a0
	move.l	B_Spr+Spr_Handle(a0),a2
	tst.l	(a2)
	beq		.checkAvailableBall

	sub.l	a0,a0

.checkAvailableBall
	cmpa.w	#0,a0					; None available? Word operand is sign-extended.
	beq		.insanoOff				; Should not happen

	move.l	a0,-4(a3)				; Set ballstruct address in AllBalls
	
	move.l	d0,a2					; Source
	move.l	a0,d0					; Keep destination
	REASGNBL	a2,a0
	move.l	B_Spr+Spr_Handle(a0),a0	; Arm sprite -> this ball is non-available in next loop iterations
	move.l	B_Spr+Spr_Handle(a2),a2
	move.l	(a2),(a0)
	clr.l	(a2)					; Disarm source sprite
.setColor
	move.l	d0,a0
	move.l	A_OwnerPtr(a0),a1
	bsr		SetBallColor

	dbf		d1,.l

.insanoOff
	st		InsanoState(a5)			; INSANOSTATE_INACTIVE

	movem.l	(sp)+,a2/a3
	rts      

; Checks and returns first ball whose sprite is disarmed (from Ball0-Ball2).
; Out:  a0 = unused multiball or $0
GetAvailableMultiball:
	lea		Ball0(a5),a0
	tst.l	B_Spr+Spr_Handle(a0)
	beq		.exit

	lea		Ball1(a5),a0
	tst.l	B_Spr+Spr_Handle(a0)
	beq		.exit

	lea		Ball2(a5),a0
	tst.l	B_Spr+Spr_Handle(a0)
	beq		.exit

	sub.l	a0,a0
.exit
	rts

; Used for resolving inconclusive collision detection.
; Moves ball back 1/8 th towards the coordinates (where ball was in previous frame).
; In:   a2 = address to ball structure
MoveBallBack:
	move.l	d2,-(sp)

	; X values
	move.w  hSprBobTopLeftXPos(a2),d0
	move.w  hSprBobBottomRightXPos(a2),d1

	move.w  hSprBobXCurrentSpeed(a2),d2
	bpl.s	.positiveX

	neg.w	d2
	lsr.w	#3,d2
	add.w	d2,d0
	add.w	d2,d1
	bra.s	.setX
.positiveX
	lsr.w	#3,d2
	sub.w	d2,d0
	sub.w	d2,d1
.setX
	move.w  d0,hSprBobTopLeftXPos(a2)
	move.w  d1,hSprBobBottomRightXPos(a2)

	; Y values
	move.w  hSprBobTopLeftYPos(a2),d0
	move.w  hSprBobBottomRightYPos(a2),d1

	move.w  hSprBobYCurrentSpeed(a2),d2
	bpl.s	.positiveY

	neg.w	d2
	lsr.w	#3,d2
	add.w	d2,d0
	add.w	d2,d1
	bra.s	.setY
.positiveY
	lsr.w	#3,d2

	sub.w	d2,d0
	sub.w	d2,d1
.setY
	move.w  d0,hSprBobTopLeftYPos(a2)
	move.w  d1,hSprBobBottomRightYPos(a2)

	move.l	(sp)+,d2
	rts

ResetBalls:
	clr.l	Spr_Ball1				; Disarm other balls
	clr.l	Spr_Ball2
	clr.l	Spr_Ball3
	clr.l	Spr_Ball4
	clr.l	Spr_Ball5
	clr.l	Spr_Ball6
	clr.l	Spr_Ball7
	
	lea		Ball0(a5),a0
	bsr		ResetBallStruct
	lea		Ball1(a5),a0
	bsr		ResetBallStruct
	lea		Ball2(a5),a0
	bsr		ResetBallStruct
	lea		Ball3(a5),a0
	bsr		ResetBallStruct
	lea		Ball4(a5),a0
	bsr		ResetBallStruct
	lea		Ball5(a5),a0
	bsr		ResetBallStruct
	lea		Ball6(a5),a0
	bsr		ResetBallStruct
	lea		Ball7(a5),a0
	bsr		ResetBallStruct

; Reset BallList
	lea		AllBalls,a0
	clr.l	(a0)+
	move.l	#Variables+Ball0,(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)+
	clr.l	(a0)

	lea		Ball0(a5),a0			; Reset Ball0
	tst.l	A_OwnerPtr(a0)
	bne.s	.setBallColor

; Find BallOwner
	lea		Ball1(a5),a1
	move.l	A_OwnerPtr(a1),d0
	beq.s	.ball2

	move.l	d0,A_OwnerPtr(a0)		; Set ballowner for Ball0
	bra.s	.setBallColor
.ball2
	lea		Ball2(a5),a1
	move.l  A_OwnerPtr(a1),A_OwnerPtr(a0)   ; Set ballowner for Ball0

.setBallColor
	move.l	A_OwnerPtr(a0),a1
	bsr		SetBallColor

	bsr		ResetBallspeeds

	rts

; Resets animated balls etc.
; In:	a0 = adress to ball struct
ResetBallStruct:
	cmpa.l	#Variables+Ball0,a0
	bne.s	.ball1
	move.l	#Spr_Ball0,B_Spr+Spr_Handle(a0)
	bra		.continue
.ball1
	cmpa.l	#Variables+Ball1,a0
	bne.s	.ball2
	move.l	#Spr_Ball1,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball2
	cmpa.l	#Variables+Ball2,a0
	bne.s	.ball3
	move.l	#Spr_Ball2,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball3
	cmpa.l	#Variables+Ball3,a0
	bne.s	.ball4
	move.l	#Spr_Ball3,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball4
	cmpa.l	#Variables+Ball4,a0
	bne.s	.ball5
	move.l	#Spr_Ball4,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball5
	cmpa.l	#Variables+Ball5,a0
	bne.s	.ball6
	move.l	#Spr_Ball5,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball6
	cmpa.l	#Variables+Ball6,a0
	bne.s	.ball7
	move.l	#Spr_Ball6,B_Spr+Spr_Handle(a0)
	bra.s	.continue
.ball7
	move.l	#Spr_Ball7,B_Spr+Spr_Handle(a0)

.continue
	st		A_Index(a0)				; Animation OFF
	IFND	ENABLE_BALLRELEASE
	move.w	#BALL_HELD,A_State(a0)
	ENDIF
	clr.l	A_X_CurrentSpeed(a0)
	clr.l	A_Y_CurrentSpeed(a0)
	clr.w	B_Effects(a0)

	move.l	B_Spr+Spr_CopSpritePtr(a0),a2

	move.l	B_Spr+Spr_Handle(a0),d1
	move.w	d1,(a2)					; New sprite pointers
	swap	d1
	move.w	d1,4(a2)

	rts

; Override/set sprite colors
; In:	a0 = adress to ball
; In:	a1 = adress to bat that has accent colors
SetBallColor:
	move.l	a2,-(sp)

	cmpa.l	#Variables+Ball0,a0
	bne.s	.b1

	lea		CUSTOM+COLOR17,a2
	bra.s	.setColor
.b1
	cmpa.l	#Variables+Ball1,a0
	bne.s	.b2

	lea		CUSTOM+COLOR21,a2
	bra.s	.setColor
.b2
	lea		CUSTOM+COLOR25,a2

.setColor
	move.l  hSprBobAccentCol1(a1),(a2)+ ; also sets Col2 
	move.w	#$eee,(a2)

	move.l	(sp)+,a2
	rts

; Sets accent color on all balls given the bat/ballowner.
; In:	a1 = adress to bat
Set3BallColor:
	lea		CUSTOM+COLOR17,a0
	move.l  hSprBobAccentCol1(a1),(a0)+	; also sets Col2 
	move.w	#$eee,(a0)
	lea		CUSTOM+COLOR21,a0
	move.l  hSprBobAccentCol1(a1),(a0)+ ; also sets Col2 
	move.w	#$eee,(a0)
	lea		CUSTOM+COLOR25,a0
	move.l  hSprBobAccentCol1(a1),(a0)+ ; also sets Col2 
	move.w	#$eee,(a0)

	rts

; Draws the balls that are available to player(s) of this game.
; In:	a6 = address to CUSTOM $dff000
DrawAvailableBalls:
	movem.l	d2/d7/a3-a4,-(sp)

	move.l 	GAMESCREEN_PristinePtr(a5),a0       ; Clear balls
	lea		RL_SIZE*10*4(a0),a0
	move.l	GAMESCREEN_Ptr(a5),a1
	lea		RL_SIZE*10*4(a1),a1
	moveq	#RL_SIZE-10,d1
	move.w	#(64*7*4)+5,d2
	bsr		CopyRestoreGamearea


	lea		GAMEAREA,a0				; Terrible! Redraw default top left wall - was just overwritten
	moveq	#41+1,d0
	moveq	#1,d2
	WAITBLIT
	bsr		VerticalFillPlayerArea

	moveq	#0,d7					; (dbf is word-sized)
	move.b	BallsLeft(a5),d7
	subq.b	#2,d7					; Any spares left?
	bmi		.skip

	move.l	GAMESCREEN_Ptr(a5),a4	; Blit spares
	movea.l	a4,a2
	lea		GenericBallBob,a3
	move.l  #$0009000a,hSprBobTopLeftXPos(a3)	; X & Y
.loop
	bsr		CookieBlitToScreen
	addq.w	#8,hSprBobTopLeftXPos(a3)
	dbf		d7,.loop


	tst.b	InsanoState(a5)			; Overwrote protective walls?
	bmi		.skip
	cmp.b   #INSANOSTATE_PHAZE101OUT,InsanoState(a5)
	beq		.skip

	moveq	#6-1,d0
.loop2
	move.l	GAMESCREEN_Ptr(a5),a0
	lea		(RL_SIZE*8*4)+4(a0),a0
	add.l	d0,a0
	CPUCLR88	a0

	dbf		d0,.loop2

.skip
	move.l	GAMESCREEN_Ptr(a5),a0	; Copy to back
	lea		RL_SIZE*10*4(a0),a0
	move.l	GAMESCREEN_BackPtr(a5),a1
	lea		RL_SIZE*10*4(a1),a1
	moveq	#RL_SIZE-10,d1
	move.w	#(64*7*4)+5,d2
	bsr		CopyRestoreGamearea

	movem.l	(sp)+,d2/d7/a3-a4
	rts

ResetBallspeeds:
	move.l	BallspeedBase(a5),d0
	lsr.l	#VC_POW,d0				; Adaptation to legacy 10:6
	move.l	d0,BallSpeedx1(a5)
	add.l	BallSpeedx1(a5),d0
	move.l	d0,BallSpeedx2(a5)
	add.l	BallSpeedx1(a5),d0
	move.l	d0,BallSpeedx3(a5)
	rts

; Increases current speed of all balls.
IncreaseBallspeed:
	movem.l	d2/d4-d6,-(sp)

	move.l	BallSpeedx1(a5),d1
	cmp.l	#BALL_MAXSPEED<<16,d1	; Are we getting into buggy territory?
	bhi.s	.resetRampup			; At max - no need to try this as often
	move.l	BallSpeedx2(a5),d2

	lea		AllBalls,a1
	move.l	(a1)+,d6				; a1 = hAllBallsBall0
.ballLoop
	move.l	(a1)+,a0

	move.l	A_X_CurrentSpeed(a0),d4
	move.l	A_Y_CurrentSpeed(a0),d5
	beq		.doneBall				; Glued?
	bsr		IncreaseBallspeedXY

	; move.w  d4,hSprBobYCurrentSpeed(a0)
	; move.w	d4,hSprBobYSpeed(a0)
	; swap	d4
	; move.w  d4,hSprBobXCurrentSpeed(a0)
	; move.w	d4,hSprBobXSpeed(a0)

	; moveq	#0,d5					; Adaptation to legacy 10:6
	; move.w	d4,d5
	; swap	d5
	; lsr.l	#VC_POW,d5

	; swap	d4
	; moveq	#0,d5					; Adaptation to legacy 10:6
	; move.w	d4,d5
	; swap	d5
	; ; lsr.l	#VC_POW,d5
	; move.l  d5,hSprBobXCurrentSpeed(a0)
	; move.l	d5,hSprBobXSpeed(a0)

	move.l	d4,A_X_CurrentSpeed(a0)
	move.l	d4,A_X_Speed(a0)
	move.l	d5,A_Y_CurrentSpeed(a0)
	move.l	d5,A_Y_Speed(a0)

.doneBall
	dbf		d6,.ballLoop

	add.l	#1<<9,BallSpeedx1(a5)
	add.l	#2<<9,BallSpeedx2(a5)
	add.l	#3<<9,BallSpeedx3(a5)
	bra		.exit

.resetRampup
	move.b  BallspeedFrameCountCopy(a5),BallspeedFrameCount(a5)
.exit
	movem.l	(sp)+,d2/d4-d6
	rts

; Decreases current speed of all balls.
DecreaseBallspeed:
	movem.l	d1/d2,-(sp)

	move.l	BallSpeedx1(a5),d1
	cmp.w	#MIN_BALLSPEED,d1
	blo.s	.exit
	move.l	BallSpeedx2(a5),d2

	lea		AllBalls,a1
	move.l	(a1)+,d6				; a1 = hAllBallsBall0
.ballLoop
	move.l	(a1)+,a0

	move.l	A_X_CurrentSpeed(a0),d4
	beq		.decY					; Glued?
	bsr		DecreaseBallspeedXY
	move.l	d4,A_X_CurrentSpeed(a0)
	move.l	d4,A_X_Speed(a0)
.decY
	move.w	A_Y_CurrentSpeed(a0),d4
	beq		.doneBall				; Glued?
	bsr		DecreaseBallspeedXY
	move.w	d4,A_Y_CurrentSpeed(a0)
	move.w	d4,A_Y_Speed(a0)
.doneBall
	dbf		d6,.ballLoop

	sub.l	#3<<9,BallSpeedx1(a5)
	sub.l	#6<<9,BallSpeedx2(a5)
	sub.l	#9<<9,BallSpeedx3(a5)
.exit
	movem.l	(sp)+,d1/d2
	rts

; In:	d1.l = speedcomponent 1
; In:	d2.l = speedcomponent 2
; In:	d4.l = Ball X.l speed
; In:	d5.l = Ball Y.l speed
; Out:	d4.l = Updated values for X and Y speeds
IncreaseBallspeedXY:
	; moveq	#-1,d0
; .start
; 	tst.w	d4						; Y
; 	bmi.s	.negative

; 	cmp.w	d4,d1
; 	bne		.tryPos2
; 	addq.w	#1,d4
; 	bra		.done
; .tryPos2
; 	cmp.w	d4,d2
; 	bne		.doPos3
; 	addq.w	#2,d4
; 	bra		.done
; .doPos3
; 	addq.w	#3,d4
; 	bra		.done

; .negative
; 	neg.w	d4

; 	cmp.w	d4,d1
; 	bne		.try2
; 	addq.w	#1,d4
; 	bra		.doneNeg
; .try2
; 	cmp.w	d4,d2
; 	bne		.do3
; 	addq.w	#2,d4
; 	bra		.doneNeg
; .do3
; 	addq.w	#3,d4
; .doneNeg

; 	neg.w	d4
; .done
	
; 	swap	d4

; 	tst.b	d0
; 	beq		.doneDone
; 	clr.b	d0
; 	bra		.start

; .doneDone

	tst.l	d4						; X
	bmi.s	.negativeX

	cmp.l	d4,d1
	bne		.tryPos2X
	add.l	#1<<SPEED_FACTOR,d4
	bra		.doneX
.tryPos2X
	cmp.l	d4,d2
	bne		.doPos3X
	add.l	#2<<SPEED_FACTOR,d4
	bra		.doneX
.doPos3X
	add.l	#3<<SPEED_FACTOR,d4
	bra		.doneX

.negativeX
	neg.l	d4

	cmp.l	d4,d1
	bne		.try2X
	add.l	#1<<SPEED_FACTOR,d4
	bra		.doneXNegative
.try2X
	cmp.l	d4,d2
	bne		.do3X
	add.l	#2<<SPEED_FACTOR,d4
	bra		.doneXNegative
.do3X
	add.l	#3<<SPEED_FACTOR,d4
.doneXNegative
	neg.l	d4
.doneX
	
	tst.l	d5						; Y
	bmi.s	.negativeY

	cmp.l	d5,d1
	bne		.tryPos2Y
	add.l	#1<<SPEED_FACTOR,d5
	bra		.doneX
.tryPos2Y
	cmp.l	d5,d2
	bne		.doPos3Y
	add.l	#2<<SPEED_FACTOR,d5
	bra		.doneY
.doPos3Y
	add.l	#3<<SPEED_FACTOR,d5
	bra		.doneY

.negativeY
	neg.l	d5

	cmp.l	d5,d1
	bne		.try2Y
	add.l	#1<<SPEED_FACTOR,d5
	bra		.doneYNegative
.try2Y
	cmp.l	d5,d2
	bne		.do3Y
	add.l	#2<<SPEED_FACTOR,d5
	bra		.doneYNegative
.do3Y
	add.l	#3<<SPEED_FACTOR,d5
.doneYNegative

	neg.l	d5
.doneY

	rts

; ; In:	d1.w = speedcomponent 1
; ; In:	d2.w = speedcomponent 2
; ; In:	d4.w = X or Y speed
; ; Out:	d4.w = Updated value for X or Y speed
; DecreaseBallspeedXY:
; 	tst.w	d4
; 	bmi.s	.negative

; 	bsr		GetDecreasedSpeedXY
; 	bra.s	.done
; .negative
; 	neg.w	d4
; 	bsr		GetDecreasedSpeedXY
; 	neg.w	d4
; .done
; 	rts

; In:	d1.l = speedcomponent 1
; In:	d2.l = speedcomponent 2
; In:	d4.l = X or Y speed
; Out:	d4.l = Updated value for X or Y speed
DecreaseBallspeedXY:
	tst.l	d4
	bmi.s	.negative

	bsr		GetDecreasedSpeedXY
	bra.s	.done
.negative
	neg.l	d4
	bsr		GetDecreasedSpeedXY
	neg.l	d4
.done
	rts

; ; In:	d1.w = speedcomponent 1
; ; In:	d2.w = speedcomponent 2
; ; In:	d4.w = X or Y speed
; ; Out:	d4.w = Updated value for X or Y speed
; GetDecreasedSpeedXY:
; 	cmp.w	d4,d1
; 	bne.s	.try2
; 	subq.w	#3,d4
; 	bra.s	.done
; .try2
; 	cmp.w	d4,d2
; 	bne.s	.do3
; 	subq.w	#6,d4
; 	bra.s	.done
; .do3
; 	sub.w	#9,d4
; .done
; 	rts

; In:	d1.l = speedcomponent 1
; In:	d2.l = speedcomponent 2
; In:	d4.l = X or Y speed
; Out:	d4.l = Updated value for X or Y speed
GetDecreasedSpeedXY:
	cmp.l	d4,d1
	bne.s	.try2
	sub.l	#3<<SPEED_FACTOR,d4
	bra.s	.done
.try2
	cmp.l	d4,d2
	bne.s	.do3
	sub.l	#6<<SPEED_FACTOR,d4
	bra.s	.done
.do3
	sub.l	#9<<SPEED_FACTOR,d4
.done
	rts


MoveBall0ToOwner:
	lea		Ball0(a5),a0
	move.l	A_OwnerPtr(a0),a1

	cmpa.l	#Bat0,a1
	bne.s	.bat1

	move.l  BallSpeedx3(a5),A_X_Speed(a0)	; Set speed, awaiting release
	neg.l	A_X_Speed(a0)
	move.l	BallSpeedx1(a5),A_Y_Speed(a0)
	neg.l	A_Y_Speed(a0)

	move.w  hSprBobTopLeftXPos(a1),d0	; Set position
	subq.w	#BALL_DIAMETER,d0
	move.w	d0,A_X(a0)
	move.w  hSprBobTopLeftYPos(a1),d1
	addi.w	#$d,d1
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	move.w	d0,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,d1
	move.w	d1,B_Y_Bottom(a0)

.bat1
	cmpa.l	#Bat1,a1
	bne.s	.bat2

	move.l	BallSpeedx3(a5),A_X_Speed(a0)	; Set speed, awaiting release
	move.l	BallSpeedx1(a5),A_Y_Speed(a0)

	move.w  hSprBobBottomRightXPos(a1),d0
	move.w	d0,A_X(a0)
	move.w  hSprBobTopLeftYPos(a1),d1
	addi.w	#$f,d1
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	move.w	d0,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,d1
	move.w	d1,B_Y_Bottom(a0)
.bat2
	cmpa.l	#Bat2,a1
	bne.s	.bat3

	move.l	BallSpeedx1(a5),A_X_Speed(a0)	; Set speed, awaiting release
	move.l	BallSpeedx3(a5),A_Y_Speed(a0)
	neg.w	A_Y_Speed(a0)

	move.w  hSprBobTopLeftXPos(a1),d0
	move.w	hSprBobWidth(a1),d1
	lsr.w	d1
	add.w	d1,d0
	move.w	d0,A_X(a0)
	move.w  hSprBobTopLeftYPos(a1),d1
	subq.w	#BALL_DIAMETER,d1
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	move.w	d0,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,d1
	move.w	d1,B_Y_Bottom(a0)
.bat3
	cmpa.l	#Bat3,a1
	bne.s	.exit

	move.l	BallSpeedx1(a5),A_X_Speed(a0)   ; Set speed, awaiting release
	neg.l	A_X_Speed(a0)
	move.l	BallSpeedx3(a5),A_Y_Speed(a0)

	move.w  hSprBobTopLeftXPos(a1),d0
	move.w	hSprBobWidth(a1),d1
	lsr.w	d1
	add.w	d1,d0
	subq.w	#6,d0					; Adjust relative ball position
	move.w	d0,A_X(a0)
	move.w  hSprBobBottomRightYPos(a1),d1
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	move.w	d0,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,d1
	move.w	d1,B_Y_Bottom(a0)
.exit
	clr.b	Paused(a5)

	rts


Insanoballz:
	tst.b	InsanoState(a5)
	bne		.insano

	; Check if ball is too close to borders (possibly leading to ball-trapped-in-wall)

	; bsr     IsBallNearScreenEdge
	; tst.b   d0
	; beq     .exit

	bsr		DecreaseBallspeed

	move.l	BallSpeedx1(a5),d1
	cmp.l	#MIN_BALLSPEED,d1
	bhi		.exit

	; Reached min ball speed - set neutral ball color for all sprites
	lea		CUSTOM+COLOR17,a2
	move.l	#$04440999,(a2)+
	move.w	#$fff,(a2)
	lea		CUSTOM+COLOR21,a2
	move.l	#$04440999,(a2)+
	move.w	#$fff,(a2)
	lea		CUSTOM+COLOR25,a2
	move.l	#$04440999,(a2)+
	move.w	#$fff,(a2)
	lea		CUSTOM+COLOR29,a2 
	move.l	#$04440999,(a2)+
	move.w	#$fff,(a2)

	move.l  AllBalls+hAllBallsBall0,a2

	cmpa.l	#Variables+Ball0,a2
	beq		.populateAllBalls

	; Reassign active ball to Ball0
	lea		Ball0(a5),a0
	REASGNBL	a2,a0

.populateAllBalls
	; Add more balls
	lea		Ball0(a5),a0
	lea		Ball1(a5),a1
	lea		Ball2(a5),a2
	lea		Ball3(a5),a3

	lea		AllBalls,a4
	moveq	#8-1,d0
	move.l	d0,hAllBallsActive(a4)
	move.l	a0,hAllBallsBall0(a4)
	move.l	a1,hAllBallsBall1(a4)
	move.l	a2,hAllBallsBall2(a4)
	move.l	a3,hAllBallsBall3(a4)
	move.l  #Variables+Ball4,hAllBallsBall4(a4)
	move.l  #Variables+Ball5,hAllBallsBall5(a4)
	move.l  #Variables+Ball6,hAllBallsBall6(a4)
	move.l  #Variables+Ball7,hAllBallsBall7(a4)

	move.l	a0,a4					; Copy Ball0

	move.l	A_OwnerPtr(a4),d0
	move.l	d0,A_OwnerPtr(a0)		; Set ballowner
	move.l	d0,A_OwnerPtr(a1)
	move.l	d0,A_OwnerPtr(a2)
	move.l	d0,A_OwnerPtr(a3)
	lea		Ball4(a5),a0
	lea		Ball5(a5),a1
	lea		Ball6(a5),a2
	lea		Ball7(a5),a3
	move.l	d0,A_OwnerPtr(a0)
	move.l	d0,A_OwnerPtr(a1)
	move.l	d0,A_OwnerPtr(a2)
	move.l	d0,A_OwnerPtr(a3)

	; Make all extra balls start from the position of the original one
	move.l	A_X(a4),d1				; Copy Top X position of active ball
	move.l	d1,A_X(a0)
	move.l	d1,A_X(a1)
	move.l	d1,A_X(a2)
	move.l	d1,A_X(a3)
	move.l	B_X_Right(a4),d1		; Copy Bottom X position
	move.l	d1,B_X_Right(a0)
	move.l	d1,B_X_Right(a1)
	move.l	d1,B_X_Right(a2)
	move.l	d1,B_X_Right(a3)
	move.l	A_Y(a4),d1				; Copy Top Y position of active ball
	move.l	d1,A_Y(a0)
	move.l	d1,A_Y(a1)
	move.l	d1,A_Y(a2)
	move.l	d1,A_Y(a3)
	move.l	B_Y_Bottom(a4),d1		; Copy Bottom Y position
	move.l	d1,B_Y_Bottom(a0)
	move.l	d1,B_Y_Bottom(a1)
	move.l	d1,B_Y_Bottom(a2)
	move.l	d1,B_Y_Bottom(a3)

	lea		Ball0(a5),a0
	lea		Ball1(a5),a1
	lea		Ball2(a5),a2
	lea		Ball3(a5),a3
	move.l	A_X(a4),d1				; Copy Top X position of active ball
	move.l	d1,A_X(a0)
	move.l	d1,A_X(a1)
	move.l	d1,A_X(a2)
	move.l	d1,A_X(a3)
	move.l	B_X_Right(a4),d1		; Copy Bottom X position
	move.l	d1,B_X_Right(a0)
	move.l	d1,B_X_Right(a1)
	move.l	d1,B_X_Right(a2)
	move.l	d1,B_X_Right(a3)

	move.l	A_Y(a4),d1				; Copy Top Y position of active ball
	move.l	d1,A_Y(a0)
	move.l	d1,A_Y(a1)
	move.l	d1,A_Y(a2)
	move.l	d1,A_Y(a3)
	move.l	B_Y_Bottom(a4),d1		; Copy Bottom Y position
	move.l	d1,B_Y_Bottom(a0)
	move.l	d1,B_Y_Bottom(a1)
	move.l	d1,B_Y_Bottom(a2)
	move.l	d1,B_Y_Bottom(a3)

	; Let all balls move in all possible directions
	move.l	BallSpeedx1(a5),d1
	move.l	BallSpeedx2(a5),d2
	move.l	BallSpeedx3(a5),d3
	move.l	d1,d4
	move.l	d2,d5
	move.l	d3,d6
	neg.l	d4
	neg.l	d5
	neg.l	d6

	move.l	d1,A_X_CurrentSpeed(a0)	; /     A lot upwards to the right
	move.l	d6,A_Y_CurrentSpeed(a0)
	move.l	d3,A_X_CurrentSpeed(a1)	; -/    Little upwards to the right
	move.l	d4,A_Y_CurrentSpeed(a1)
	move.l	d3,A_X_CurrentSpeed(a2)	; -\    Little downwards to the right
	move.l	d1,A_Y_CurrentSpeed(a2)
	move.l	d1,A_X_CurrentSpeed(a3)	; \     A lot downwards to the right
	move.l	d3,A_Y_CurrentSpeed(a3)
	move.l	d1,A_X_Speed(a0)
	move.l	d6,A_Y_Speed(a0)
	move.l	d3,A_X_Speed(a1)
	move.l	d4,A_Y_Speed(a1)
	move.l	d3,A_X_Speed(a2)
	move.l	d1,A_Y_Speed(a2)
	move.l	d1,A_X_Speed(a3)
	move.l	d3,A_Y_Speed(a3)
	lea		Ball4,a0
	lea		Ball5,a1
	lea		Ball6,a2
	lea		Ball7,a3
	move.l	d4,A_X_CurrentSpeed(a0)	; /     A lot downwards to the left
	move.l	d3,A_Y_CurrentSpeed(a0)
	move.l	d6,A_X_CurrentSpeed(a1)	; /-    Little downwards to the left
	move.l	d1,A_Y_CurrentSpeed(a1)
	move.l	d6,A_X_CurrentSpeed(a2)	; \-    Little upwards to the left
	move.l	d4,A_Y_CurrentSpeed(a2)
	move.l	d4,A_X_CurrentSpeed(a3)	; \     A lot upwards to the left
	move.l	d6,A_Y_CurrentSpeed(a3)
	move.l	d4,A_X_Speed(a0)
	move.l	d3,A_Y_Speed(a0)
	move.l	d6,A_X_Speed(a1)
	move.l	d1,A_Y_Speed(a1)
	move.l	d6,A_X_Speed(a2)
	move.l	d4,A_Y_Speed(a2)
	move.l	d4,A_X_Speed(a3)
	move.l	d6,A_Y_Speed(a3)

	move.l	Copper_SPR7PTL(a5),a2	; Set sprite pointers for ball 7
	move.l	#Spr_Ball7,d1
	move.w	d1,(a2)
	swap	d1
	move.w	d1,4(a2)

	; Make balls accellerate quickly up to max
	move.b	#1,BallspeedFrameCount(a5)
	move.b  #INSANOSTATE_RUNNING,InsanoState(a5)
	bra		.exit

.insano
	cmp.b	#INSANOSTATE_RESETTING,InsanoState(a5)
	beq		.resetting

	st		IsDroppingBricks(a5)	; Let previously added bricks drop now
	
	subq.b	#1,InsanoTick(a5)
	bne		.exit

	move.b	#9,InsanoTick(a5)
	subq.b	#1,InsanoDrops(a5)
	beq		.reset

	bsr		AddBricksToQueue
	clr.b	IsDroppingBricks(a5)	; Animate drop for a few frames
	move.b	#5,ENEMY_SpawnCount(a5)
	
	bra		.exit

.reset
	move.b	#INSANOSTATE_RESETTING,InsanoState(a5)
.resetting
	bsr		DecreaseBallspeed	

	move.w	BallSpeedx1(a5),d1		; Slowdown to level-start speed
	cmp.w	BallspeedBase(a5),d1
	bhi		.exit

	st		IsDroppingBricks(a5)	; One final drop

	bsr		RemoveProtectiveTiles

	move.b  BallspeedFrameCountCopy(a5),BallspeedFrameCount(a5)
	move.b  #DEFAULT_INSANODROPS,InsanoDrops(a5)
	move.b	#INSANOTICKS,InsanoTick(a5)

	move.b  #INSANOSTATE_PHAZE101OUT,InsanoState(a5)
	st		Paused(a5)				; Unpause

.exit
	rts

; Clears all protective tiles immediately from GAMEAREA.
; Resets tile queue pointers. Sets dirty-row bits for redraw.
ClearProtectiveTiles:
	move.l	d7,-(sp)

	lea		GAMEAREA,a1

	move.w	#1*41+1+4,d1			; Start from 1st row + 4 right
	moveq	#32-1,d7
.removeTopHorizLoop
	clr.b	(a1,d1.w)				; Clear GAMEAREA
	addq.w	#1,d1
	dbf		d7,.removeTopHorizLoop

	moveq	#3,d0
	move.w	#3*41+1+1,d1			; Start from 3rd row +1 right
	moveq	#26-1,d7
.removeVerticalLoop
	clr.b	(a1,d1.w)				; Clear left tile in GAMEAREA
	add.w	#37,d1					; Right tile
	clr.b	(a1,d1.w)				; Clear right tile in GAMEAREA
	
	addq.w	#1,d0					; Next row
	addq.w	#4,d1
	dbf		d7,.removeVerticalLoop

	moveq	#30,d0
	move.w	#30*41+1+4,d1			; Start from 30th row + 4 right
	moveq	#32-1,d7
.removeBottomHorizLoop
	clr.b	(a1,d1.w)				; Clear GAMEAREA
	addq.w	#1,d1
	dbf		d7,.removeBottomHorizLoop

	move.l	(sp)+,d7
	rts

; Puts all protective tiles in queue to be removed.
RemoveProtectiveTiles:
	move.l	RemoveTileQueuePtr(a5),a0

	moveq	#1,d2
	move.w	#1*41+1+4,d1			; Start from 1st row + 4 right
	moveq	#32-1,d7
.removeTopHorizLoop
	move.w	d2,(a0)+				; Row
	move.w	d1,(a0)+				; Position in GAMEAREA
	addq.w	#1,d1
	dbf		d7,.removeTopHorizLoop

	moveq	#3,d2
	move.w	#3*41+1+1,d1			; Start from 3rd row +1 right
	moveq	#26-1,d7
.removeVerticalLoop
	; Left tile
	move.w	d2,(a0)+				; Row
	move.w	d1,(a0)+				; Position in GAMEAREA

	add.w	#37,d1					; Right tile
	move.w	d2,(a0)+				; Row
	move.w	d1,(a0)+				; Position in GAMEAREA
	
	addq.w	#1,d2					; Next row
	addq.w	#4,d1
	dbf		d7,.removeVerticalLoop

	moveq	#30,d2
	move.w	#30*41+1+4,d1			; Start from 30th row + 4 right
	moveq	#32-1,d7
.removeBottomHorizLoop
	move.w	d2,(a0)+				; Row
	move.w	d1,(a0)+				; Position in GAMEAREA
	addq.w	#1,d1
	dbf		d7,.removeBottomHorizLoop

	move.l	a0,RemoveTileQueuePtr(a5)	; Update pointer

	rts

; Checks if ball is near screen edge (~45 pixels - disregarding center of ball).
; In:	a2 = Address to a ball to be tested
; Out:	d0.b = 0 if near, -1 if not near screen edge.
IsBallNearScreenEdge:

;	!!! Probably BROKEN !!! since transition to 16:16

; 	move.l	hSprBobTopLeftXPos(a2),d0
; 	cmp.w   #(DISP_HEIGHT-45),d0  ; Too close to bottom?
; 	bhi		.true
; 	cmp.w	#45,d0		; Too close to top?
; 	blo		.true
; 	swap	d0
; 	cmp.w   #(DISP_WIDTH-45),d0   ; Too close to right?
; 	bhi		.true
; 	cmp.w	#45,d0		; Too close to left?
; 	blo		.true

; 	st		d0
; 	rts
; .true    
; 	move.b	#0,d0
	rts