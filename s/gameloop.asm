	section	GameData, data_p

	include	's/data/brick.asm'
	include	's/data/brickdrop.asm'
	include	's/data/powerup.asm'
	include	's/data/shop.asm'

	include	'Level/x.dat'
	include	'Level/y.dat'
	include	'Level/beer.dat'
	include	'Level/plus.dat'
	include	'Level/target.dat'
	include	'Level/plusmore.dat'
	include	'Level/walls.dat'

	IFD		ENABLE_DEBUG_GAMEAREA
	include	'Level/debug_empty.dat'
	include	'Level/debug_issue1.dat'
	ENDIF

	section	GameCode, code_p

	include	's/brick.asm'
	include	's/brickrow.asm'
	include	's/brickdrop.asm'
	; include	's/tilecolor.asm'
	include	's/actor/collision.asm'
	include	's/actor/item/powerup.asm'
	include	's/actor/projectile/bullet.asm'
	include	's/actor/character/enemies.asm'
	include	's/actor/character/shop.asm'

RestoreBackingScreen:
	move.l  GAMESCREEN_PristinePtr(a5),a0
	move.l  GAMESCREEN_BackPtr(a5),a1
	moveq	#0,d1
	move.w	#(64*255*4)+20,d2
	bsr		CopyRestoreGamearea

	add.l	#(RL_SIZE*255*4),a0		; Restore last line with CPU
	add.l	#(RL_SIZE*255*4),a1
	move.w	#RL_SIZE-1,d0
.l
	move.b	RL_SIZE*0(a0),RL_SIZE*0(a1)
	move.b	RL_SIZE*1(a0),RL_SIZE*1(a1)
	move.b	RL_SIZE*2(a0),RL_SIZE*2(a1)
	move.b	RL_SIZE*3(a0),RL_SIZE*3(a1)
	addq.l	#1,a0
	addq.l	#1,a1
	dbf		d0,.l

	rts

InitGameScreen:
	bsr		DisarmAllSprites
	bsr		RestoreGamescreen

	tst.b	UserIntentState(a5)
	beq		.initNormalGame

	bsr		InitDemoGame

	; Initialize game
.initNormalGame
	bsr		RestoreBackingScreen

	IFEQ	ENABLE_USERINTENT		; DEBUG
	move.l	#-1,Player0Enabled(a5)	; Disable all
	lea		Ball0(a5),a0

	; move.l	#Bat0,A_OwnerPtr(a0)
	; move.b	#CONTROL_JOYSTICK,Player0Enabled(a5)
	; move.l	#Bat1,A_OwnerPtr(a0)
	; move.b	#CONTROL_KEYBOARD,Player1Enabled(a5)
	; move.l	#Bat2,A_OwnerPtr(a0)
	; move.b	#CONTROL_KEYBOARD,Player2Enabled(a5)
	; move.l	#Bat3,A_OwnerPtr(a0)
	; move.b	#CONTROL_KEYBOARD,Player3Enabled(a5)
	ENDIF

	lea		Copper_GAME,a1
	jsr		LoadCopper

	move.b  #INIT_BALLCOUNT,BallsLeft(a5)
	move.w	#1,LevelCount(a5)
	move.b  BallspeedFrameCount(a5),BallspeedFrameCountCopy(a5)

	bsr		SetPlayerCount
	move.w	#ENEMIES_DEFAULTMAX,d1
	sub.w	d0,d1
	lsr.w	d0
	sub.w	d0,d1
	move.w	d1,ENEMY_MaxSlots(a5)	; Balance difficulty and blitter load

	bsr		BalanceScoring

	bsr		ResetScores

	WAITBLIT						; Make sure entire GAMESCREEN is blitted
	bsr		InitializePlayerAreas
	bsr		RegenerateGameareaCopperlist
	bsr		DrawAvailableBalls
	bsr		TransitionToNextLevel

	IFD		ENABLE_BALLRELEASE
	; lea	Bat2,a1
	; bsr	PwrStartWideBat
	bsr		ReleaseBallFromPosition
	ENDIF

	rts

; In:	a6 = address to CUSTOM $dff000
ShowGameScreen:
	bsr		InitGameScreen

	clr.b	Game_VblCount(a5)
	clr.b	FrameTick(a5)
	move.b	#10,ChillCount(a5)		; Seconds

.gameFrame
	cmpi.b	#1,Game_VblCount(a5)
	blt		.gameFrame				; Wait for VBL
	bhi		.frameOverrun

	bsr		UpdateFrame

	tst.b	BallsLeft(a5)
	beq		.gameOver
	tst.b	KeyArray+KEY_ESCAPE		; ESC -> end game
	bne		.checkIntent

	cmp.b	#STATE_SHOPPING,GameState(a5)
	bne.s	.checkBricks
	bsr		GoShopping

.checkBricks
	tst.w	BricksLeft(a5)
	bne.s	.frameDone

	addq.w	#1,LevelCount(a5)
	bsr		TransitionToNextLevel

.frameDone
	clr.b	Game_VblCount(a5)
	IFD		RASTERMONITOR
	move.w	#$000,$dff180
	ENDIF
	bra		.gameFrame


.checkIntent
	tst.b	UserIntentState(a5)
	beq		.gameOver				; Playing then ragequit?

	move.b	#USERINTENT_QUIT,UserIntentState(a5)

.gameOver
	move.b	#STATE_NOT_RUNNING,GameState(a5)

	move.l	#LevelTable,LevelPtr(a5)
	bsr		ClearGameArea
	bsr		RegenerateGameareaCopperlist
	bsr		RestorePlayerAreas
	bsr		ResetBricksAndTiles
	bsr		ClearActivePowerupEffects
	bsr		InitPlayerBobs

	bsr		ClearPowerup			; Disarm sprites
	bsr		DisarmAllSprites

	tst.b	UserIntentState(a5)
	beq		.stopAudio
	bra		.chillOrNewGameIntent

.stopAudio
	jsr		StopAudio				; Just in case any sfx is being played
	move.l	Mod2Ptr(a5),a0
	jsr		PlayTune

	bsr		GameareaDrawGameOver

.gameOverLoop
	bsr		ProcessDirtyRowQueue
	bsr		CheckFirebuttons
	tst.b	d0
	bne.s	.gameOverLoop

	lea		Copper_GAME,a0
	lea		hColor00(a0),a0

	move.l	a0,-(sp)

	jsr		SimpleFadeOut
	bsr		GameareaRestoreGameOver

	move.l	(sp)+,a0

	WAITVBL
	jsr		ResetFadePalette
	bra		.exitScreen

.chillOrNewGameIntent
	move.l	PlayersEnabledCopy(a5),Player0Enabled(a5)	; Restore control choices
	lea		Ball0(a5),a0
	move.l	BallOwnerCopy(a5),A_OwnerPtr(a0)
	clr.b	EnableSfx(a5)
	bsr		GameareaRestoreDemo

	bra		.exitScreen

.frameOverrun
	clr.b	Game_VblCount(a5)		; Clear it to wait for next VBL interrupt
	IFD		ENABLE_RASTERMONITOR
	move.w	$f00,COLOR00(a6)
	ENDIF
	bra		.gameFrame

.exitScreen
	rts

UpdateFrame:
	IFD		ENABLE_RASTERMONITOR
	move.w	#$800,$dff180
	ENDIF
	IFD		ENABLE_DEBUG_PWR
	bsr		DebugCheckAddPowerup
	ENDIF

	; Process sprite-based actors first
	bsr		BallUpdates
	tst.l	Powerup+Pow_Spr+Spr_Handle(a5)
	beq		.spinClear
	bsr		PowerupUpdates

.spinClear
	; Spin-line clearing - before clearing bobs
	lea		SpinBat0X(a5),a0
	tst.w	(a0)
	beq		.checkBat1SpinClear
	bsr		SpinlineXOr
	clr.l	(a0)+					; Line removed clear variables
	clr.l	(a0)
.checkBat1SpinClear
	lea		SpinBat1X(a5),a0
	tst.w	(a0)
	beq		.checkBat2SpinClear
	bsr		SpinlineXOr
	clr.l	(a0)+
	clr.l	(a0)
.checkBat2SpinClear
	lea		SpinBat2X(a5),a0
	tst.w	(a0)
	beq		.checkBat3SpinClear
	bsr		SpinlineXOr
	clr.l	(a0)+
	clr.l	(a0)
.checkBat3SpinClear
	lea		SpinBat3X(a5),a0
	tst.w	(a0)
	beq		.noLineClear
	bsr		SpinlineXOr
	clr.l	(a0)+
	clr.l	(a0)
.noLineClear

	bsr		ClearBobs


	tst.b	UserIntentState(a5)		; Try to do other stuff while clearing
	beq		.playerUpdates

	bsr		CpuUpdates
	bsr		CheckAllPossibleFirebuttons
	tst.b	d0
	bne		.bulletUpdates

	clr.b	BallsLeft(a5)			; Fake game over
	move.b	#USERINTENT_NEW_GAME,UserIntentState(a5)
	bra		.exit

.playerUpdates
	IFD		ENABLE_DEBUG_PLAYERS
	bsr		CpuUpdates
	ENDIF

	bsr		PlayerUpdates
.bulletUpdates
	tst.b	BulletCount(a5)
	beq		.drawBobs
	bsr		BulletUpdates
.drawBobs
	moveq	#1,d0
	bsr		DrawBobs


	IFD		ENABLE_RASTERMONITOR
	move.w	#$f00,$dff180
	ENDIF

	IFD		ENABLE_RASTERMONITOR
	move.w	#$0f0,$dff180
	ENDIF

	bsr		CheckCollisions

	; Spin-line drawing - after bullet-clear & possibly bat-redraw in collision checks
	lea		SpinBat0X(a5),a0
	tst.w	(a0)
	beq		.checkBat1SpinDraw
	bsr		SpinlineXOr
.checkBat1SpinDraw
	lea		SpinBat1X(a5),a0
	tst.w	(a0)
	beq		.checkBat2SpinDraw
	bsr		SpinlineXOr
.checkBat2SpinDraw
	lea		SpinBat2X(a5),a0
	tst.w	(a0)
	beq		.checkBat3SpinDraw
	bsr		SpinlineXOr
.checkBat3SpinDraw
	lea		SpinBat3X(a5),a0
	tst.w	(a0)
	beq		.doneLineDraw
	bsr		SpinlineXOr
.doneLineDraw

	IFD		ENABLE_RASTERMONITOR
	move.w	#$55f,$dff180
	ENDIF

	IFD		ENABLE_RASTERMONITOR
	move.w	#$fff,$dff180
	ENDIF

	tst.l	DirtyRowBits(a5)
	beq		.frameTick				; Is stack empty?
	tst.b	CUSTOM+VPOSR+1			; Check for extreme load - passed vertical wrap?
	beq		.doDirtyRow
	cmp.b	#$0a,$dff006			; Check for extreme load
	bhi		.frameTick
.doDirtyRow
	bsr		ProcessDirtyRowQueue

.frameTick
	tst.b	CUSTOM+VPOSR+1			; Check for extreme load - passed vertical wrap?
	beq		.t
	cmp.b	#$20,$dff006			; Check for extreme load
	bhi		.updateTicks			; ABANDON any further work this frame
.t
	move.b	FrameTick(a5),d0
	cmp.b	#25,d0
	bne		.4th
	bsr		TriggerUpdateBlinkBrick
.4th
	and.b	#3,d0					; Some updates every 4th frame
	bne.s	.evenFrame
	bsr		ScoreUpdates
	tst.b	InsanoState(a5)
	bmi		.evenFrame
	cmp.b	#INSANOSTATE_PHAZE101OUT,InsanoState(a5)
	beq		.evenFrame
	bsr		Insanoballz

	tst.b	CUSTOM+VPOSR+1			; Check for extreme load - passed vertical wrap?
	beq		.t2
	cmp.b	#$30,$dff006			; Check for extreme load
	bhi		.updateTicks			; ABANDON any further work this frame
.t2

.evenFrame
	btst	#0,FrameTick(a5)		; Even out the load
	bne.s	.oddFrame

; Update sprite animations for next frame
	lea		AllBalls,a3
	move.l	(a3)+,d7
.ballAnims
	move.l	(a3)+,a2
	tst.b	A_Index(a2)				; Anything to animate?
	bmi.s	.nextBall
	bsr		DoSpriteAnim
.nextBall
	dbf		d7,.ballAnims	

	lea		Powerup(a5),a2
	tst.b	A_Index(a2)				; Anything to animate?
	bmi.s	.queues
	bsr		DoSpriteAnim

.queues
; Skip dirty row
	move.l	AddBrickQueuePtr(a5),a2
	cmpa.l	#AddBrickQueue,a2		; Is queue empty?
	beq.s	.checkBatWidening
	tst.b	IsDroppingBricks(a5)
	bge.s	.checkBatWidening
	bsr		ProcessAddBrickQueue
.checkBatWidening
	tst.b	WideBatCounter(a5)
	beq.s	.updateTicks
	move.l	WideningRoutine(a5),a0
	jsr		(a0)
	subq.b	#1,WideBatCounter(a5)
	bne.s	.updateTicks

	move.l	WideningBat(a5),a0		; Done widening, now update batzones
	cmp.l	#PwrWidenHoriz,WideningRoutine(a5)
	bne.s	.vertWidening
	move.l	#HorizExtBatZones,P_BatZonesPtr(a0)
	bra.s	.updateTicks
.vertWidening
	move.l	#VerticalExtBatZones,P_BatZonesPtr(a0)

	bra.s	.updateTicks

.oddFrame
	bsr		BrickAnim
; Check tile queues
	move.l	AddTileQueuePtr(a5),a0
	cmpa.l	#AddTileQueue,a0		; Is queue empty?
	beq.s	.removeTileQ
	tst.b	InsanoState(a5)			; Don't add protective border during slowdown
	beq		.removeTileQ
	bsr		ProcessAddTileQueue
.removeTileQ
	move.l	RemoveTileQueuePtr(a5),a0
	cmpa.l	#RemoveTileQueue,a0		; Is queue empty?
	beq.s	.updateTicks
	bsr		ProcessRemoveTileQueue

.updateTicks
	IFD		ENABLE_DEBUG_ENEMYCOLLISION
	bsr		HandleEnemyCollisionTick
	ENDIF
	IFD		ENABLE_DEBUG_BOUNCE_REPT
	bsr		HandleBallCollisionTick
	ENDIF





; 	tst.l	DirtyRowBits(a5)
; 	beq		.todo					; Is stack empty?
; 	tst.b	CUSTOM+VPOSR+1			; Check for extreme load - passed vertical wrap?
; 	beq		.doDirtyRow
; 	cmp.b	#$0a,$dff006			; Check for extreme load
; 	bhi		.todo
; .doDirtyRow
; 	bsr		ProcessDirtyRowQueue
; .todo




	subq.b	#1,BallspeedTick(a5)
	addq.b	#1,FrameTick(a5)
	cmpi.b	#50,FrameTick(a5)
	bne.s	.exit

	clr.b	FrameTick(a5)

	tst.b	BallsMovingFlag(a5)
	bne.s	.blink
	subq.b	#1,GameTick(a5)
	subq.b	#1,BoreTick(a5)
	bne.s	.blink

	bsr		SpiceItUp				; Too boring
.blink
	bsr		TriggerUpdateBlinkBrick

	tst.b	Paused(a5)
	bmi		.notPaused
	bsr		ToggleSeparator
	bra		.checkUserintent
.notPaused
	bsr		BrickDropCountDown

.checkUserintent
	tst.b	UserIntentState(a5)
	beq		.exit
	subq.b	#1,ChillCount(a5)
	bne		.exit
	clr.b	BallsLeft(a5)			; Fake game over to chill on next screen

.exit
	IFD		ENABLE_RASTERMONITOR
	move.w	#$000,$dff180
	ENDIF
	rts

TransitionToNextLevel:
	move.b	#STATE_NOT_RUNNING,GameState(a5)
	; TODO Fancy transition to next level

	clr.b	FrameTick(a5)
	move.b	#SOFTLOCK_FRAMES,GameTick(a5)
	move.b  BallspeedFrameCount(a5),BallspeedTick(a5)

; Transition
	bsr		ClearGameArea
	bsr		ClearPowerup
	bsr		ClearActivePowerupEffects

	tst.b	UserIntentState(a5)		; Skip when chillin'?
	bgt		.drawDemo

	bsr		GameareaDrawNextLevel
	bsr		AwaitAllFirebuttonsReleased
.l2
	bsr		ProcessDirtyRowQueue
	bsr		CheckFirebuttons
	tst.b	d0
	bne.s	.l2

	bsr		GameareaRestoreGameOver
	bra		.continue
.drawDemo
	bsr		GameareaDrawDemo

.continue
	bsr		RestorePlayerAreas
	bsr		ResetPlayers
	bsr		InitPlayerBobs
	bsr		InitialBlitPlayers
	bsr		ResetBalls
	bsr		MoveBall0ToOwner
	bsr		ResetDropClock
	bsr		ResetBricksAndTiles

	bsr		MoveShop				; Move to next spot
	clr.w	Shop+A_State(a5)		; Set SHOP_OPEN

	bsr		GenerateBricks
	bsr		InitGameareaForNextLevel

	IFD		ENABLE_DEBUG_BRICKS
	move.b	#99,BrickDropMinutes(a5)

	lea		Ball0(a5),a3
	clr.b	A_Index(a3)				; Turn animation ON

	moveq	#0,d1
	move.w	B_Effects(a3),d1
	or.w	#1<<BALLEFFECTBIT_BREACH,d1
	move.w	d1,B_Effects(a3)

	move.l	AddBrickQueuePtr(a5),a0
	bsr		AddDebugBricksAscending
	;bsr	AddDebugBricksDescending
	;bsr 	AddDebugBricksForCheckingVposWrap
	; bsr 	AddStaticDebugBricks
	; bsr 	AddPredefinedDebugBricks
	ENDIF

	bsr		DrawClockMinutes
	bsr		DrawClockSeconds
	bsr		DrawLevelCounter

	bsr		AwaitAllFirebuttonsReleased


	IFD		ENABLE_ONESHOT_RELEASE
	move.w	#INITDEBUGBALLSTARTX,d0	; Starting X pos
	move.w	#INITDEBUGBALLSTARTY,d1	; Starting Y pos
	move.l	#INITDEBUGBALLSPEEDX,d2	; Starting X speed
	move.l	#INITDEBUGBALLSPEEDY,d3	; Starting Y speed
	lea		Ball0(a5),a0
	bsr		OneshotReleaseBall
	ENDIF
	IFD		ENABLE_INSANO
	bsr		PwrStartInsanoballz
	ENDIF
	IFD		ENABLE_DEBUG_BALL
	move.b	#$ff,InsanoDrops(a5)
	ENDIF
	IFD		ENABLE_DEBUG_GLUE
	bsr		DebugGlueBats
	move.w	#260,d0
	move.w	#200,d1
	move.l	#INITDEBUGBALLSPEEDX,d2
	move.l	#INITDEBUGBALLSPEEDY,d3
	lea		Ball0(a5),a0
	bsr		OneshotReleaseBall
	ENDIF
	IFD		ENABLE_DEBUG_BAT
	; lea		Player0(a5),a0
	; moveq	#30,d0
	; move.w	d0,A_Y(a0)
	; add.w	A_Height(a0),d0
	; move.w	d0,A_Y_Bottom(a0)

	; lea		Player2(a5),a0
	; moveq	#55,d0
	; move.w	d0,A_X(a0)
	; add.w	A_Width(a0),d0
	; move.w	d0,A_X_Right(a0)

	bsr		InitialBlitPlayers
	ENDIF
	IFD		ENABLE_DEBUG_GUN
	lea		Player0(a5),a0
	moveq	#0,d0
	move.w	P_BatEffects(a0),d0
	or.w	#1<<BATEFFECTBIT_GUN,d0
	move.w	d0,P_BatEffects(a0)
	lea		Player1(a5),a0
	move.w	P_BatEffects(a0),d0
	or.w	#1<<BATEFFECTBIT_GUN,d0
	move.w	d0,P_BatEffects(a0)
	lea		Player2(a5),a0
	move.w	P_BatEffects(a0),d0
	or.w	#1<<BATEFFECTBIT_GUN,d0
	move.w	d0,P_BatEffects(a0)
	lea		Player3(a5),a0
	move.w	P_BatEffects(a0),d0
	or.w	#1<<BATEFFECTBIT_GUN,d0
	move.w	d0,P_BatEffects(a0)
	ENDIF
	IFD		ENABLE_DEBUG_PLAYERS
	; move.w	#180,d0 ; bad miss 1 blink
	; move.w	#194,d1
	; move.w	#179,d0 ; bad miss 1 blink
	; move.w	#194,d1

	move.w	#185,d0
	move.w	#194,d1

	move.l	#INITDEBUGBALLSPEEDX,d2
	move.l	#INITDEBUGBALLSPEEDY,d3
	lea		Ball0(a5),a0
	bsr		OneshotReleaseBall
	ENDIF

	IFD		ENABLE_DEBUG_SUCKER
	move.w	#8*33,d0
	move.w	#8*15,d1
	bsr		AddSuckerEnemy
	ENDIF

	move.b	#STATE_RUNNING,GameState(a5)
	rts

InitDemoGame:
	move.b	#$ff,EnableSfx(a5)		; No sfx when chillin'
	move.l	Player0Enabled(a5),PlayersEnabledCopy(a5)	; Keep menu choices
	lea		Ball0(a5),a0
	move.l	A_OwnerPtr(a0),BallOwnerCopy(a5)

	move.l	#Variables+Player2,A_OwnerPtr(a0)	; Let bat2 be ball-owner.

	; Enable all players, but respect selected controls on menuscreen
	; to be able to check for fire using keyboard or joystick.
	tst.b	Player0Enabled(a5)
	bpl		.player1
	clr.b	Player0Enabled(a5)		; Set CONTROL_JOYSTICK
.player1
	tst.b	Player1Enabled(a5)
	bpl		.player2
	clr.b	Player1Enabled(a5)		; Set CONTROL_JOYSTICK
.player2
	tst.b	Player2Enabled(a5)
	bpl		.player3
	clr.b	Player2Enabled(a5)		; Set CONTROL_JOYSTICK
.player3
	tst.b	Player3Enabled(a5)
	bpl		.forceBatDraw
	clr.b	Player3Enabled(a5)		; Set CONTROL_JOYSTICK

.forceBatDraw
	lea		Player0(a5),a0
	move.w	A_Y_Speed(a0),A_Y_CurrentSpeed(a0)
	lea		Player1(a5),a0
	move.w	A_Y_Speed(a0),A_Y_CurrentSpeed(a0)
	lea		Player2(a5),a0
	move.w	A_X_Speed(a0),A_X_CurrentSpeed(a0)
	lea		Player3(a5),a0
	move.w	A_X_Speed(a0),A_X_CurrentSpeed(a0)

	rts