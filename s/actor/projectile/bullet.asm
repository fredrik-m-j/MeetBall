InitBulletBob:
	move.l		BobsBitmapbasePtr(a5),d0
	addi.l		#RL_SIZE*15*4+14,d0
	move.l		d0,d1
	addi.l		#RL_SIZE*16*4,d1

	moveq		#BULLET_MAXSLOTS-1,d7
	lea			Bulletstructs(a5),a0
.bulletLoop
	CLRBULLET	a0

	move.l		d0,Bullet_Bob+Bob_Gfx(a0)
	move.l		d1,Bullet_Bob+Bob_Mask(a0)
	move.w		#5,A_Height(a0)
	move.w		#5,A_Width(a0)

	move.w		#2,Bullet_Bob+Bob_X_LeftOffset(a0)
	move.w		#5,Bullet_Bob+Bob_Y_TopOffset(a0)
	move.l		#$7c000000,Bullet_Bob+Bob_Blitmasks(a0)
	move.w		#RL_SIZE-4,Bullet_Bob+Bob_SrcModulo(a0)
	move.w		#RL_SIZE-4,Bullet_Bob+Bob_DestModulo(a0)
	move.w		#(64*(5+5+5)*4)+2,Bullet_Bob+Bob_Blitsize(a0)

	lea			Bulletstruct_Sizeof(a0),a0
	dbf			d7,.bulletLoop
	
	rts

; In:	a4 = Adress to player struct
AddBullet:
	cmp.b		#BULLET_MAXSLOTS,BulletCount(a5)
	beq.w		.exit

	addq.b		#1,BulletCount(a5)

	moveq		#BULLET_MAXSLOTS-1,d7
	lea			Bulletstructs(a5),a1
	lea			-Bulletstruct_Sizeof(a1),a1
.findLoop
	lea			Bulletstruct_Sizeof(a1),a1
	tst.w		A_State(a1)
	bmi.s		.freeBullet
	dbf			d7,.findLoop

	bra.w		.exit				; No available bulletstruct
	
.freeBullet
	move.l		a4,A_OwnerPtr(a1)

	cmpa.l		#Variables+Player0,a4
	bne.s		.player1

	move.w		A_X(a4),d0
	subq.w		#1,d0
	move.w		d0,A_X_Right(a1)
	subq.w		#5,d0
	move.w		d0,A_X(a1)

	move.w		A_Height(a4),d0
	lsr.w		#1,d0
	subq.w		#2,d0
	add.w		A_Y(a4),d0
	move.w		d0,A_Y(a1)
	addq.w		#5,d0
	move.w		d0,A_Y_Bottom(a1)

	move.w		#-4,A_X_CurrentSpeed(a1)
	bra.w		.done
.player1
	cmpa.l		#Variables+Player1,a4
	bne.s		.player2

	move.w		A_X_Right(a4),d0
	addq.w		#1,d0
	move.w		d0,A_X(a1)
	addq.w		#5,d0
	move.w		d0,A_X_Right(a1)

	move.w		A_Height(a4),d0
	lsr.w		#1,d0
	subq.w		#2,d0
	add.w		A_Y(a4),d0
	move.w		d0,A_Y(a1)
	addq.w		#5,d0
	move.w		d0,A_Y_Bottom(a1)

	move.w		#4,A_X_CurrentSpeed(a1)
	bra.w		.done
.player2
	cmpa.l		#Variables+Player2,a4
	bne.s		.player3

	move.w		A_Width(a4),d0
	lsr.w		#1,d0
	subq.w		#2,d0
	add.w		A_X(a4),d0
	move.w		d0,A_X(a1)
	addq.w		#5,d0
	move.w		d0,A_X_Right(a1)

	move.w		A_Y(a4),d0
	subq.w		#1,d0
	move.w		d0,A_Y_Bottom(a1)
	subq.w		#5,d0
	move.w		d0,A_Y(a1)

	move.w		#-4,A_Y_CurrentSpeed(a1)
	bra.s		.done
.player3
	move.w		A_Width(a4),d0
	lsr.w		#1,d0
	subq.w		#2,d0
	add.w		A_X(a4),d0
	move.w		d0,A_X(a1)
	addq.w		#5,d0
	move.w		d0,A_X_Right(a1)

	move.w		A_Y_Bottom(a4),d0
	addq.w		#1,d0
	move.w		d0,A_Y(a1)
	addq.w		#5,d0
	move.w		d0,A_Y_Bottom(a1)

	move.w		#4,A_Y_CurrentSpeed(a1)
.done
	clr.w		A_State(a1)			; #BULLET_MOVING
	move.w		#35,P_BatGunCooldown(a4)
.exit
	rts

; Update bullet coordinates, or remove bullet if leaving screen.
BulletUpdates:
	moveq		#BULLET_MAXSLOTS-1,d7
	lea			Bulletstructs(a5),a0
	lea			-Bulletstruct_Sizeof(a0),a0
.bulletLoop		; TODO: consider using free bob stack
	lea			Bulletstruct_Sizeof(a0),a0
	tst.w		A_State(a0)
	bmi.w		.nextBullet

	move.w		A_X_CurrentSpeed(a0),d1
	beq.s		.checkY
	bmi.s		.checkLeft

	move.w		A_X(a0),d0
	add.w		d1,d0
	cmpi.w		#319,d0
	bhi.s		.bulletOffScreen

	move.w		d0,A_X(a0)
	move.w		A_X_Right(a0),d0
	add.w		d1,d0
	move.w		d0,A_X_Right(a0)

	bra.s		.nextBullet
.checkLeft
	move.w		A_X(a0),d0
	add.w		d1,d0
	bmi.s		.bulletOffScreen
	move.w		d0,A_X(a0)
	move.w		A_X_Right(a0),d0
	add.w		d1,d0
	move.w		d0,A_X_Right(a0)

	bra.s		.nextBullet

.checkY
	move.w		A_Y_CurrentSpeed(a0),d1
	beq.s		.nextBullet
	bmi.s		.checkTop

	move.w		A_Y(a0),d0
	add.w		d1,d0
	cmpi.w		#255,d0
	bhi.s		.bulletOffScreen

	move.w		d0,A_Y(a0)
	move.w		A_Y_Bottom(a0),d0
	add.w		d1,d0
	move.w		d0,A_Y_Bottom(a0)

	bra.s		.nextBullet
.checkTop
	move.w		A_Y(a0),d0
	add.w		d1,d0
	bmi.s		.bulletOffScreen
	move.w		d0,A_Y(a0)
	move.w		A_Y_Bottom(a0),d0
	add.w		d1,d0
	move.w		d0,A_Y_Bottom(a0)

	bra.s		.nextBullet
.bulletOffScreen
	bsr			CopyRestoreFromBobPosToScreenNEW
	CLRBULLET	a0
	subq.b		#1,BulletCount(a5)

.nextBullet
	dbf			d7,.bulletLoop

	rts