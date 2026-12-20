ENEMYCOLLISIONCOUNT		=	35
BALLCOLLISIONFRAMECOUNT	=	30

	IFD		ENABLE_DEBUG_PLAYERS
INITDEBUGBALLSTARTX		=	35		; 6,2 - negative X & Y ballspeeds
INITDEBUGBALLSTARTY		=	220
INITDEBUGBALLSPEEDX		=	-2*DEFAULT_BALLSPEED<<16
INITDEBUGBALLSPEEDY		=	-2*DEFAULT_BALLSPEED<<16
	ENDIF

	IFD		ENABLE_TESTCASES
	; Testcase: Start insanoballz when ball travel toward top of screen
; INITDEBUGBALLSTARTX	=	200		; 2,6 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	200
; INITDEBUGBALLSPEEDX	=	-2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-6*DEFAULT_BALLSPEED<<16

	; Testcase: Start insanoballz when ball travel toward top left corner
; INITDEBUGBALLSTARTX		=	70	; 2,6 - negative Y ballspeed
; INITDEBUGBALLSTARTY		=	100
; INITDEBUGBALLSPEEDX		=	-1*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY		=	-3*DEFAULT_BALLSPEED<<16

	; Testcase: Bat0 from ABOVE LEFT - increment ball Y to test
; INITDEBUGBALLSTARTX	=	275		; 2,6
; INITDEBUGBALLSTARTY	=	8
; INITDEBUGBALLSPEEDX	=	2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	270		; 4,4
; INITDEBUGBALLSTARTY	=	75
; INITDEBUGBALLSPEEDX	=	4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	250		; 6,2
; INITDEBUGBALLSTARTY	=	95
; INITDEBUGBALLSPEEDX	=	6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	2*DEFAULT_BALLSPEED<<16
	
	; Testcase: Bat0 from BELOW LEFT - increment ball Y to test
; INITDEBUGBALLSTARTX	=	280		; 2,6 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	190
; INITDEBUGBALLSPEEDX	=	2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	270		; 4,4 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	155
; INITDEBUGBALLSPEEDX	=	4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	250		; 6,2 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	135
; INITDEBUGBALLSPEEDX	=	6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-2*DEFAULT_BALLSPEED<<16

	; Testcase: Bat1 from ABOVE LEFT - increment ball X to test
; INITDEBUGBALLSTARTX	=	118		; 2,6
; INITDEBUGBALLSTARTY	=	210
; INITDEBUGBALLSPEEDX	=	2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	80		; 4,4
; INITDEBUGBALLSTARTY	=	200
; INITDEBUGBALLSPEEDX	=	4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	80		; 6,2
; INITDEBUGBALLSTARTY	=	225
; INITDEBUGBALLSPEEDX	=	6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	2*DEFAULT_BALLSPEED<<16

	; Testcase: Bat1 from ABOVE RIGHT - increment ball X to test
; INITDEBUGBALLSTARTX	=	144		; 2,6 - negative X ballspeed
; INITDEBUGBALLSTARTY	=	210
; INITDEBUGBALLSPEEDX	=	-2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	6*DEFAULT_BALLSPEED<<16

INITDEBUGBALLSTARTX		=	279		; 2,2 - negative X ballspeed
INITDEBUGBALLSTARTY		=	200
INITDEBUGBALLSPEEDX		=	-2<<16
INITDEBUGBALLSPEEDY		=	-2<<16

; INITDEBUGBALLSTARTX	=	205		; 6,2 - negative X ballspeed
; INITDEBUGBALLSTARTY	=	220
; INITDEBUGBALLSPEEDX	=	-6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	2*DEFAULT_BALLSPEED<<16
	ENDIF

; Testcase: Insanoballz insta-finish level
; INITDEBUGBALLSTARTX	=	140		; 6,2
; INITDEBUGBALLSTARTY	=	80
; INITDEBUGBALLSPEEDX	=	3*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	1*DEFAULT_BALLSPEED<<16

; From ABOVE LEFT
; INITDEBUGBALLSTARTX	=	120		; 2,6
; INITDEBUGBALLSTARTY	=	50
; INITDEBUGBALLSPEEDX	=	2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	75		; 4,4
; INITDEBUGBALLSTARTY	=	50
; INITDEBUGBALLSPEEDX	=	4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	120		; 6,2
; INITDEBUGBALLSTARTY	=	70
; INITDEBUGBALLSPEEDX	=	6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	2*DEFAULT_BALLSPEED<<16

; From ABOVE RIGHT
; INITDEBUGBALLSTARTX	=	155		; 2,6 - negative X ballspeed
; INITDEBUGBALLSTARTY	=	50
; INITDEBUGBALLSPEEDX	=	-2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	200		; 4,4 - negative X ballspeed
; INITDEBUGBALLSTARTY	=	35
; INITDEBUGBALLSPEEDX	=	-4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	200		; 6,2 - negative X ballspeed
; INITDEBUGBALLSTARTY	=	70
; INITDEBUGBALLSPEEDX	=	-6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	2*DEFAULT_BALLSPEED<<16

; From BELOW LEFT
; INITDEBUGBALLSTARTX		=	180		; 2,6 - negative Y ballspeed
; INITDEBUGBALLSTARTY		=	115
; INITDEBUGBALLSPEEDX		=	1*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY		=	-8*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	75		; 4,4 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	155
; INITDEBUGBALLSPEEDX	=	4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	120		; 6,2 - negative Y ballspeed
; INITDEBUGBALLSTARTY	=	100
; INITDEBUGBALLSPEEDX	=	6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-2*DEFAULT_BALLSPEED<<16

; From BELOW RIGHT
; INITDEBUGBALLSTARTX	=	160		; 2,6 - negative X & Y ballspeeds
; INITDEBUGBALLSTARTY	=	175
; INITDEBUGBALLSPEEDX	=	-2*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-6*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	200		; 4,4 - negative X & Y ballspeeds
; INITDEBUGBALLSTARTY	=	175
; INITDEBUGBALLSPEEDX	=	-4*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-4*DEFAULT_BALLSPEED<<16

; INITDEBUGBALLSTARTX	=	200		; 6,2 - negative X & Y ballspeeds
; INITDEBUGBALLSTARTY	=	100
; INITDEBUGBALLSPEEDX	=	-6*DEFAULT_BALLSPEED<<16
; INITDEBUGBALLSPEEDY	=	-2*DEFAULT_BALLSPEED<<16

EnemyCollisionTick:	dc.w	1
BallCollisionTick:	dc.w	1
DebugBallStartX:	dc.w	INITDEBUGBALLSTARTX
DebugBallStartY:	dc.w	INITDEBUGBALLSTARTY

; Set any start position and direction/speed.
ReleaseBallFromPosition:
	bsr		ResetBallspeeds

	move.w	#INITDEBUGBALLSTARTX,d0	; Starting X pos
	move.w	#INITDEBUGBALLSTARTY,d1	; Starting Y pos
	move.l	#INITDEBUGBALLSPEEDX,d2	; Starting X speed
	move.l	#INITDEBUGBALLSPEEDY,d3	; Starting Y speed
	move.w	#INITDEBUGBALLSTARTX,DebugBallStartX
	move.w	#INITDEBUGBALLSTARTY,DebugBallStartY

	lea		Ball0(a5),a0
	move.w	d0,A_X(a0)
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	addq.w	#BALL_DIAMETER,d1
	move.w	d0,B_X_Right(a0)
	move.w	d1,B_Y_Bottom(a0)
	move.l	d2,A_X_CurrentSpeed(a0)
	move.l	d3,A_Y_CurrentSpeed(a0)
	clr.w	A_State(a0)				; Set #BALL_MOVING

    ; Adjust Bat0
	; lea	Bat0,a0
	; ; move.w	hSprBobTopLeftXPos(a0),d1
	; move.l	#24,d0
	; move.w	d0,hSprBobTopLeftYPos(a0)
	; add.w	hSprBobHeight(a0),d0
	; move.w	d0,hSprBobBottomRightYPos(a0)
	rts

; Macro that release ball at a given position and speed
; In:   = d0.w starting X position
; In:   = d1.w starting Y position
; In:   = d2.l starting X speed
; In:   = d3.l starting Y speed
; In:   = a0 address to ball
OneshotReleaseBall:
	move.w	d0,A_X(a0)
	move.w	d1,A_Y(a0)
	addq.w	#BALL_DIAMETER,d0
	addq.w	#BALL_DIAMETER,d1
	move.w	d0,B_X_Right(a0)
	move.w	d1,B_Y_Bottom(a0)
	move.l	d2,A_X_CurrentSpeed(a0)
	move.l	d3,A_Y_CurrentSpeed(a0)
	clr.w	A_State(a0)				; #BALL_MOVING
	
	rts

SpawnDebugEnemy:
	bsr		AddEnemy

	move.l	ENEMY_Stack(a5),a0
	
	move.w	#150,d0					; Starting X pos
	move.w	#100,d1					; Starting Y pos

	move.w	d0,hSprBobTopLeftXPos(a0)
	add.w	hSprBobWidth(a0),d0
	move.w	d0,hSprBobBottomRightXPos(a0)
	move.w	d1,hSprBobTopLeftYPos(a0)
	add.w	hSprBobHeight(a0),d1
	move.w	d1,hSprBobBottomRightYPos(a0)
	
	bsr		SetSpawnedEnemies

	rts

HandleEnemyCollisionTick:
	subq.w	#1,EnemyCollisionTick
	bne		.done

	movem.l	d0-d7/a0-a6,-(sp)

	move.w	#ENEMYCOLLISIONCOUNT,EnemyCollisionTick

	tst.w	ENEMY_Count(a5)
	bne		.skip
	bsr		SpawnDebugEnemy
.skip
	addq.w	#1,DebugBallStartX
	; addq.w	#1,DebugBallStartY


	move.l	GAMESCREEN_Ptr(a5),a0
	addq.l	#(RL_SIZE*0*4)+4,a0
	moveq	#RL_SIZE-8,d0
	move.w	#(64*8*4)+4,d1
	bsr		ClearBlitWords			; Clear GAMESCREEN for vert bat

	lea		StringBuffer,a1
	moveq	#0,d0
	move.w	DebugBallStartX,d0
	jsr		Binary2Decimal

	COPYSTR	a0,a1

	move.l	GAMESCREEN_Ptr(a5),a2
	addq.l	#(RL_SIZE*0*4)+4,a2
	moveq	#RL_SIZE-4,d5
	move.w	#(64*8*4)+2,d6
	bsr		DrawStringBuffer

	lea		StringBuffer,a1
	moveq	#0,d0
	move.w	DebugBallStartY,d0
	jsr		Binary2Decimal

	COPYSTR	a0,a1

	move.l	GAMESCREEN_Ptr(a5),a2
	addq.l	#(RL_SIZE*0*4)+8,a2
	moveq	#RL_SIZE-4,d5
	move.w	#(64*8*4)+2,d6
	bsr		DrawStringBuffer


	lea		Ball0(a5),a0
	move.w	DebugBallStartX,A_X(a0)
	move.w	DebugBallStartX,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,B_X_Right(a0)
	move.w	DebugBallStartY,A_Y(a0)
	move.w	DebugBallStartY,B_Y_Bottom(a0)
	addq.w	#BALL_DIAMETER,B_Y_Bottom(a0)

	move.l  #INITDEBUGBALLSPEEDX,A_X_CurrentSpeed(a0)
	move.l  #INITDEBUGBALLSPEEDY,A_Y_CurrentSpeed(a0)

	movem.l	(sp)+,d0-d7/a0-a6
.done
	rts

HandleBallCollisionTick:
	subq.w	#1,BallCollisionTick
	bne		.done

	move.l	a0,-(sp)

	move.w	#BALLCOLLISIONFRAMECOUNT,BallCollisionTick

	addq.w	#1,DebugBallStartX		; Move 1 px
	; addq.w	#1,DebugBallStartY		; Move 1 px

	lea		Ball0(a5),a0
	move.w	DebugBallStartX,A_X(a0)
	move.w	DebugBallStartX,B_X_Right(a0)
	addq.w	#BALL_DIAMETER,B_X_Right(a0)
	move.w	DebugBallStartY,A_Y(a0)
	move.w	DebugBallStartY,B_Y_Bottom(a0)
	addq.w	#BALL_DIAMETER,B_Y_Bottom(a0)

	move.l  #INITDEBUGBALLSPEEDX,A_X_CurrentSpeed(a0)
	move.l  #INITDEBUGBALLSPEEDY,A_Y_CurrentSpeed(a0)

	move.l	(sp)+,a0
.done
	rts