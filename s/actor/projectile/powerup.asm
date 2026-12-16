; TODO: Create sprite system
InitPowerup:
	lea		Powerup(a5),a0
	move.l	Copper_SPR7PTL(a5),Pow_Spr+Spr_CopSpritePtr(a0)
	move.l	#PowerupMap,A_AnimMap(a0)
	st		A_Index(a0)
	move.b	#LASTPOWERUPINDEX,A_LastIndex(a0)
	clr.l	Pow_RoutinePtr(a0)

	rts


PowerupUpdates:
	tst.l	Powerup+Pow_Spr+Spr_Handle(a5)
	beq		.exit
	
	lea		Powerup(a5),a2

; movePowerupX
	move.w	A_X_CurrentSpeed(a2),d0
	beq		.movePowerupY
	add.w	d0,A_X(a2)
	bra		.checkBounds
.movePowerupY
	move.w	A_Y_CurrentSpeed(a2),d0
	add.w	d0,A_Y(a2)

.checkBounds
	move.w	A_X(a2),d0				; Powerup moved out of gamearea?
	cmpi.w	#-15,d0
	ble		.powerupOutOfBounds
	
	cmpi.w	#DISP_WIDTH,d0
	bgt		.powerupOutOfBounds

	move.w	A_Y(a2),d0
	cmpi.w	#-7,d0
	ble		.powerupOutOfBounds

	cmpi.w	#DISP_HEIGHT,d0
	bgt		.powerupOutOfBounds
	bra		.awaitSpriteMove
	
.powerupOutOfBounds
	bsr		ClearPowerup
	bra		.exit

.awaitSpriteMove				; In the rare case we get here early
	cmp.b	#FIRST_Y_POS-1,$dff006	; Check VHPOSR
	blo		.awaitSpriteMove

	btst	#0,FrameTick(a5)		; Even out the load
	beq		.doMove
	bsr		DoSpriteAnim
.doMove
	bsr		MoveSprite

.exit
	rts

; Make powerup appear if conditions are fulfilled.
; In:   a2 = address to ball structure
; In:	a3 = pointer to brick in GAMEAREA
CheckAddPowerup:
	tst.l	Powerup+Pow_Spr+Spr_Handle(a5)
	bne		.fastExit
	tst.b	InsanoState(a5)
	bpl		.fastExit

	move.l	d2,-(sp)

	jsr		RndB
	and.w	#%1111,d0				; 0 to 15
	add.b	d0,d0
	add.b	d0,d0
	lea		PowerupTable,a1
	move.l	(a1,d0.w),d2
	beq.w	.exit					; No luck

	cmpi.l	#PwrStartMultiball,d2	; Can't have multiple simultaneous multi-ball effect
	bne.s	.checkInsano
	tst.l	AllBalls
	bne.w	.exit
.checkInsano
	cmpi.l	#PwrStartInsanoballz,d2
	bne.s	.setPowerupSprite
	tst.l	AllBalls				; Insanoballz must start from 1 ball
	bne.w	.exit

.setPowerupSprite
	cmpi.l	#PwrStartMultiball,d2
	bne.s	.wideBatSprite
	bsr		SetMultiballPowerupSprite
	bra.s	.createPowerup
.wideBatSprite
	cmpi.l	#PwrStartWideBat,d2
	bne.s	.glueBatSprite
	bsr		SetWideBatPowerupSprite
	bra.s	.createPowerup
.glueBatSprite
	cmpi.l	#PwrStartGluebat,d2
	bne.s	.breachballSprite
	bsr		SetGlueBatPowerupSprite
	bra.s	.createPowerup
.breachballSprite
	cmpi.l	#PwrStartBreachball,d2
	bne.s	.pointsSprite
	bsr		SetBreachballPowerupSprite
	bra.s	.createPowerup
.pointsSprite
	cmpi.l	#PwrExtraPoints,d2
	bne.s	.batspeedSprite
	bsr		SetPointsPowerupSprite
	bra.s	.createPowerup
.batspeedSprite
	cmpi.l	#PwrIncreaseBatspeed,d2
	bne.s	.batGunSprite
	bsr		SetBatspeedPowerupSprite
	bra.s	.createPowerup
.batGunSprite
	cmpi.l	#PwrGun,d2
	bne.s	.insanoballzSprite
	bsr		SetBatGunPowerupSprite
	bra.s	.createPowerup
.insanoballzSprite
	bsr		SetInsanoballzPowerupSprite

.createPowerup
	lea		Powerup(a5),a1
	move.l	d2,Pow_RoutinePtr(a1)
	bsr		GetCoordsFromGameareaPtr
	move.w	d0,A_X(a1)				; Prepare for display
	move.w	d1,A_Y(a1)
	clr.b	A_Index(a1)				; Start animating from frame 0
	move.l  #Spr_Powerup0,Pow_Spr+Spr_Handle(a1)

	move.l	A_OwnerPtr(a2),d0

	cmp.l	#Bat0,d0
	bne.s	.bat1
	move.w	#1,A_X_CurrentSpeed(a1)
	bra.s	.exit
.bat1
	cmp.l	#Bat1,d0
	bne.s	.bat2
	move.w	#-1,A_X_CurrentSpeed(a1)
	bra.s	.exit
.bat2
	cmp.l	#Bat2,d0
	bne.s	.bat3
	move.w	#1,A_Y_CurrentSpeed(a1)
	bra.s	.exit
.bat3
	move.w	#-1,A_Y_CurrentSpeed(a1)
.exit
	move.l	(sp)+,d2
.fastExit
	rts


ClearPowerup:
	lea		Powerup(a5),a0
	tst.l	Pow_Spr+Spr_Handle(a0)
	beq.s	.exit
	
	clr.l	A_X_CurrentSpeed(a0)
	clr.l	A_Y_CurrentSpeed(a0)

	st		A_Index(a0)				; Animation OFF
	move.l	Pow_Spr+Spr_Handle(a0),a0
	clr.l	(a0)					; Disarm sprite
	clr.l	Powerup+Pow_Spr+Spr_Handle(a5)	; Remove sprite
.exit
	rts

ClearActivePowerupEffects:
	clr.b	WideBatCounter(a5)

	st		InsanoState(a5)			; INSANOSTATE_INACTIVE
	move.b  #DEFAULT_INSANODROPS,InsanoDrops(a5)
	move.b  BallspeedFrameCountCopy(a5),BallspeedFrameCount(a5)
	rts

; Adds powerup effect for the player who got the powerup.
; In:	a0 = adress to powerup structure
; In:	a1 = adress to bat
CollectPowerup:
	move.l	a2,-(sp)

	move.l	Pow_RoutinePtr(a0),a2
	jsr		(a2)
	bsr		ClearPowerup
	
	lea		SFX_POWERUP_STRUCT,a0
	jsr		PlaySample

	move.l	(sp)+,a2
	rts

; In:	a1 = adress to bat
PwrStartMultiball:
	movem.l	a2-a5,-(sp)

	lea		Ball0(a5),a3
	lea		Ball1(a5),a4
	lea		Ball2(a5),a5

	move.l	hPlayerScore(a1),a2		; Update score
	addq.l	#5,(a2)

	move.l	a1,A_OwnerPtr(a3)		; Set ballowner
	move.l	a1,A_OwnerPtr(a4)
	move.l	a1,A_OwnerPtr(a5)

	move.l	B_Spr+Spr_Handle(a3),a0	; Find active ball
	tst.l	(a0)					; ... by checking if current sprite is enabled
	beq.s	.ball1
	move.l	a3,a0
	bra.s	.releaseBalls
.ball1
	move.l	B_Spr+Spr_Handle(a4),a0
	tst.l	(a0)
	beq.s	.ball2
	move.l	a4,a0
	bra.s	.releaseBalls
.ball2
	move.l	a5,a0
	; Need not check more balls - ending insanoballz reassigns to first 3 slots

.releaseBalls
	lea		AllBalls,a2
	move.l	#3-1,hAllBallsActive(a2)
	move.l	a3,hAllBallsBall0(a2)
	move.l	a4,hAllBallsBall1(a2)
	move.l	a5,hAllBallsBall2(a2)

	move.l	A_X(a0),d1				; Copy Top X position of active ball
	move.l	d1,A_X(a3)
	move.l	d1,A_X(a4)
	move.l	d1,A_X(a5)
	move.l	A_Y(a0),d1				; Copy Top Y position of active ball
	move.l	d1,A_Y(a3)
	move.l	d1,A_Y(a4)
	move.l	d1,A_Y(a5)

	move.l	B_X_Right(a0),d1		; Copy Bottom X position
	move.l	d1,B_X_Right(a3)
	move.l	d1,B_X_Right(a4)
	move.l	d1,B_X_Right(a5)
	move.l	B_Y_Bottom(a0),d1		; Copy Bottom Y position
	move.l	d1,B_Y_Bottom(a3)
	move.l	d1,B_Y_Bottom(a4)
	move.l	d1,B_Y_Bottom(a5)

	; Punish any glue-playing bastard and release ball sitting on bat
	move.l	A_X_Speed(a0),A_X_CurrentSpeed(a0)
	move.l	A_Y_Speed(a0),A_Y_CurrentSpeed(a0)

	move.l	A_X_CurrentSpeed(a0),d0	; Set other speeds
	move.l	d0,A_X_CurrentSpeed(a3)	; ... but copy the speed from active ball to ball0
	move.l	d0,A_X_Speed(a3)
	move.l	A_Y_CurrentSpeed(a0),d1
	move.l	d1,A_Y_CurrentSpeed(a3)
	move.l	d1,A_Y_Speed(a3)

	neg.l	d0
	move.l	d0,A_X_CurrentSpeed(a4)
	move.l	d0,A_X_Speed(a4)
	move.l	d1,A_Y_CurrentSpeed(a4)
	move.l	d1,A_Y_Speed(a4)

	neg.l	d0
	neg.l	d1
	move.l	d0,A_X_CurrentSpeed(a5)
	move.l	d0,A_X_Speed(a5)
	move.l	d1,A_Y_CurrentSpeed(a5)
	move.l	d1,A_Y_Speed(a5)

	bsr		Set3BallColor

	clr.w	A_State(a3)				; #BALL_MOVING
	clr.w	A_State(a4)				; #BALL_MOVING
	clr.w	A_State(a5)				; #BALL_MOVING

	movem.l	(sp)+,a2-a5
	rts


; In:	a1 = adress to bat
PwrExtraPoints:
	move.l	hPlayerScore(a1),a2		; Update score
	move.l	PwrExtraPointsValue(a5),d0
	add.l	d0,(a2)
	rts

; In:	a1 = adress to bat
PwrStartBreachball:
	move.l	hPlayerScore(a1),a2		; Update score
	addq.l	#5,(a2)

	lea		AllBalls+hAllBallsBall0,a2
.ballLoop
	move.l	(a2)+,d1				; Any ball in this slot?
	beq.s	.exit

	move.l	d1,a3
	clr.b	A_Index(a3)				; Turn animation ON

	move.w	B_Effects(a3),d1
	or.w	#1<<BALLEFFECTBIT_BREACH,d1	; bset
	move.w	d1,B_Effects(a3)

	bra.s	.ballLoop
.exit
	rts

; In:	a1 = adress to bat
PwrStartGluebat:
	move.l	hPlayerScore(a1),a2		; Update score
	addq.l	#5,(a2)

	move.w	hBatEffects(a1),d1
	or.w	#1<<BATEFFECTBIT_GLUE,d1	; bset
	move.w	d1,hBatEffects(a1)

	rts

; In:	a1 = adress to bat
PwrIncreaseBatspeed:
	move.w	hSprBobXSpeed(a1),d0
	beq.s	.ySpeed
	addq.w	#1,hSprBobXSpeed(a1)
	bra.s	.done
.ySpeed
	addq.w	#1,hSprBobYSpeed(a1)
.done
	rts

; In:	a1 = adress to bat
PwrGun:
	move.w	hBatEffects(a1),d1
	or.w	#1<<1,d1
	move.w	d1,hBatEffects(a1)
	rts

; In:	a1 = adress to bat
PwrStartWideBat:
	move.l	hPlayerScore(a1),a2		; Update score
	addq.l	#5,(a2)

	tst.l	hSize(a1)				; Already wide?
	bhi.s	.exit

	cmpi.w	#7,hSprBobHeight(a1)	; Is it a vertical bat?
	bhi.s	.increaseHeight
	move.l	#PwrWidenHoriz,WideningRoutine(a5)
	move.b	#16,WideBatCounter(a5)
	bra.s	.setWidening

.increaseHeight
	move.l	#PwrWidenVert,WideningRoutine(a5)
	move.b	#12,WideBatCounter(a5)

.setWidening
	move.l	a1,WideningBat(a5)
.exit
	rts

; In:	a6 = address to CUSTOM $dff000
PwrWidenVert:
	movem.l	a2-a4,-(sp)

	move.l	WideningBat(a5),a0
	addq.l	#1,hSize(a0)

	cmpa.l	#Bat0,a0
	bne		.bat1
	move.l	Bat0BobPtr(a5),a1
	move.l	Bat0BobMaskPtr(a5),a4
	bra		.prepareBlit
.bat1
	move.l	Bat1BobPtr(a5),a1
	move.l	Bat1BobMaskPtr(a5),a4

.prepareBlit
	move.l	hSize(a0),d1
	add.b	d1,d1
	add.b	d1,d1
	
	lea		BatVertBlitSizes,a3
	move.l	(a3,d1),d1

	move.w	d1,hBobBlitSize(a0)		; Next bat-blits cover +1 line
	swap	d1
	move.w	d1,d3

	lea		RL_SIZE*(12+2)*4(a1),a1	; Source starts after Y offsets

	move.l	hAddress(a0),a2
	addq.l	#2*4,a2					; Destination starts 1 line down
	moveq	#RL_SIZE-2,d2

	bsr		BatExtendVerticalBlitToActiveBob

	lea		RL_SIZE*(12+2)*4(a4),a1
	; Source starts after Y offsets
	move.l	hSprBobMaskAddress(a0),a2
	addq.l	#2*4,a2

	bsr		BatExtendVerticalBlitToActiveBob


	subq.l	#2*4,hAddress(a0)		; Bob & Mask grew 1 line
	subq.l	#2*4,hSprBobMaskAddress(a0)

	move.b	WideBatCounter(a5),d1
	and.b	#1,d1
	bne		.odd

	subq.w	#1,hSprBobTopLeftYPos(a0)
	bra		.setHeight
.odd
	addq.w	#1,hSprBobBottomRightYPos(a0)

.setHeight
	addq.w	#1,hSprBobHeight(a0)

	move.l	a0,a3
	move.l	GAMESCREEN_PristinePtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2

	; TODO: optimize - this could draw this bat twice in this frame
	bsr		CookieBlitToScreen

	movem.l	(sp)+,a2-a4

	rts


; Routine that adds 1 pixel-column of gfx to active bat - extending it to the left
; In:	a6 = address to CUSTOM $dff000
PwrWidenHoriz:
	movem.l	a2-a4,-(sp)

	move.l	WideningBat(a5),a0
	addq.l	#1,hSize(a0)
	move.l	hAddress(a0),a2

	cmpa.l	#Bat2,a0
	bne.s	.bat3
	move.l	Bat2BobPtr(a5),a1
	move.l	Bat2BobMaskPtr(a5),a4
	bra.s	.prepareBlit
.bat3
	move.l	Bat3BobPtr(a5),a1
	move.l	Bat3BobMaskPtr(a5),a4

.prepareBlit
	addq.l	#2+2,a1					; Source start 2 words in
	addq.l	#2+1,a2					; Activebob Destination start 3 bytes in
	moveq	#RL_SIZE-4,d2

	moveq	#0,d1
	move.b	WideBatCounter(a5),d1

	lea		BatHorizExtendMaskTable,a3
	add.l	d1,a3
	add.l	d1,a3

	ror.l	#4,d1

	move.w	#(64*7*4)+2,d3			; 7 lines, 2 word to blit horizontally

	bsr		BatExtendHorizontalBlitToActiveBob

	move.l	a4,a1
	move.l	hSprBobMaskAddress(a0),a2

	addq.l	#2+2,a1
	addq.l	#2+1,a2

	bsr		BatExtendHorizontalBlitToActiveBob

	subq.w	#1,hBobLeftXOffset(a0)
	
	move.b	WideBatCounter(a5),d1
	and.b	#1,d1
	bne.s	.odd

	subq.w	#1,hSprBobTopLeftXPos(a0)
	bra.s	.setWidth
.odd
	addq.w	#1,hSprBobBottomRightXPos(a0)

.setWidth
	addq.w	#1,hSprBobWidth(a0)
	
	move.l	a0,a3
	move.l	GAMESCREEN_PristinePtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2

	; TODO: optimize - this could draw this bat twice in this frame
	bsr		CookieBlitToScreen

	movem.l	(sp)+,a2-a4

	rts


PwrStartInsanoballz:
	clr.b	Paused(a5)				; Pause while ongoing

	; Make sure to initiate powerup from Ball0
	lea		AllBalls+hAllBallsBall0,a0	; Remove any ball effect
	move.l	(a0),a0
	move.l	A_X_CurrentSpeed(a0),d2
	move.l	A_Y_CurrentSpeed(a0),d3
	; move.w	B_SpeedLevel(a0),d3
	bsr		ResetBallStruct
	move.l	d2,A_X_CurrentSpeed(a0)	; Preserve these
	move.l	d3,A_X_CurrentSpeed(a0)
	move.w	#BALL_MOVING,A_State(a0)
	; move.w	d3,hBallSpeedLevel(a0)

	; Add protective tiles
	move.l	AddTileQueuePtr(a5),a0
	move.b	#6,d0					; DarkGreyCol

	moveq	#1,d2
	move.w	#1*41+1+4,d1			; Start from 1st row + 4 right
	moveq	#32-1,d7
.addTopHorizLoop
	move.b	d2,(a0)+				; Row
	move.b	d0,(a0)+				; Brick code
	move.w	d1,(a0)+				; Position in GAMEAREA
	addq.w	#1,d1
	dbf		d7,.addTopHorizLoop

	moveq	#3,d2
	move.w	#3*41+1+1,d1			; Start from 3rd row +1 right
	moveq	#26-1,d7
.addVerticalLoop
					; Left tile
	move.b	d2,(a0)+				; Row
	move.b	d0,(a0)+				; Brick code
	move.w	d1,(a0)+				; Position in GAMEAREA

	add.w	#37,d1					; Right tile
	move.b	d2,(a0)+				; Row
	move.b	d0,(a0)+				; Brick code
	move.w	d1,(a0)+				; Position in GAMEAREA
	
	addq.b	#1,d2					; Next row
	addq.w	#4,d1
	dbf		d7,.addVerticalLoop

	moveq	#30,d2
	move.w	#30*41+1+4,d1			; Start from 30th row + 4 right
	moveq	#32-1,d7
.addBottomHorizLoop
	move.b	d2,(a0)+				; Row
	move.b	d0,(a0)+				; Brick code
	move.w	d1,(a0)+				; Position in GAMEAREA
	addq.w	#1,d1
	dbf		d7,.addBottomHorizLoop

	move.l	a0,AddTileQueuePtr(a5)	; Update pointer

	move.b	#INSANOSTATE_SLOWING,InsanoState(a5)
	
	rts