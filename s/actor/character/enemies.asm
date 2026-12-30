; CREDITS
; Dan Salvato explains how you can use a stack in an efficient way here:
; See: https://youtu.be/lHQkpYhN0yU?t=15097
; Even for low number of items this is quite efficient.
InitEnemies:
	lea		ENEMY_Stack(a5),a0
	lea		EnemyStructs(a5),a1

	moveq	#0,d0
	move.w	ENEMY_MaxSlots(a5),d0
	subq	#1,d0
.l
	move.l	a1,(a0)+				; Populate enemystack
	move.w	#ENEMYSTATE_DEAD,A_State(a1)
	move.w	#11,A_Width(a1)
	move.w	#16,A_Height(a1)
	move.b	#ENEMY_SINMAX,E_MoveLastIndex(a1)
	move.l	#$ffff0000,E_Bob+Bob_Blitmasks(a1)
	move.w	#ENEMY1_MODULO,E_Bob+Bob_SrcModulo(a1)
	move.w	#ENEMY1_MODULO,E_Bob+Bob_DestModulo(a1)
	move.w	#ENEMY1_BLITSIZE,E_Bob+Bob_Blitsize(a1)
	
	lea		Ememystruct_SizeOf(a1),a1
	dbf		d0,.l

	rts

InitEnemyBobs:
    ; Enemy 1
	move.l	BobsBitmapbasePtr(a5),d0	; Init animation frames
	addi.l	#(RL_SIZE*14*4),d0
	move.l	BobsBitmapbasePtr(a5),ENEMY_1Mask(a5)
	addi.l 	#(RL_SIZE*14*4)+(4*2),ENEMY_1Mask(a5)

	move.l	BobsBitmapbasePtr(a5),ENEMY_1SpawnMask(a5)
	addi.l 	#RL_SIZE*14*4+(5*2),ENEMY_1SpawnMask(a5)

	lea		Enemy_1SpawnAnimMap(a5),a0
	lea		ENEMY_1AnimMap(a5),a1
	moveq	#3,d7
.spawnAnimLoop
	move.l	d0,(a0)+
	move.l	d0,(a1)+
	move.l	ENEMY_1SpawnMask(a5),(a0)+
	move.l	ENEMY_1Mask(a5),(a1)+
	addq.l	#2,d0
	dbf		d7,.spawnAnimLoop

	; Suctiondevice
	move.l	BobsBitmapbasePtr(a5),d0
	addi.l	#(RL_SIZE*42*4)+2,d0

	move.l	d0,ENEMY_SuckOffGfx(a5)
	addq.l	#2,d0
	move.l	d0,ENEMY_SuckOnGfx(a5)
	addq.l	#2,d0
	move.l	d0,ENEMY_SuckMask(a5)
	addq.l	#2,d0
	move.l	d0,ENEMY_SuckSpawnMask(a5)

	lea		ENEMY_SuckSpawnAnimMap(a5),a1
	move.l	ENEMY_SuckOffGfx(a5),BobAnimGfx(a1)
	move.l	ENEMY_SuckSpawnMask(a5),BobAnimMask(a1)

	; Explosion
	move.l	BobsBitmapbasePtr(a5),d0	; Init animation frames
	addi.l	#(RL_SIZE*205*4),d0
	move.l	d0,d1
	moveq	#7*2,d7
	add.l	d7,d1

	lea		ExplosionAnimMap(a5),a0
	moveq	#(ENEMY_EXPLOSIONCOUNT/2)-1,d7
.explosionLoop
	move.l	d0,(a0)+				; Gfx
	move.l	d1,(a0)+				; Mask
	move.l	d0,(a0)+				; Gfx	- twice because it's a short animation
	move.l	d1,(a0)+				; Mask
	addq.l	#2,d0
	addq.l	#2,d1
	dbf		d7,.explosionLoop

	rts

; In:	a6 = address to CUSTOM $dff000
ClearEnemies:
	move.l	d7,-(sp)

	move.w	ENEMY_Count(a5),d7
	beq		.done

	subq.w	#1,d7
	lea		ENEMY_Stack(a5),a1
.enemyLoop
	move.l	(a1)+,a0

	bsr	CopyRestoreFromBobPosToScreen

	CLRENEMY	a0

	dbf		d7,.enemyLoop

.done
	clr.w	ENEMY_Count(a5)
	move.l	#Variables+ENEMY_Stack,ENEMY_StackPtr(a5)

	move.l	(sp)+,d7
	rts


; Updates position and updates blitsize during spawn-in.
; In:	a0 = address to enemy struct.
EnemyUpdate:
	tst.w	A_State(a0)
	bmi.s	.exit					; ENEMYSTATE_DEAD?
	cmp.b	#ACTORTYPE_ENEMY_SUCKER,A_Type(a0)
	beq		.checkSpawn

	moveq	#0,d0
	move.b	E_MoveIndex(a0),d0
	bne.s	.sub

	move.b	E_MoveLastIndex(a0),E_MoveIndex(a0)
	bra.s	.move
.sub
	subq.b	#1,E_MoveIndex(a0)
.move
	add.w	d0,d0

	lea		(SinEnemy,pc,d0),a1

	move.w	(a1),d0
	add.w	d0,A_Y(a0)
	add.w	d0,A_Y_Bottom(a0)

.checkSpawn
	tst.w	A_State(a0)				; Is ENEMYSTATE_SPAWNING?
	bne.s	.exit

	moveq	#0,d0
	move.b	ENEMY_SpawnCount(a5),d0
	add.b	d0,d0					; Get spawn-in blitsize
	lea		(Enemy1BlitSizesLUT,pc,d0),a1
	move.w	(a1),E_Bob+Bob_Blitsize(a0)
.exit
	rts

SinEnemy:
	IFD		ENABLE_DEBUG_ENEMYCOLLISION
		dc.w 	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
		dc.w 	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	ELSE
		dc.w 	0,0,-1,-1,-2,-2,-2,-2,-2,-2,-2,-2,-1,-1,0,0
		dc.w 	0,0,1,1,2,2,2,2,2,2,2,2,1,1,0,0
	ENDIF
Enemy1BlitSizesLUT:
	dc.w	ENEMY1_BLITSIZE
	dc.w	(64*15*4)+2
	dc.w	(64*14*4)+2
	dc.w	(64*13*4)+2
	dc.w	(64*12*4)+2
	dc.w	(64*11*4)+2
	dc.w	(64*10*4)+2
	dc.w	(64*9*4)+2
	dc.w	(64*8*4)+2
	dc.w	(64*7*4)+2
	dc.w	(64*6*4)+2
	dc.w	(64*5*4)+2
	dc.w	(64*4*4)+2
	dc.w	(64*3*4)+2
	dc.w	(64*2*4)+2
	dc.w	(64*1*4)+2

; Add 1-8 enemies on gamescreen (up to MaxSlots limit).
SpawnEnemies:
	IFD		ENABLE_DEBUG_ENEMYCOLLISION
	rts
	ENDIF

	move.l	d7,-(sp)

	moveq	#0,d0
	jsr		RndB
	and.b	#%00000111,d0
	move.w	d0,d7
	IFD		ENABLE_DEBUG_BRICKS
	move.w	#ENEMIES_DEFAULTMAX,d7
	sub.w	ENEMY_Count(a5),d7
	ENDIF
.addLoop
	bsr		AddEnemy
	dbf		d7,.addLoop

	bsr		SortEnemies
	move.b	#15,ENEMY_SpawnCount(a5)

	move.l	(sp)+,d7
	rts

SetSpawnedEnemies:
	move.w	ENEMY_Count(a5),d0
	beq		.done

	movem.l	a2-a4,-(sp)

	subq.w	#1,d0
	lea		ENEMY_Stack(a5),a1
.enemyLoop
	move.l	(a1)+,a0

	tst.w	A_State(a0)				; ENEMYSTATE_SPAWNING?
	bne.s	.nextSlot

	move.w	#ENEMYSTATE_SPAWNED,A_State(a0)

	; Check what type spawned
	cmp.l	#Variables+ENEMY_SuckSpawnAnimMap,A_AnimMap(a0)
	beq.s	.sucker
	move.l	#Variables+ENEMY_1AnimMap,A_AnimMap(a0)
	bra.s	.nextSlot
.sucker 
	clr.l	A_AnimMap(a0)
	; Reset mask - BobAnim has updated it during spawn.
	move.l	ENEMY_SuckMask(a5),E_Bob+Bob_Mask(a0)

	move.l	GAMESCREEN_Ptr(a5),a2	; Blit the sucker
	exg		a0,a3
	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	d0,-(sp)
	bsr		CookieBlitToScreen
									; TODO: copy to BACK? Will be overwritten?
	move.l	(sp)+,d0

.nextSlot
	dbf		d0,.enemyLoop

	movem.l	(sp)+,a2-a4
.done
	rts


SortEnemies:
	move.l	d7,-(sp)
.bubbleLoop
	move.w	ENEMY_Count(a5),d7
	beq		.done

	cmp.w	#1,d7
	beq		.done

	subq.w	#2,d7
	moveq	#0,d0					; Clear the swap flag
	lea		ENEMY_Stack(a5),a0
.swapLoop
	move.l	(a0)+,a1
	move.l	(a0),a2

	move.w	A_Y(a2),d2
	cmp.w	A_Y(a1),d2
	bhs.s	.sorted

	move.b	#1,d0
	move.l	a2,-4(a0)
	move.l	a1,(a0)
.sorted
	dbf		d7,.swapLoop

	tst.b	d0
	bne.s	.bubbleLoop
.done
	move.l	(sp)+,d7
	rts

; Adds enemy to list.
AddEnemy:
	IFD		ENABLE_NO_ENEMIES
	rts
	ENDC
	movem.l	d7/a3-a4,-(sp)

	move.w	ENEMY_MaxSlots(a5),d7
	cmp.w	ENEMY_Count(a5),d7
	beq.w	.exit

	addq.w	#1,ENEMY_Count(a5)

	moveq	#0,d0
	jsr		RndB					; Random Y pos
	and.b	#%10011111,d0
	add.b	#34,d0
	move.w	d0,d1

	move.l	ENEMY_StackPtr(a5),a4
	move.l	(a4),a3

	move.b	#ACTORTYPE_ENEMY_SPACEBURGER,A_Type(a3)
	move.w	#6,A_Radius(a5)			; Something like that

	moveq	#0,d0
	jsr		RndB
	add.w	#31,d0

	move.l	#Variables+Enemy_1SpawnAnimMap,A_AnimMap(a3)
	clr.w	A_State(a3)				; Set ENEMYSTATE_SPAWNING

	move.w	d0,A_X(a3)
	add.w	A_Width(a3),d0
	move.w	d0,A_X_Right(a3)
	move.w	d1,A_Y(a3)
	add.w	A_Height(a3),d1
	move.w	d1,A_Y_Bottom(a3)

	and.b	#%00011111,d0
	move.b	d0,E_MoveIndex(a3)
	move.b	#3,A_LastIndex(a3)

	addq.l	#4,ENEMY_StackPtr(a5)
.exit
	movem.l	(sp)+,d7/a3-a4
	rts

; Adds enemy to list.
; In:	= d0.w X
; In:	= d1.w Y
AddSuckerEnemy:
	IFD		ENABLE_NO_ENEMIES
	rts
	ENDC
	movem.l	d7/a3-a4,-(sp)

	move.w	ENEMY_MaxSlots(a5),d7
	cmp.w	ENEMY_Count(a5),d7
	beq.w	.exit

	addq.w	#1,ENEMY_Count(a5)

	move.l	ENEMY_StackPtr(a5),a4
	move.l	(a4),a3

	move.b	#ACTORTYPE_ENEMY_SUCKER,A_Type(a3)
	move.w	#SUCK_DIAMETER/2,A_Radius(a3)

	move.l	ENEMY_SuckOffGfx(a5),E_Bob+Bob_Gfx(a3)	; Pointer to Gfx in CHIP
	move.l	#Variables+ENEMY_SuckSpawnAnimMap,A_AnimMap(a3)
	clr.w	A_State(a3)				; Set ENEMYSTATE_SPAWNING

	move.l	#$00100010,A_Width(a3)	; Set width and height
	move.w	d0,A_X(a3)
	add.w	A_Width(a3),d0
	move.w	d0,A_X_Right(a3)
	move.w	d1,A_Y(a3)
	add.w	A_Height(a3),d1
	move.w	d1,A_Y_Bottom(a3)

	clr.b	E_MoveIndex(a3)

	addq.l	#4,ENEMY_StackPtr(a5)
	move.b	#15,ENEMY_SpawnCount(a5)
.exit
	movem.l	(sp)+,d7/a3-a4
	rts