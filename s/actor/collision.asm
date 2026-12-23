; Collision-handling for moving objects.
CheckCollisions:
	movem.l		d6-d7/a3,-(sp)

	lea			AllBalls,a3
	move.l		(a3)+,d7			; a3 = hAllBallsBall0
.ballLoop
	move.l		(a3)+,a2

	tst.w		A_State(a2)			; Ball stationary/glued?
	bmi			.nextBall

	tst.b		Player0Enabled(a5)
	bmi			.isPlayer1Enabled
	lea			Player0(a5),a1
	bsr			CheckBallBatBoxCollision
	tst.b		d1
	bne			.isPlayer1Enabled

	bsr			VerticalBatCollision
	move.b		#AFTERBATHIT_COUNT,Player0AfterHitCount(a5)
	move.l		a2,Player0AfterHitBall(a5)
	bra			.otherCollisions

.isPlayer1Enabled
	tst.b		Player1Enabled(a5)
	bmi			.isPlayer2Enabled
	lea			Player1(a5),a1
	bsr			CheckBallBatBoxCollision
	tst.b		d1
	bne			.isPlayer2Enabled

	bsr			VerticalBatCollision
	move.b		#AFTERBATHIT_COUNT,Player1AfterHitCount(a5)
	move.l		a2,Player1AfterHitBall(a5)
	bra			.otherCollisions

.isPlayer2Enabled
	tst.b		Player2Enabled(a5)
	bmi			.isPlayer3Enabled
	lea			Player2(a5),a1
	bsr			CheckBallBatBoxCollision
	tst.b		d1
	bne			.isPlayer3Enabled

	bsr			HorizontalBatCollision
	move.b		#AFTERBATHIT_COUNT,Player2AfterHitCount(a5)
	move.l		a2,Player2AfterHitBall(a5)
	bra			.otherCollisions

.isPlayer3Enabled
	tst.b		Player3Enabled(a5)
	bmi			.otherCollisions
	lea			Player3(a5),a1
	bsr			CheckBallBatBoxCollision
	tst.b		d1
	bne			.otherCollisions

	bsr			HorizontalBatCollision
	move.b		#AFTERBATHIT_COUNT,Player3AfterHitCount(a5)
	move.l		a2,Player3AfterHitBall(a5)

.otherCollisions
	clr.b		CollisionRetry(a5)	; Allow 1 retry

	tst.b		B_LeavingBat(a2)
	bmi.s		.brick
	subq.b		#1,B_LeavingBat(a2)
	bra.s		.spriteMove			; Skip brickcollision-check when ball is leaving bat
.brick
	bsr			CheckBallToBrickCollision
	tst.b		d0
	beq.s		.spriteMove
	bsr			MoveBallBack		; Retry
	bra.s		.brick

.spriteMove
	tst.b		CUSTOM+VPOSR+1		; Passed vertical wrap?
	bne			.doMove				; Skip animation
.awaitSpriteMove					; In the rare case we get here early
	cmp.b		#FIRST_Y_POS-1,$dff006	; Check VHPOSR
	blo.b		.awaitSpriteMove
; Move sprites
	btst		#0,FrameTick(a5)	; Even out the load
	beq			.doMove
	bsr			DoSpriteAnim
.doMove
	bsr			MoveSprite
.nextBall
	dbf			d7,.ballLoop

	tst.b		BulletCount(a5)
	beq			.powerup
	bsr			CheckBulletCollision
.powerup
	tst.l		Powerup+Pow_Spr+Spr_Handle(a5)
	beq			.exit
	bsr			CheckPowerupCollision
.exit
	movem.l		(sp)+,d6-d7/a3
	rts

; Checks for ball - bat collision.
; In:	a1 = adress to player structure
; In:	a2 = adress to ball structure
; Out:	d1.b = Returns 0 if collision, -1 if not
CheckBallBatBoxCollision:
	movem.l		d3/d5/d6,-(sp)

	; Construct and check ball TopLeft x,y coordinates
	move.w		A_X(a2),d0
	cmp.w		#-BALL_DIAMETER/2,d0	; Ball leaving left side of screen?
	blt			.exit
	cmp.w		#DISP_WIDTH-BALL_DIAMETER/2,d0	; Ball leaving right side of screen?
	bhs			.exit

	swap		d0
	move.w		A_Y(a2),d0
	cmp.w		#-BALL_DIAMETER/2,d0
	blt			.exit				; Ball too far off-screen
	cmp.b		#DISP_HEIGHT-BALL_DIAMETER/2,d0	; Ball leaving bottom of screen?
	bhs			.exit

	move.w		A_X_Right(a1),d3	; Bat BottomRight x,y coord-pairs
	swap		d3
	move.w		A_Y_Bottom(a1),d3
	
	moveq		#BALL_DIAMETER,d5
	add.w		A_Width(a1),d5
	neg.w		d5

	moveq		#BALL_DIAMETER,d6
	add.w		A_Height(a1),d6
	neg.w		d6

	bsr			CheckBoundingBoxes
.exit
	movem.l		(sp)+,d3/d5/d6
	rts

; Checks for ball - sprite/bob collision.
; ! d3/d5/d6 THRASHED for optimization reasons !
; In:	a1 = adress to 2nd sprite/bob structure
; In:	a2 = adress to ball structure
; Out:	d1.b = Returns 0 if collision, -1 if not
CheckBallBoxCollision:
	; movem.l d3/d5/d6,-(sp)

	move.w		A_X(a2),d0
	swap		d0
	move.w		A_Y(a2),d0

	move.l		hSprBobBottomRightXPos(a1),d3		 ; Sprite/bob BottomRight x,y coord-pairs
	
	moveq		#BALL_DIAMETER,d5
	add.w		hSprBobWidth(a1),d5
	neg.w		d5

	moveq		#BALL_DIAMETER,d6
	add.w		hSprBobHeight(a1),d6
	neg.w		d6

	bsr			CheckBoundingBoxes

	; movem.l (sp)+,d3/d5/d6
	rts

; TODO: consolidate point-to-circle collision code
; Checks for ball - suck area collision.
; In:	a1 = adress to sucker structure
; In:	a2 = adress to ball structure
; Out:	d1.b = Returns 0 if collision, -1 if not
CheckBallSuckerCollision:
	moveq		#-1,d1				; Assume collision

	; move.l		hSprBobTopLeftXPos(a2),d0
	move.w		A_X(a2),d0
	swap		d0
	move.w		A_Y(a2),d0
	move.l		hSprBobTopLeftXPos(a1),d2	 ; Sucker x,y coord-pairs

	addq.w		#BALL_DIAMETER/2,d0	; add radius to get center
	addq.w		#SUCK_DIAMETER/2,d2

	sub.w		d0,d2
	bpl.s		.n1
	neg.w		d2
.n1
	swap		d0
	swap		d2

	addq.w		#BALL_DIAMETER/2,d0
	addq.w		#SUCK_DIAMETER/2,d2

	sub.w		d0,d2
	bpl.s		.n2
	neg.w		d2
.n2
	
	move.w		d2,d0
	swap		d2
	add.w		d2,d0

	cmp.w		#SUCK_DIAMETER/2+BALL_DIAMETER/2,d0
	bhi.s		.done
	moveq		#0,d1
.done
	rts

; Checks for ball - sprite/bob collision.
; d2 THRASHED
; In:	a1 = adress to 2nd sprite/bob structure
; In:	a2 = adress to ball sprite structure
; Out:	d1.b = Returns 0 if collision, -1 if not
BallShopCollision:
	moveq		#-1,d1				; Assume collision

	; move.l		hSprBobTopLeftXPos(a2),d0
	move.w		A_X(a2),d0
	swap		d0
	move.w		A_Y(a2),d0
	move.l		hSprBobTopLeftXPos(a1),d2	 ; Shop x,y coord-pairs

	addq.w		#BALL_DIAMETER/2,d0	; add radius to get center
	addq.w		#SHOP_DIAMETER/2,d2

	sub.w		d0,d2
	bpl.s		.n1
	neg.w		d2
.n1
	swap		d0
	swap		d2

	addq.w		#BALL_DIAMETER/2,d0
	addq.w		#SHOP_DIAMETER/2,d2

	sub.w		d0,d2
	bpl.s		.n2
	neg.w		d2
.n2
	
	move.w		d2,d0
	swap		d2
	add.w		d2,d0

	cmp.w		#SHOP_DIAMETER/2+BALL_DIAMETER/2,d0
	bhi.s		.done
	moveq		#0,d1
.done
	rts


; Checks for actor - actor collision.
; In:	a0 = adress to 1st actor structure
; In:	a1 = adress to 2nd actor structure
; Out:	d1 = Returns 0 if collision
CheckBoxCollisionDONE:
	movem.l		d3/d5/d6,-(sp)

	move.w		A_X(a0),d0			; TopLeft x,y
	swap		d0
	move.w		A_Y(a0),d0

	move.w		A_X_Right(a1),d3	; BottomRight x,y
	swap		d3
	move.w		A_Y_Bottom(a1),d3
	
	moveq		#0,d5
	add.w		A_Width(a0),d5
	add.w		A_Width(a1),d5
	neg.w		d5

	moveq		#0,d6
	add.w		A_Height(a0),d6
	add.w		A_Height(a1),d6
	neg.w		d6

	bsr			CheckBoundingBoxes

	movem.l		(sp)+,d3/d5/d6
	rts

; Checks for sprite/bob - bat collision.
; In:	a0 = adress to 1st sprite/bob structure (NEW STRUCTURE)
; In:	a1 = adress to 2nd sprite/bob structure
; Out:	d1 = Returns 0 if collision
CheckBoxCollisionTEMP:
	movem.l		d3/d5/d6,-(sp)

	move.w		A_X(a0),d0			; Sprite/bob TopLeft x,y (NEW STRUCTURE)
	swap		d0
	move.w		A_Y(a0),d0

	move.l		hSprBobBottomRightXPos(a1),d3		; Sprite/bob BottomRight x,y coord-pairs
	
	moveq		#0,d5
	add.w		A_Width(a0),d5		; (NEW STRUCTURE)
	add.w		hSprBobWidth(a1),d5
	neg.w		d5

	moveq		#0,d6
	add.w		A_Height(a0),d6		; (NEW STRUCTURE)
	add.w		hSprBobHeight(a1),d6
	neg.w		d6

	bsr			CheckBoundingBoxes

	movem.l		(sp)+,d3/d5/d6
	rts

; Checks for sprite/bob - bat collision.
; In:	a0 = adress to 1st sprite/bob structure
; In:	a1 = adress to 2nd sprite/bob structure
; Out:	d1 = Returns 0 if collision
CheckBoxCollision:
	movem.l		d3/d5/d6,-(sp)

	move.w		A_X(a0),d0			; Sprite/bob TopLeft x,y
	swap		d0
	move.w		A_Y(a0),d0

	; move.l		hSprBobBottomRightXPos(a1),d3		; Sprite/bob BottomRight x,y coord-pairs
	move.w		A_X(a1),d3			; Sprite/bob TopLeft x,y
	swap		d3
	move.w		A_Y(a1),d3
	
	moveq		#0,d5
	add.w		A_Width(a0),d5
	add.w		A_Width(a1),d5
	neg.w		d5

	moveq		#0,d6
	add.w		A_Height(a0),d6
	add.w		hSprBobHeight(a1),d6
	neg.w		d6

	bsr			CheckBoundingBoxes

	movem.l		(sp)+,d3/d5/d6
	rts

; Bat - Powerup checks
CheckPowerupCollision:
	lea			Powerup(a5),a0

	tst.b		Player0Enabled(a5)
	bmi.s		.isPlayer1Enabled

	lea			Player0(a5),a1
	bsr			CheckBoxCollisionDONE
	tst.w		d1
	bne.s		.isPlayer1Enabled
	clr.b		DirtyPlayer0Score(a5)
	bsr			CollectPowerup
	bra.s		.exit
.isPlayer1Enabled
	tst.b		Player1Enabled(a5)
	bmi.s		.isPlayer2Enabled

	lea			Player1(a5),a1
	bsr			CheckBoxCollisionDONE
	tst.w		d1
	bne.s		.isPlayer2Enabled
	clr.b		DirtyPlayer1Score(a5)
	bsr			CollectPowerup
	bra.s		.exit
.isPlayer2Enabled
	tst.b		Player2Enabled(a5)
	bmi.s		.isPlayer3Enabled

	lea			Player2(a5),a1
	bsr			CheckBoxCollisionDONE
	tst.w		d1
	bne.s		.isPlayer3Enabled
	clr.b		DirtyPlayer2Score(a5)
	bsr			CollectPowerup
	bra.s		.exit
.isPlayer3Enabled
	tst.b		Player3Enabled(a5)
	bmi.s		.exit

	lea			Player3(a5),a1
	bsr			CheckBoxCollisionDONE
	tst.w		d1
	bne.s		.exit
	clr.b		DirtyPlayer3Score(a5)
	bsr			CollectPowerup
.exit
	rts


; In:	a6 = address to CUSTOM $dff000
CheckBulletCollision:
	moveq		#BULLET_MAXSLOTS-1,d7
	lea			Bulletstructs(a5),a0
	lea			-Bulletstruct_Sizeof(a0),a0
.bulletLoop		; TODO: consider using free bob stack
	lea			Bulletstruct_Sizeof(a0),a0
	tst.w		A_State(a0)
	bmi.w		.nextBullet

	move.w		ENEMY_Count(a5),d6
	beq			.doneEnemies

	subq.w		#1,d6
	lea			ENEMY_Stack(a5),a4
.enemyLoop
	move.l		(a4)+,a1

    cmpi.w      #ENEMYSTATE_SPAWNED,hEnemyState(a1)
	bne.w		.noEnemyCollision

	bsr			CheckBoxCollisionTEMP

	tst.w		d1
	bne.w		.noEnemyCollision

	move.l		A_OwnerPtr(a0),a3	; Who is bulletowner
	move.l		hPlayerScore(a1),d0
	add.l		d0,P_Score(a3)
	bsr			SetDirtyScore

    bsr         CopyRestoreFromBobPosToScreenNEW	; Remove bullet
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)

	exg			a1,a0
    bsr         CopyRestoreFromBobPosToScreen	; Remove enemy from screen
	exg			a1,a0

    move.w      #ENEMYSTATE_EXPLODING,hEnemyState(a1)
    move.l      #Variables+ExplosionAnimMap,hSpriteAnimMap(a1)
	clr.b		hIndex(a1)
    move.b      #ENEMY_EXPLOSIONCOUNT,hLastIndex(a1)

	exg			a0,a1
	lea			SFX_EXPLODE_STRUCT,a0
	jsr			PlaySample
	exg			a0,a1

	bra			.exit				; Assume no more collisions
.noEnemyCollision
	dbf			d6,.enemyLoop

.doneEnemies
    ; Check bullet to brick collision
	moveq		#0,d0
	moveq		#0,d1

	; Calculate pixel samplepoint for Y
	tst.w		A_Y_CurrentSpeed(a0)
	beq			.midY
	bmi			.upY
	move.w		A_Y_Bottom(a0),d1
	bra			.y
.midY
	move.w		A_Y(a0),d1
	addq.w		#2,d1
	bra			.y
.upY
	move.w		A_Y(a0),d1
.y
    
	lsr.w		#3,d1				; What GAMEAREA row?
	lea			GAMEAREA_ROW_LOOKUP,a3
	add.b		d1,d1
	add.b		d1,d1
	add.l		d1,a3
	move.l		(a3),a3				; Row found

	; Calculate pixel samplepoint for X
	tst.w		A_X_CurrentSpeed(a0)
	beq			.midX				; TODO: Check - looks like this never happen
	bmi			.leftX
	move.w		A_X_Right(a0),d0
	bra			.x
.midX
	move.w		A_X(a0),d0
	addq.w		#2,d0
	bra			.x
.leftX
	move.w		A_X(a0),d0
.x

	lsr.w		#3,d0				; What GAMEAREA column?
	add.l		d0,a3				; Byte found

	tst.b		(a3)				; Bullet-brick collision?
	beq.s		.checkBats

	movem.l		a0/a2,-(sp)
	move.l		a0,a2
	bsr			CheckBrickHit
	movem.l		(sp)+,a0/a2

    bsr         CopyRestoreFromBobPosToScreenNEW
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)

	bra			.nextBullet


    ; Check bullet to bat collision (might need to redraw bat)
.checkBats
	tst.b		Player0Enabled(a5)
	bmi			.bat1
	cmp.w		#DISP_WIDTH-30,A_X(a0)
	blo			.bat1

	tst.w		A_X_CurrentSpeed(a0)
	bmi			.redrawBat0

    bsr         CopyRestoreFromBobPosToScreenNEW
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)
.redrawBat0
	lea			Player0(a5),a3
    move.l      GAMESCREEN_BackPtr(a5),a4        ; Redraw bat
	move.l		a2,-(sp)
	move.l		GAMESCREEN_Ptr(a5),a2
	bsr			CookieBlitToScreenNEW
	move.l		(sp)+,a2
	bra			.nextBullet
.bat1
	tst.b		Player1Enabled(a5)
	bmi			.bat2
	cmp.w		#DISP_WIDTH-16,A_X(a0)	; Bat 1 extra sensitive to the 2-word bulletblit
	bhi			.redrawBat1
	cmp.w		#20,A_X(a0)
	bhi			.bat2

	tst.w		A_X_CurrentSpeed(a0)
	bpl			.redrawBat1

    bsr         CopyRestoreFromBobPosToScreenNEW        
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)
.redrawBat1
	lea			Player1(a5),a3
    move.l      GAMESCREEN_BackPtr(a5),a4        ; Redraw bat
	move.l		a2,-(sp)
	move.l		GAMESCREEN_Ptr(a5),a2
	bsr			CookieBlitToScreenNEW
	move.l		(sp)+,a2
	bra			.nextBullet
.bat2
	tst.b		Player2Enabled(a5)
	bmi			.bat3
	cmp.w		#DISP_HEIGHT-16,A_Y(a0)
	blo			.bat3

    bsr         CopyRestoreFromBobPosToScreenNEW        
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)

	lea			Player2(a5),a3
    move.l      GAMESCREEN_BackPtr(a5),a4        ; Redraw bat
	move.l		a2,-(sp)
	move.l		GAMESCREEN_Ptr(a5),a2
	bsr			CookieBlitToScreenNEW
	move.l		(sp)+,a2
	bra			.nextBullet
.bat3
	tst.b		Player3Enabled(a5)
	bmi			.nextBullet
	cmp.w		#16,A_Y(a0)
	bhi			.nextBullet

	tst.w		A_Y_CurrentSpeed(a0)
	bpl			.nextBullet

    bsr         CopyRestoreFromBobPosToScreenNEW        
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)

	lea			Player3(a5),a3
    move.l      GAMESCREEN_BackPtr(a5),a4        ; Redraw bat
	move.l		a2,-(sp)
	move.l		GAMESCREEN_Ptr(a5),a2
	bsr			CookieBlitToScreenNEW
	move.l		(sp)+,a2

.nextBullet
	dbf			d7,.bulletLoop
.exit
	rts

; Checks collision with brick based on "foremost" screen coordinates where ball is moving.
; In:	a2 = address to ball structure
; Out:	d0 = Negative if collision was inconclusive
CheckBallToBrickCollision:
	movem.l		d2-d4/a3-a4,-(sp)

	moveq		#0,d0
	moveq		#0,d1
	moveq		#0,d2
	moveq		#0,d3
	moveq		#0,d4
	moveq		#0,d5
	sub.l		a0,a0
	sub.l		a1,a1

; Check X movement
	tst.l		A_X_CurrentSpeed(a2)
	bmi.s		.movingLeft
; movingRight
	move.w		A_X_Right(a2),d0
	move.w		d0,d2
	subq.w		#BALL_DIAMETER/2,d2	; Where is ball x middle?

	move.w		d0,a0
	subq.w		#BALL_DIAMETER,a0	; Where is ball x behind?
	bra.s		.checkYMovement

.movingLeft
	move.w		A_X(a2),d0			; Leaving GAMEAREA?
	bmi.w		.exit
	move.w		d0,d2
	addq.w		#BALL_DIAMETER/2,d2	; Where is ball x middle?

	move.w		d0,a0
	addq.w		#BALL_DIAMETER,a0	; Where is ball x behind?

.checkYMovement
	tst.l		A_Y_CurrentSpeed(a2)
	bmi.s		.movingUp
; movingDown
	move.w		A_Y_Bottom(a2),d1
	move.w		d1,d3
	subq.w		#BALL_DIAMETER/2,d3	; Where is ball y middle?

	move.w		d1,a1
	subq.w		#BALL_DIAMETER,a1	; Where is ball y behind?
	bra.s		.checkForCollision

.movingUp
	move.w		A_Y(a2),d1			; Leaving GAMEAREA?
	bmi.w		.exit
	move.w		d1,d3
	addq.w		#BALL_DIAMETER/2,d3	; Where is ball y middle?

	move.w		d1,a1
	addq.w		#BALL_DIAMETER,a1	; Where is ball y behind?

.checkForCollision
	move.w		d0,d5				; Save x front for later
	bmi.w		.exit				; Outside GAMEAREA
	move.w		d1,d6				; Save y front for later
	bmi.w		.exit				; Outside GAMEAREA

	lsr.w		#3,d0				; Which game area column is front ball x?
	lsr.w		#3,d2				; Which game area column is middle ball x?
	lsr.w		#3,d1				; Which game area row is front ball y?
	lsr.w		#3,d3				; Which game area row is middle ball y?

	; Lookup middle Y tile
	move.w		d3,d4				; Lookup middle Y row
	add.b		d4,d4
	add.b		d4,d4
	lea			GAMEAREA_ROW_LOOKUP,a3
	add.l		d4,a3
	move.l		(a3),a3				; Row found
	add.l		d0,a3				; # Add front x

	; Lookup middle X tile
	move.w		d1,d4				; # Find row of front Y
	add.b		d4,d4
	add.b		d4,d4
	lea			GAMEAREA_ROW_LOOKUP,a4
	add.l		d4,a4
	move.l		(a4),a4				; Row found
	add.l		d2,a4				; Add middle X

	tst.b		(a3)
	bne.s		.checkHispeedCollision
	tst.b		(a4)
	bne.s		.checkHispeedCollision


	; Did ball have an entirely clear path? This WILL FAIL on high speed > 7px per axis and frame.
	swap		d1					; Preserve front ball y (please give me more registers)
	move.w		a1,d1
	lsr.w		#3,d1				; Which GAMEAREA row is frontX,behindY?

	; Lookup behind Y tile
	move.w		d1,d4				; Find frontX,behindY cell 
	add.b		d4,d4
	add.b		d4,d4
	lea			GAMEAREA_ROW_LOOKUP,a3
	add.l		d4,a3
	move.l		(a3),a3				; Row found
	add.l		d0,a3				; # Add front X

	move.w		a0,d0
	lsr.w		#3,d0				; Which GAMEAREA column is behind ball x?

	; Lookup behind X tile
	swap		d1					; Restore front ball y (please give me more registers)
	move.w		d1,d4				; Find behindX,frontY cell
	add.b		d4,d4
	add.b		d4,d4
	lea			GAMEAREA_ROW_LOOKUP,a4
	add.l		d4,a4
	move.l		(a4),a4				; Row found
	add.l		d0,a4				; Add behind X


	tst.b		(a3)
	bne.s		.checkHispeedCollision
	tst.b		(a4)
	bne.s		.checkHispeedCollision

	bra			.exit

.checkHispeedCollision				; Edgecase: Hispeed collision
	tst.b		(a3)				; Inconclusive collision in both sample points?
	beq			.collision
	tst.b		(a4)
	beq			.collision

	move.l		a3,a1
	cmpi.b		#BRICK_2ND_BYTE,(a1)	; Hit a last byte part of brick?
	bne.s		.n1
	subq.l		#1,a1
.n1
	GETTILE		d1,a1,a0
	move.b		BrickFlags(a0),d1
	beq			.collision			; Solved! Destructable
	btst.l		#BrickBit_NoCollision,d1
	bne			.exit				; Solved! No collision flag set

	move.l		a4,a1
	cmpi.b		#BRICK_2ND_BYTE,(a1)	; Hit a last byte part of brick?
	bne.s		.n2
	subq.l		#1,a1
.n2
	GETTILE		d1,a1,a0
	move.b		BrickFlags(a0),d1
	beq			.collision			; Solved! Destructable
	btst.l		#BrickBit_NoCollision,d1
	bne			.exit				; Solved! No collision flag set

	tst.b		CollisionRetry(a5)
	bmi.s		.resolveHispeed
	subq.b		#1,CollisionRetry(a5)

	moveq		#-1,d0				; INCONCLUSIVE
	bra			.fastExit

.resolveHispeed
	; Multiple attempts was made - ball is probably coming in diagonally
	bsr			CheckBrickHit

	tst.b		(a3)				; Was it removed?
	bne.s		.hispeedBounce
	move.w		B_Effects(a2),d1
	and.b		#BAT_EFFECT_BREACH,d1
	bne.s		.hispeedCollisionExit
.hispeedBounce
	neg.l		A_X_CurrentSpeed(a2)	; Actual *corner* case let's bounce diagonally!
	neg.l		A_Y_CurrentSpeed(a2)

	; Also move X and Y 2 pixel towards middle of screen
	move.w		#2,d0				; 2 pixels
	cmp.w		#DISP_WIDTH/2,A_X(a2)
	blo			.moveToPosX
	sub.w		d0,A_X(a2)
	sub.w		d0,A_X_Right(a2)
	bra			.hispeedMoveToCenterY
.moveToPosX
	add.w		d0,A_X(a2)
	add.w		d0,A_X_Right(a2)
.hispeedMoveToCenterY
	cmp.w		#DISP_HEIGHT/2,A_Y(a2)
	blo			.moveToPosY
	sub.w		d0,A_Y(a2)
	sub.w		d0,A_Y_Bottom(a2)
	bra			.exit				; Consider it resolved
.moveToPosY
	add.w		d0,A_Y(a2)
	add.w		d0,A_Y_Bottom(a2)
	bra			.exit				; Consider it resolved

.hispeedCollisionExit
	bra			.fastExit

.collision
	tst.b		(a3)				; Front X, Middle Y collided?
	beq.s		.yCollision

	bsr			CheckBrickHit		; X collision confirmed!

	move.b		BrickFlags(a1),d1
	btst.l		#BrickBit_NoCollision,d1
	bne			.yCollision

	tst.b		(a3)				; Was it removed?
	bne.s		.bounceX
	move.w		B_Effects(a2),d0
	and.b		#BAT_EFFECT_BREACH,d0
	bne.s		.yCollision

.bounceX
	neg.l		A_X_CurrentSpeed(a2)	; Let's bounce!
	bmi.s		.subRemainderX
; addRemainderX
	and.w		#$0007,d5			; Get X remainder "ball in brick"
	beq.s		.yCollision

	moveq		#BALL_DIAMETER,d0
	sub.w		d5,d0
	add.w		d0,d0				; Double remainder so that it looks like ball bounced on brick surface
	add.w		d0,A_X(a2)
	add.w		d0,A_X_Right(a2)
	bra.s		.yCollision
.subRemainderX
	and.w		#$0007,d5			; Get X remainder "ball in brick"
	beq.s		.yCollision
	
	add.w		d5,d5				; Double remainder so that it looks like ball bounced on brick surface
	sub.w		d5,A_X(a2)
	sub.w		d5,A_X_Right(a2)

.yCollision
	tst.b		(a4)				; Middle X, Front Y collided?
	beq.s		.exit

	exg			a4,a3
	bsr			CheckBrickHit		; Y collision confirmed!

	move.b		BrickFlags(a1),d1
	btst.l		#BrickBit_NoCollision,d1
	bne			.exit				; Solved!

	tst.b		(a3)				; Was it removed?
	bne.s		.bounceY
	move.w		B_Effects(a2),d0
	and.b		#BAT_EFFECT_BREACH,d0
	bne.s		.exit

.bounceY
	neg.l		A_Y_CurrentSpeed(a2)	; Let's bounce!
	bmi.s		.subRemainderY
; addRemainderY
	and.w		#$0007,d6			; Get Y remainder "ball in brick"
	beq.s		.exit

	moveq		#BALL_DIAMETER,d0
	sub.w		d6,d0
	add.w		d0,d0				; Double remainder so that it looks like ball bounced on brick surface
	add.w		d0,A_Y(a2)
	add.w		d0,A_Y_Bottom(a2)
	bra.s		.exit
.subRemainderY
	and.w		#$0007,d6			; Get Y remainder "ball in brick"
	beq.s		.exit

	add.w		d6,d6				; Double remainder so that it looks like ball bounced on brick surface
	sub.w		d6,A_Y(a2)
	sub.w		d6,A_Y_Bottom(a2)

.exit
	moveq		#0,d0
.fastExit
	movem.l		(sp)+,d2-d4/a3-a4
	rts

; In:		 a2 = address to ball structure
CheckBallToShopCollision:
	lea			ShopBob,a1
	bsr			BallShopCollision

	tst.b		d1
	bne			.exit

	move.l		a2,ShopCustomerBall(a5)
	move.b		#STATE_SHOPPING,GameState(a5)
	; Shoploop executes from gameloop to let the VBL interrupt finish current frame
.exit
	rts


; It's assumed that a ball to enemy collision was determined before calling this routine.
; In:		 a1 = Address to enemy structure
; In:		 a2 = Address to ball structure
DoBallEnemyCollision:
	movem.l		a2-a3,-(sp)

	exg			a0,a1
	bsr			CopyRestoreFromBobPosToScreen		 ; Remove enemy from screen
	exg			a0,a1

	move.w		B_Effects(a2),d0
	and.b		#BAT_EFFECT_BREACH,d0	; Should ball bounce on enemy?
	bne			.updateScore

	tst.w		A_Y_CurrentSpeed(a2)
	bmi			.fromBelow
	tst.w		A_X_CurrentSpeed(a2)
	bmi			.fromAboveRight

	; Ball from ABOVE LEFT - Compare ball bottom-right with enemy top-left
	move.w		A_X_Right(a2),d0	; Ball X
	move.w		A_Y_Bottom(a2),d1	; Ball Y
	sub.w		hSprBobTopLeftXPos(a1),d0	; Enemy X
	sub.w		hSprBobTopLeftYPos(a1),d1	; Enemy Y
	bra			.checkBounce
	
.fromAboveRight
	; Compare ball bottom-left with enemy top-right
	move.w		A_X(a2),d0			; Ball X
	move.w		A_Y_Bottom(a2),d1	; Ball Y
	sub.w		hSprBobBottomRightXPos(a1),d0
	neg.w		d0
	sub.w		hSprBobTopLeftYPos(a1),d1
	bra			.checkBounce

.fromBelow
	tst.w		A_X_CurrentSpeed(a2)
	bmi			.fromBelowRight

	; Ball from BELOW LEFT - Compare ball top-right with enemy bottom-left
	move.w		A_X_Right(a2),d0
	move.w		A_Y(a2),d1
	sub.w		hSprBobTopLeftXPos(a1),d0
	sub.w		hSprBobBottomRightYPos(a1),d1
	neg.w		d1
	bra			.checkBounce

.fromBelowRight
	; Compare ball top-left with enemy bottom-right
	move.w		A_X(a2),d0
	move.w		A_Y(a2),d1
	sub.w		hSprBobBottomRightXPos(a1),d0
	neg.w		d0
	sub.w		hSprBobBottomRightYPos(a1),d1
	neg.w		d1


.checkBounce
	;				X		Y						; Which axis has least distance?
	cmp.w		d0,d1
	bhi			.bounceX
	blo			.bounceY

	neg.l		A_Y_CurrentSpeed(a2)	; same distance - bounce both X & Y
.bounceX
	neg.l		A_X_CurrentSpeed(a2)	; X, Let's bounce!
	bra			.updateScore
.bounceY
	neg.l		A_Y_CurrentSpeed(a2)	; Y, Let's bounce!


.updateScore
	move.l		hPlayerScore(a1),d0

	tst.b		InsanoState(a5)
	bmi			.normalScore

	lsl.w		d0					; Double score for every player when Insanoballz
	ALLSCORE	d0
	bra			.explode

.normalScore
	move.l		A_OwnerPtr(a2),a3	; TODO: Possibly replace a3 with a0???
	add.l		d0,P_Score(a3)		; add points
	bsr			SetDirtyScore

.explode
	move.w		#ENEMYSTATE_EXPLODING,hEnemyState(a1)
	move.l		#Variables+ExplosionAnimMap,hSpriteAnimMap(a1)
	clr.b		hIndex(a1)
	move.b		#ENEMY_EXPLOSIONCOUNT,hLastIndex(a1)

	lea			SFX_EXPLODE_STRUCT,a0
	jsr			PlaySample

	movem.l		(sp)+,a2-a3

	rts


; CREDITS
; Collision checking using bounding boxes
; Author:	John Girvin (nivrig)
;					https://nivrig.com
;	https://gist.github.com/johngirvin/75da8854aa91052e08956e9e558f2dca
; 68000 2xCMP AABB check between box A and B
; December 2021 vgn: Some fixes and modifications to suit my needs.
;
; In:	d0 = ax,ay						x,y coordinates of top-left of A
; In:	d3 = bx,by						x,y coordinates of bottom-right of B
; In:	d5 = -(aw+bw)		 -(A width + B width)
; In:	d6 =-(ah+bh)		 -(A height + B height)
; Out:		d1.b = Returns 0 if collision, -1 if not
CheckBoundingBoxes:
	moveq		#-1,d1				;assume no collision

	sub.w		d3,d0				;d0=ay-by
	cmp.w		d6,d0				;cmp #-(ah+bh)
	bls			.cd_done			;Skip if Y out of range

	swap		d0
	swap		d3

	sub.w		d3,d0				;Get ax-bx in d0
	cmp.w		d5,d0				;cmp #-(aw+bw)
	bls			.cd_done			;Skip if X out of range
	
	moveq		#0,d1
.cd_done
	rts


; In:	a2 = adress to ball
; In:	a1 = adress to player
VerticalBatCollision:
	move.l		a2,a0				; Work with ball in a0

	moveq		#BALL_DIAMETER/2,d1	; Use ball centre Y pos in comparisons

	add.w		A_Y(a0),d1
	; Calculate relative Y pos
	sub.w		A_Y(a1),d1

	lea			P_BatZonesPtr(a1),a2
	move.l		(a2),a2
.batZoneLoop
	move.l		(a2)+,d0
	beq.s		.foundZone

	cmp.b		d0,d1
	ble.s		.foundZone
	addq.l		#4,a2
	bra.s		.batZoneLoop
.foundZone
	move.l		(a2),a2
	jsr			(a2)				; Bouncefunction

; Check ball pos
	tst.w		d1					; Don't compensate bat-edge collisions (forgot how this works)
	bmi.s		.sfx
	cmp.w		A_Height(a1),d1
	bgt.s		.sfx

	cmp.l		#Variables+Player0,a1
	bne.s		.bat1

	move.w		A_X_Right(a0),d1	; Check for any excess speed/"ball inside bat"
	sub.w		A_X(a1),d1			; Any excess is a positive number
	beq.s		.sfx
	sub.w		d1,A_X(a0)			; New X position with compensation for excess speed
	sub.w		d1,A_X_Right(a0)
	bra			.sfx
.bat1
	move.w		A_X_Right(a1),d1	; Check for any excess speed/"ball inside bat"
	sub.w		A_X(a0),d1			; Any excess is a positive number
	beq			.sfx
	add.w		d1,A_X(a0)			; New X position with compensation for excess speed
	add.w		d1,A_X_Right(a0)

.sfx
	move.l		a0,-(sp)
	lea			SFX_BOUNCE_STRUCT,a0
	jsr			PlaySample
	move.l		(sp)+,a0

	clr.b		B_LeavingBat(a0)	; Give it a frame

; checkGlue
	move.w		P_BatEffects(a1),d0
	and.b		#BAT_EFFECT_GLUE,d0
	beq.s		.ballOwner

	move.l		A_X_CurrentSpeed(a0),A_X_Speed(a0)	; Store X + Y for later ball release
	move.l		A_Y_CurrentSpeed(a0),A_Y_Speed(a0)
	clr.l		A_X_CurrentSpeed(a0)	; Clear X + Y speeds
	clr.l		A_Y_CurrentSpeed(a0)
	move.w		#BALL_HELD,A_State(a0)
.ballOwner
	cmp.l		#2,AllBalls			; Insano?
	bhi			.exit

	bsr			SetBallColor
	move.l		a1,A_OwnerPtr(a0)	; Update ballowner
.exit
	move.w		#SOFTLOCK_FRAMES<<8+ANTIBOREDOM_SEC,GameTick(a5)	; Reset soft-lock + boredom counters

	move.l		a0,a2				; restore ball
	rts

; In:	a0 = adress to ball
; In:	a1 = adress to bat
VertBounceVeryExtraUp:
	move.l		BallSpeedx1(a5),d1

	cmp.l		#Variables+Player0,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)
	move.l		BallSpeedx3(a5),d1
	neg.l		d1
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
VertBounceExtraUp:
	move.l		BallSpeedx2(a5),d1
	neg.l		d1
	move.l		d1,A_Y_CurrentSpeed(a0)

	cmp.l		#Variables+Player1,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)
	rts
VertBounceUp:
	move.l		BallSpeedx3(a5),d1
	cmp.l		#Variables+Player0,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)

	move.l		BallSpeedx1(a5),d1
	neg.l		d1
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
VertBounceDown:
	move.l		BallSpeedx3(a5),d1

	cmp.l		#Variables+Player0,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)

	move.l		BallSpeedx1(a5),A_Y_CurrentSpeed(a0)
	rts
VertBounceExtraDown:
	move.l		BallSpeedx2(a5),d1
	move.l		d1,A_Y_CurrentSpeed(a0)

	cmp.l		#Variables+Player0,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)
	rts
VertBounceVeryExtraDown:
	move.l		BallSpeedx1(a5),d1

	cmp.l		#Variables+Player0,a1
	bne.s		.setX
	neg.l		d1
.setX
	move.l		d1,A_X_CurrentSpeed(a0)

	move.l		BallSpeedx3(a5),A_Y_CurrentSpeed(a0)
	rts


; In:	a1 = adress to player
; In:	a2 = adress to ball
HorizontalBatCollision:
	move.l		a2,a0				; Save and work with ball in a0

	moveq		#BALL_DIAMETER/2,d1	; Use ball centre X pos in comparisons

	add.w		A_X(a0),d1			; Calculate relative X pos
	sub.w		A_X(a1),d1

	lea			P_BatZonesPtr(a1),a2
	move.l		(a2),a2
.batZoneLoop
	move.l		(a2)+,d0
	beq.s		.foundZone

	cmp.b		d0,d1
	ble.s		.foundZone
	addq.l		#4,a2
	bra.s		.batZoneLoop
.foundZone
	move.l		(a2),a2
	jsr			(a2)				; Bouncefunction

; Check ball pos
	tst.w		d1					; Don't compensate bat-edge collisions (forgot how this works)
	bmi.s		.sfx
	cmp.b		A_Width(a1),d1
	bgt.s		.sfx

	cmp.l		#Variables+Player2,a1
	bne.s		.bat3

	move.w		A_Y_Bottom(a0),d1	; Check for any excess speed/"ball inside bat"
	sub.w		A_Y(a1),d1			; Any excess is a positive number
	beq			.sfx
	sub.w		d1,A_Y(a0)			; New Y position with compensation for excess speed
	sub.w		d1,A_Y_Bottom(a0)
	bra			.sfx
.bat3
	move.w		A_Y_Bottom(a1),d1	; Check for any excess speed/"ball inside bat"
	sub.w		A_Y(a0),d1			; Any excess is a positive number
	beq			.sfx
	add.w		d1,A_Y(a0)			; New Y position with compensation for excess speed
	add.w		d1,A_Y_Bottom(a0)

.sfx
	move.l		a0,-(sp)
	lea			SFX_BOUNCE_STRUCT,a0
	jsr			PlaySample
	move.l		(sp)+,a0

	clr.b		B_LeavingBat(a0)	; Give it a frame

; checkGlue
	move.w		P_BatEffects(a1),d0
	and.b		#BAT_EFFECT_GLUE,d0
	beq.s		.ballOwner

	move.l		A_X_CurrentSpeed(a0),A_X_Speed(a0)	; Store X + Y for later ball release
	move.l		A_Y_CurrentSpeed(a0),A_Y_Speed(a0)
	clr.l		A_X_CurrentSpeed(a0)	; Clear X + Y speeds
	clr.l		A_Y_CurrentSpeed(a0)
	move.w		#BALL_HELD,A_State(a0)
.ballOwner
	cmp.l		#2,AllBalls			; Insano?
	bhi			.exit

	bsr			SetBallColor
	move.l		a1,A_OwnerPtr(a0)	; Update ballowner

.exit
	move.w		#SOFTLOCK_FRAMES<<8+ANTIBOREDOM_SEC,GameTick(a5)	; Reset soft-lock + boredom counters
	move.l		a0,a2				; Restore ball
	rts

; In:	a0 = adress to ball
; In:	a1 = adress to bat
HorizBounceVeryExtraLeft:
	move.l		BallSpeedx3(a5),d1

	neg.l		d1
	move.l		d1,A_X_CurrentSpeed(a0)

	move.l		BallSpeedx1(a5),d1

	cmp.l		#Variables+Player2,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
HorizBounceExtraLeft:
	move.l		BallSpeedx2(a5),d1

	neg.l		d1
	move.l		d1,A_X_CurrentSpeed(a0)

	cmp.l		#Variables+Player3,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
HorizBounceLeft:
	move.l		BallSpeedx1(a5),d1

	neg.l		d1
	move.l		d1,A_X_CurrentSpeed(a0)

	move.l		BallSpeedx3(a5),d1

	cmp.l		#Variables+Player2,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
HorizBounceRight:
	move.l		BallSpeedx1(a5),A_X_CurrentSpeed(a0)
	move.l		BallSpeedx3(a5),d1

	cmp.l		#Variables+Player2,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
HorizBounceExtraRight:
	move.l		BallSpeedx2(a5),d1
	move.l		d1,A_X_CurrentSpeed(a0)

	cmp.l		#Variables+Player2,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts
HorizBounceVeryExtraRight:
	move.l		BallSpeedx3(a5),A_X_CurrentSpeed(a0)
	move.l		BallSpeedx1(a5),d1

	cmp.l		#Variables+Player2,a1
	bne.s		.setY
	neg.l		d1
.setY
	move.l		d1,A_Y_CurrentSpeed(a0)
	rts