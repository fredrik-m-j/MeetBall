; Initializes things
InitShop:
	move.l	d7,-(sp)

	move.l	BobsBitmapbasePtr(a5),d0	; Init animation frames
	addi.l	#(RL_SIZE*88*4),d0
	move.l	BobsBitmapbasePtr(a5),d1
	addi.l	#(RL_SIZE*(88+69)*4),d1

	lea		ShopAnimMap,a0

	moveq	#9,d7
.loop1
	move.l	d0,(a0)+
	move.l	d1,(a0)+
	addq.l	#4,d0
	addq.l	#4,d1
	dbf		d7,.loop1

	move.l	BobsBitmapbasePtr(a5),d0
	addi.l	#(RL_SIZE*(88+23)*4),d0
	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(88+69+23)*4),d1

	moveq	#9,d7
.loop2
	move.l	d0,(a0)+
	move.l	d1,(a0)+
	addq.l	#4,d0
	addq.l	#4,d1
	dbf		d7,.loop2

	move.l	BobsBitmapbasePtr(a5),d0
	addi.l	#(RL_SIZE*(88+46)*4),d0
	move.l	BobsBitmapbasePtr(a5),d1
	addi.l 	#(RL_SIZE*(88+46)*4)+20,d1

	moveq	#4,d7
.loop3
	move.l	d0,(a0)+
	move.l	d1,(a0)+
	addq.l	#4,d0
	addq.l	#4,d1
	dbf		d7,.loop3

	; Init shop
	move.b	#ACTORTYPE_SHOP,Shop+A_Type(a5)
	move.l  #ShopTopLeftPos,Shop+S_PosLUTPtr(a5)
	move.l	#ShopAnimMap,Shop+A_AnimMap(a5)
	move.b	#24,Shop+A_LastIndex(a5)
	move.w	#12,Shop+A_Width(a5)
	move.w	#12,Shop+A_Height(a5)
	move.w	#SHOP_DIAMETER/2,Shop+A_Radius(a5)
	move.l	#$ffff0000,Shop+S_Bob+Bob_Blitmasks(a5)
	move.w	#10,Shop+S_Bob+Bob_X_LeftOffset(a5)
	move.w	#10,Shop+S_Bob+Bob_X_RightOffset(a5)
	move.w	#5,Shop+S_Bob+Bob_Y_TopOffset(a5)
	move.w	#5,Shop+S_Bob+Bob_Y_BottomOffset(a5)
	move.w	#SHOP_MODULO,Shop+S_Bob+Bob_SrcModulo(a5)
	move.w	#SHOP_MODULO,Shop+S_Bob+Bob_DestModulo(a5)
	move.w	#SHOP_BLITSIZE,Shop+S_Bob+Bob_Blitsize(a5)
	
	; Init shopkeep
	move.l	BobsBitmapbasePtr(a5),d0
	addi.l	#(RL_SIZE*14*4)+20,d0

	move.b	#ACTORTYPE_SHOPKEEP,Shopkeep+A_Type(a5)
	move.w	#31,Shopkeep+A_Width(a5)
	move.w	#25,Shopkeep+A_Height(a5)
	move.l	d0,Shopkeep+SK_Bob+Bob_Mask(a5)	; Same mask for Mon and Ander
	move.l	#$ffff0000,Shopkeep+SK_Bob+Bob_Blitmasks(a5)
	move.w	#SHOPKEEP_MODULO,Shopkeep+SK_Bob+Bob_SrcModulo(a5)
	move.w	#SHOPKEEP_MODULO,Shopkeep+SK_Bob+Bob_DestModulo(a5)
	move.w	#SHOPKEEP_BLITSIZE,Shopkeep+SK_Bob+Bob_Blitsize(a5)

	addi.l	#(RL_SIZE*25*4),d0
	move.l	d0,Shopkeep_MonGfx(a5)
	addq.l	#4,d0
	move.l	d0,Shopkeep_AnderGfx(a5)

	move.l	(sp)+,d7
	rts


SinShopCount:	dc.w	17
SinShop:
	dc.w 	0,0,-1,-1,-1,-1,-1,-1,0,0,1,1,1,1,1,1
	dc.w	0,0
CosinShop:
	dc.w 	-1,-1,-1,0,0,0,1,1,1,1,1,1,0,0,0,-1
	dc.w	-1,-1

; Moves the shop around
ShopUpdates:
	move.b	FrameTick(a5),d0
	and.b	#3,d0					; Updates every 4th frame
	bne		.fastExit

	movem.l	d7/a2,-(sp)

	lea		Shop(a5),a0
	move.w	SinShopCount,d0
	add.w	d0,d0

	lea		(SinShop,pc,d0),a1
	lea		CosinShop,a2
	move.w	(a2,d0.w),d7
	beq.s	.sin

	add.w	d7,A_Y(a0)
	add.w	d7,A_Y_Bottom(a0)
.sin
	move.w	(a1),d7
	beq.s	.checkCounter

	add.w	d7,A_X(a0)
	add.w	d7,A_X_Right(a0)

.checkCounter
	tst.w	SinShopCount
	bne.s	.sub
	move.w	#17,SinShopCount
	bra.s	.exit
.sub
	subq.w	#1,SinShopCount
.exit
	movem.l	(sp)+,d7/a2
.fastExit
	rts

; Create a shop pool of available items for this ball-owner
; In:   a0 = address to ball structure
CreateShopPool:
	movem.l	a2-a4,-(sp)

	lea		ShopPool,a4

.clearLoop
	move.l	(a4),d0
	beq.s	.fillPool

	clr.l	(a4)+
	bra.s	.clearLoop

.fillPool
	move.l	A_OwnerPtr(a0),a0
	lea		ShopItems,a4
	lea		ShopPool,a2
.fillLoop
	tst.l	(a4)
	beq.s	.exit

	move.l	(a4),a3
	move.l	hItemValidFunction(a3),a3
	jsr		(a3)					; Function require bat address in a0

	tst.b	d0
	bmi.s	.nextItem
	move.l	(a4)+,(a2)+
	bra.s	.fillLoop

.nextItem
	addq.l	#4,a4
	bra.s	.fillLoop
.exit
	movem.l	(sp)+,a2-a4
	rts

; Open shop for the ball-owner.
; In:	a6 = address to CUSTOM $dff000
GoShopping:
	clr.b	Paused(a5)

	move.l	Shop+S_CustomerBall(a5),a0

	move.l	a0,-(sp)
	bsr		CreateShopPool
	move.l	(sp)+,a0
	bsr		EnterShop
	
	move.w	#SHOP_CLOSING,Shop+A_State(a5)	; Closing now...

	st		Paused(a5)
	move.b	#STATE_RUNNING,GameState(a5)
	rts


; In:   a0 = address to ball structure
; In:	a6 = address to CUSTOM $dff000
EnterShop:
	tst.b	UserIntentState(a5)
	bgt		.fastExit

	movem.l	a2-a4,-(sp)

	btst.b	#0,FrameTick(a5)
	beq		.mon
	move.l	Shopkeep_AnderGfx(a5),Shopkeep+SK_Bob+Bob_Gfx(a5)
	bra		.enter
.mon
	move.l	Shopkeep_MonGfx(a5),Shopkeep+SK_Bob+Bob_Gfx(a5)

.enter
	move.l	A_OwnerPtr(a0),a1
	lea		Player0(a5),a3
	cmpa.l	a3,a1
	bne.w	.bat1

.awaitPlayer0ReleaseFirebutton
	bsr		CheckPlayer0Fire
	tst.b	d0
	beq.s	.awaitPlayer0ReleaseFirebutton

	bsr		EnterVerticalShop
	; Retore bat
	lea		Player0(a5),a3
	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2
	bsr		CookieBlitToScreen

	clr.b	DirtyPlayer0Score(a5)
	bra.w	.checkout
.bat1
	IFD		ENABLE_DEBUG_PLAYERS
	bra		.exit
	ENDIF

	move.l	A_OwnerPtr(a0),a1
	lea		Player1(a5),a3
	cmpa.l	a3,a1
	bne.w	.bat2

.awaitPlayer1ReleaseFirebutton
	bsr		CheckPlayer1Fire
	tst.b	d0
	beq.s	.awaitPlayer1ReleaseFirebutton

	bsr		EnterVerticalShop
	; Retore bat
	lea		Player1(a5),a3
	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2
	bsr		CookieBlitToScreen

	clr.b	DirtyPlayer1Score(a5)
	bra.s	.checkout
.bat2
	IFD		ENABLE_DEBUG_PLAYERS
	bra		.exit
	ENDIF

	move.l	A_OwnerPtr(a0),a1
	lea		Player2(a5),a3
	cmpa.l	a3,a1
	bne.s	.bat3

.awaitPlayer2ReleaseFirebutton
	bsr		CheckPlayer2Fire
	tst.b	d0
	beq.s	.awaitPlayer2ReleaseFirebutton

	bsr		EnterHorizontalShop
	; Retore bat
	lea		Player2(a5),a3
	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2
	bsr		CookieBlitToScreen

	clr.b	DirtyPlayer2Score(a5)
	bra.s	.checkout
.bat3
.awaitPlayer3ReleaseFirebutton
	IFD		ENABLE_DEBUG_PLAYERS
	bra		.exit
	ENDIF
	lea		Player3(a5),a3

	bsr		CheckPlayer3Fire
	tst.b	d0
	beq.s	.awaitPlayer3ReleaseFirebutton

	bsr		EnterHorizontalShop
	; Retore bat
	lea		Player3(a5),a3
	move.l	GAMESCREEN_BackPtr(a5),a4
	move.l	GAMESCREEN_Ptr(a5),a2
	bsr		CookieBlitToScreen

	clr.b	DirtyPlayer3Score(a5)
.checkout
	tst.l	Shop+S_SelectedItemPtr(a5)
	beq.s	.exit
	move.l	Shop+S_SelectedItemPtr(a5),a2
	; Expected input:
	move.l	a3,a0					; a0 address to bat
	jsr		(a2)

	lea		SFX_POWERUP_STRUCT,a0
	jsr		PlaySample
.exit
	movem.l	(sp)+,a2-a4
.fastExit
	rts

; Move the shop to locations found in the LUT
MoveShop:
	lea		Shop(a5),a0
.tryGetNexPos
	move.l	S_PosLUTPtr(a0),a1
	move.l	(a1)+,d0
	bne.s	.setNextPos

	move.l  #ShopTopLeftPos,S_PosLUTPtr(a0)	; Reset
	bra.s	.tryGetNexPos
.setNextPos
	move.w	d0,A_Y(a0)
	add.w	A_Height(a0),d0
	move.w	d0,A_Y_Bottom(a0)
	swap	d0
	move.w	d0,A_X(a0)
	add.w	A_Width(a0),d0
	move.w	d0,A_X_Right(a0)

	move.l	a1,S_PosLUTPtr(a0)		; Update to next position

	rts

; In:   a3 = address to player structure
; In:	a6 = address to CUSTOM $dff000
EnterHorizontalShop:
	movem.l	d2/a2-a5,-(sp)

	move.l	GAMESCREEN_Ptr(a5),a4

	lea		Player2(a5),a0
	cmpa.l	a0,a3
	bne.s	.topOffset
	move.l	#(RL_SIZE*(224-13)*4),Shop+S_VertOffset(a5)
	lea		Shopkeep(a5),a0
	move.w	#64,A_X(a0)
	move.w	#64+32,A_X_Right(a0)
	move.w	#211-15,A_Y(a0)
	move.w	#211-15+25,A_Y_Bottom(a0)
	bra.s	.draw
.topOffset
	move.l	#(RL_SIZE*15*4),Shop+S_VertOffset(a5)
	lea		Shopkeep(a5),a0
	move.w	#64,A_X(a0)
	move.w	#64+32,A_X_Right(a0)
	clr.w	A_Y(a0)
	move.w	#0+25,A_Y_Bottom(a0)

.draw
	move.l	GAMESCREEN_Ptr(a5),a0
	addq.l	#8,a0
	add.l	Shop+S_VertOffset(a5),a0
	moveq	#RL_SIZE-24,d0
	move.w	#(64*32*4)+12,d1
	bsr		ClearBlitWords			; Clear GAMESCREEN for horiz bat

	move.l	GAMESCREEN_Ptr(a5),a2	; Draw strings
	lea		(RL_SIZE*1*4)+12(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	bsr		PlotShopDealString

	bsr		GetRandomShopItem
	move.l	hItemFunction(a0),Shop+S_ItemAPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*10*4)+8(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	bsr		PlotShopHorizontalItemText

	move.l	GAMESCREEN_Ptr(a5),a2
	lea	(RL_SIZE*(10+7)*4)+18(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	bsr		PlotShopExitString

	bsr		GetRandomShopItem
	move.l	hItemFunction(a0),Shop+S_ItemBPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*10*4)+22(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	bsr		PlotShopHorizontalItemText

	move.l	GAMESCREEN_Ptr(a5),a2	; Fill background
	lea		RL_SIZE+RL_SIZE+RL_SIZE+8(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	move.w	#(4*RL_SIZE)-24,d1
	move.w	#(64*10*1)+12,d2
	bsr		FillBoxBlit				; DEAL?

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*11*4)+RL_SIZE+RL_SIZE+8(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	move.w	#(4*RL_SIZE)-24,d1
	move.w	#(64*21*1)+12,d2
	bsr		FillBoxBlit				; Items area fill

	lea		Shopkeep(a5),a0
	exg		a0,a3
	move.l	GAMESCREEN_Ptr(a5),a4
	movea.l	a4,a2
	bsr		CookieBlitToScreen
	exg		a0,a3

	bsr		ShopLoop

	move.l 	GAMESCREEN_BackPtr(a5),a0	; Restore gamescreen
	addq.l	#8,a0
	add.l	Shop+S_VertOffset(a5),a0
	move.l	GAMESCREEN_Ptr(a5),a1
	addq.l	#8,a1
	add.l	Shop+S_VertOffset(a5),a1
	moveq	#RL_SIZE-24,d1
	move.w	#(64*32*4)+12,d2
	bsr		CopyRestoreGamearea

	lea		Shopkeep(a5),a0
	bsr		CopyRestoreFromBobPosToScreen

	movem.l	(sp)+,d2/a2-a5
	rts

; In:   a3 = address to player structure
; In:	a6 = address to CUSTOM $dff000
EnterVerticalShop:
	movem.l	d2/a2-a4,-(sp)

	move.l	GAMESCREEN_Ptr(a5),a4

	lea		Player0(a5),a0
	cmpa.l	a0,a3
	bne.s	.leftOffset
	move.l	#34,Shop+S_HorizOffset(a5)
	lea		Shopkeep(a5),a0
	move.w	#272,A_X(a0)
	move.w	#272+32,A_X_Right(a0)
	move.w	#41,A_Y(a0)
	move.w	#41+25,A_Y_Bottom(a0)
	bra.s	.draw
.leftOffset
	move.l	#2,Shop+S_HorizOffset(a5)
	lea		Shopkeep(a5),a0
	move.w	#16,A_X(a0)
	move.w	#16+32,A_X_Right(a0)
	move.w	#41,A_Y(a0)
	move.w	#41+25,A_Y_Bottom(a0)
.draw
	move.l	GAMESCREEN_Ptr(a5),a0
	lea		RL_SIZE*60*4(a0),a0
	add.l	Shop+S_HorizOffset(a5),a0
	moveq	#SHOPITEM_VERTICALMODULO,d0
	move.w	#(64*136*4)+2,d1
	bsr		ClearBlitWords			; Clear GAMESCREEN for vert bat

	move.l	GAMESCREEN_Ptr(a5),a2	; Draw strings
	lea		RL_SIZE*67*4(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	bsr		PlotShopDealString

	bsr		GetRandomShopItem
	move.l	hItemFunction(a0),Shop+S_ItemAPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		RL_SIZE*SHOP_ITEMA_VERTTOP_Y*4(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	bsr		PlotShopVerticalItemText

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		RL_SIZE*(124+8)*4(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	bsr		PlotShopExitString

	bsr		GetRandomShopItem
	move.l	hItemFunction(a0),Shop+S_ItemBPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		RL_SIZE*SHOP_ITEMB_VERTTOP_Y*4(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	bsr		PlotShopVerticalItemText

	move.l	GAMESCREEN_Ptr(a5),a2	; Fill background
	lea		(RL_SIZE*60*4)+RL_SIZE+RL_SIZE+RL_SIZE(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*16*1)+2,d2
	bsr		FillBoxBlit				; DEAL?

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*77*4)+RL_SIZE+RL_SIZE(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*SHOPITEMS_VERTICALHEIGHT*1)+2,d2
	bsr		FillBoxBlit				; Items area fill

	lea		Shopkeep(a5),a0
	exg		a0,a3
	move.l	GAMESCREEN_Ptr(a5),a4
	movea.l	a4,a2
	bsr		CookieBlitToScreen
	exg		a0,a3

	bsr		ShopLoop

	move.l 	GAMESCREEN_BackPtr(a5),a0	; Restore gamescreen
	lea		RL_SIZE*60*4(a0),a0
	add.l	Shop+S_HorizOffset(a5),a0
	move.l	GAMESCREEN_Ptr(a5),a1
	lea		RL_SIZE*60*4(a1),a1
	add.l	Shop+S_HorizOffset(a5),a1
	moveq	#SHOPITEM_VERTICALMODULO,d1
	move.w	#(64*136*4)+2,d2
	bsr		CopyRestoreGamearea

	lea		Shopkeep(a5),a0
	bsr		CopyRestoreFromBobPosToScreen

	movem.l	(sp)+,d2/a2-a4

	rts



; In:   a3 = address to player structure
; In:	a6 = address to CUSTOM $dff000
ShopLoop:
	movem.l	d3/a2,-(sp)

.shop
	lea		Player0(a5),a0
	cmpa.l	a0,a3
	bne.s	.bat1

	tst.b	Player0Enabled(a5)
	bmi.s	.bat1

	lea		CUSTOM+JOY1DAT,a2
	jsr		agdJoyDetectMovement
	bsr		UpdateVerticalShopChoice

	bsr		CheckPlayer0Fire
	tst.b	d0
	bne.w	.anim
	beq.w	.exit

.bat1
	lea		Player1(a5),a0
	cmpa.l	a0,a3
	bne.s	.bat2

	tst.b	Player1Enabled(a5)		; What controls are used?
	beq.s	.joy0

	move.w	#PLAYER1_KEYUP,d0
	move.w	#PLAYER1_KEYDOWN,d1
	jsr		DetectUpDown
	bra.s	.updatePlayer1Shop
.joy0
	lea		CUSTOM+JOY0DAT,a2
	jsr		agdJoyDetectMovement
.updatePlayer1Shop
	bsr		UpdateVerticalShopChoice

	bsr		CheckPlayer1Fire
	tst.b	d0
	bne.s	.anim
	beq.w	.exit
.bat2
	lea		Player2(a5),a0
	cmpa.l	a0,a3
	bne.s	.bat3

	tst.b	Player2Enabled(a5)		; What controls are used?
	beq.s	.joy2

	move.w	#PLAYER2_KEYLEFT,d0
	move.w	#PLAYER2_KEYRIGHT,d1
	jsr		DetectLeftRight
	bra.s	.updatePlayer2Shop
.joy2	; In parallel port
	move.b	CIAA+ciaprb,d3			; Unlike Joy0/1 these bits need no decoding
.updatePlayer2Shop
	bsr		UpdateHorizontalShopChoice

	bsr		CheckPlayer2Fire
	tst.b	d0
	bne.s	.anim
	beq.s	.exit

.bat3
	tst.b	Player3Enabled(a5)		; What controls are used?
	beq.s	.joy3

	move.w	#PLAYER3_KEYLEFT,d0
	move.w	#PLAYER3_KEYRIGHT,d1
	jsr		DetectLeftRight
	bra.s	.updatePlayer3Shop
.joy3	; In parallel port
	move.b	CIAA+ciaprb,d3			; Unlike Joy0/1 these bits need no decoding
	lsr.b	#4,d3
.updatePlayer3Shop
	bsr		UpdateHorizontalShopChoice

	bsr		CheckPlayer3Fire
	tst.b	d0
	beq.s	.exit

.anim
	bsr		InShopAnimation

	bra.w	.shop

.exit
	movem.l	(sp)+,d3/a2
	rts

; In:	d3.b = directionBits for UP or DOWN
; In:	a6 = address to CUSTOM $dff000
UpdateVerticalShopChoice:
	cmp.b	Shop+S_PrevDirectionalBits(a5),d3
	beq.w	.fastExit

	movem.l	d2/a2,-(sp)

	move.l	GAMESCREEN_Ptr(a5),a0	; Clear bitplane
	lea		(RL_SIZE*77*4)+RL_SIZE+RL_SIZE+RL_SIZE(a0),a0
	add.l	Shop+S_HorizOffset(a5),a0
	move.w	#(4*RL_SIZE)-4,d0
	move.w	#(64*SHOPITEMS_VERTICALHEIGHT*1)+2,d1
	bsr		ClearBlitWords

	cmpi.b	#JOY_UP,d3				; Check direction
	bne.s	.checkDown

	move.l	Shop+S_ItemAPtr(a5),Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*77*4)+RL_SIZE+RL_SIZE+RL_SIZE(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*51*1)+2,d2
	bsr		FillBoxBlit

	bra.s	.setPreviousDirectionalBits
.checkDown
	cmpi.b	#JOY_DOWN,d3
	bne.s	.nothing

	move.l	Shop+S_ItemBPtr(a5),Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*(120+8+16)*4)+RL_SIZE+RL_SIZE+RL_SIZE(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*52*1)+2,d2
	bsr		FillBoxBlit

	bra.s	.setPreviousDirectionalBits
.nothing
	clr.l	Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*(120+8)*4)+RL_SIZE+RL_SIZE+RL_SIZE(a2),a2
	add.l	Shop+S_HorizOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*16*1)+2,d2
	bsr		FillBoxBlit

.setPreviousDirectionalBits
	move.b	d3,Shop+S_PrevDirectionalBits(a5)
	lea		SFX_SELECT_STRUCT,a0
	jsr		PlaySample

	movem.l	(sp)+,d2/a2
.fastExit
	rts

; In:	d3.b = directionBits for UP or DOWN
; In:	a6 = address to CUSTOM $dff000
UpdateHorizontalShopChoice:
	move.l	d7,-(sp)

	move.b	d3,d7					; Isolate the nibble
	and.b	#$0f,d7
	cmp.b	Shop+S_PrevDirectionalBits(a5),d7
	beq.w	.fastExit

	movem.l	d2/a2,-(sp)

	move.l	GAMESCREEN_Ptr(a5),a0	; Clear bitplane
	lea		(RL_SIZE*11*4)+RL_SIZE+RL_SIZE+RL_SIZE+8(a0),a0
	add.l	Shop+S_VertOffset(a5),a0
	move.w	#(4*RL_SIZE)-24,d0
	move.w	#(64*21*1)+12,d1
	bsr		ClearBlitWords

	btst.l	#JOY_LEFT_BIT,d7		; Check direction
	bne.s	.checkRight

	move.l	Shop+S_ItemAPtr(a5),Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*11*4)+RL_SIZE+RL_SIZE+RL_SIZE+8(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*21*1)+5,d2
	bsr		FillBoxBlit

	bra.s	.setPreviousDirectionalBits
.checkRight
	btst.l	#JOY_RIGHT_BIT,d7
	bne.s	.nothing

	move.l	Shop+S_ItemBPtr(a5),Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*11*4)+RL_SIZE+RL_SIZE+RL_SIZE+8+10+4(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	move.w	#(4*RL_SIZE)-10,d1
	move.w	#(64*21*1)+5,d2
	bsr		FillBoxBlit

	bra.s	.setPreviousDirectionalBits
.nothing
	clr.l	Shop+S_SelectedItemPtr(a5)

	move.l	GAMESCREEN_Ptr(a5),a2
	lea		(RL_SIZE*11*4)+RL_SIZE+RL_SIZE+RL_SIZE+8+10(a2),a2
	add.l	Shop+S_VertOffset(a5),a2
	move.w	#(4*RL_SIZE)-4,d1
	move.w	#(64*21*1)+2,d2
	bsr		FillBoxBlit

.setPreviousDirectionalBits
	move.b	d7,Shop+S_PrevDirectionalBits(a5)
	lea		SFX_SELECT_STRUCT,a0
	jsr		PlaySample

	movem.l	(sp)+,d2/a2
.fastExit
	move.l	(sp)+,d7
	rts

; In:	a2 = destination on screen
PlotShopDealString:
	movem.l	d5-d6,-(sp)

	lea		DEAL_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.w  #SHOPITEM_VERTICALMODULO,d5
	move.w  #SHOPITEM_VERTICALBLITSIZE,d6
	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6

	rts

; In:	a2 = destination on screen
PlotShopExitString:
	movem.l	d5-d6,-(sp)

	lea		EXIT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	move.w  #SHOPITEM_VERTICALMODULO,d5
	move.w  #SHOPITEM_VERTICALBLITSIZE,d6
	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6

	rts

; In:	a0 = adress to shop item
; In:	a2 = destination on screen
PlotShopVerticalItemText:
	movem.l	a2/a4/d5-d6,-(sp)

	move.l	a0,a4

	move.w  #SHOPITEM_VERTICALMODULO,d5
	move.w  #SHOPITEM_VERTICALBLITSIZE,d6

	lea		(hItemDescription0,a4),a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	bsr		DrawStringBuffer

	lea		SHOP_TEXTHEIGHT(a2),a2

	lea		(hItemDescription1,a4),a0
	tst.b	(a0)
	beq.s	.itemValue0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	bsr		DrawStringBuffer

	lea		SHOP_TEXTHEIGHT(a2),a2

	lea		(hItemDescription2,a4),a0
	tst.b	(a0)
	beq.s	.itemValue0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	bsr		DrawStringBuffer

	lea		SHOP_TEXTHEIGHT(a2),a2

	; lea     (hItemDescription3,a4),a0
	; tst.b	(a0)
	; beq.s	.itemValue0
	; lea     StringBuffer,a1
	; COPYSTR a0,a1
	; bsr     DrawStringBuffer

.itemValue0
	lea		SHOP_TEXTHEIGHT(a2),a2

	lea		(hItemValue0,a4),a0
	move.l	(a0),d0

	lea		StringBuffer,a1
	SIGNDSTR	a0,a1
	bsr		DrawStringBuffer
; itemValue1
	lea		SHOP_TEXTHEIGHT(a2),a2

	lea		(hItemValue1,a4),a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	bsr		DrawStringBuffer

	movem.l	(sp)+,a2/a4/d5-d6
	rts

; In:	a0 = adress to shop item
; In:	a2 = destination on screen
PlotShopHorizontalItemText:
	movem.l	a2/a4/d5-d6,-(sp)

	move.l	a0,a4

	move.w  #SHOPITEM_HORIZONTALMODULO,d5
	move.w  #SHOPITEM_HORIZONTALBLITSIZE,d6

	lea		(hItemDescription0,a4),a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1
	lea		(hItemDescription1,a4),a0
	tst.b	(a0)
	beq.s	.plotDescription
	move.b	#" ",-1(a1)
	COPYSTR	a0,a1

	bsr		DrawStringBuffer

	lea		(hItemDescription2,a4),a0
	tst.b	(a0)
	beq.s	.plotDescription

	lea		SHOP_TEXTHEIGHT(a2),a2
	COPYSTR	a0,a1

	; lea     (hItemDescription3,a4),a0
	; COPYSTR a0,a1

	bsr		DrawStringBuffer

.plotDescription
	lea		SHOP_TEXTHEIGHT(a2),a2

	lea		(hItemValue0,a4),a0
	move.l	(a0),d0

	lea		StringBuffer,a1
	SIGNDSTR	a0,a1
	move.b	#" ",-1(a1)
	lea		(hItemValue1,a4),a0
	COPYSTR	a0,a1

	bsr		DrawStringBuffer

	movem.l	(sp)+,a2/a4/d5-d6
	rts


; Always possible to shop
; Out:	d0.b = $FF when false, 0 when true
CanAlways:
	moveq	#0,d0
	rts

; Sad face :-(
ShopNothing:
	rts

; In:	a0 = adress to player
ShopExtraPointsSmall:
	move.l	a2,-(sp)

	lea		ItemExtraPointsSmall,a2
	move.l	hItemValue0(a2),d0
	add.l	d0,P_Score(a0)			; Update score

	move.l	(sp)+,a2
	rts
; In:	a0 = adress to player
ShopExtraPointsBig:
	move.l	a2,-(sp)

	lea		ItemExtraPointsBig,a2
	move.l	hItemValue0(a2),d0
	add.l	d0,P_Score(a0)			; Update score

	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
; Out:	d0.b = $FF when false, 0 when true
CanShopExtraBall:
	move.l	a2,-(sp)

	lea		ItemExtraBall,a2
	move.l	hItemValue0(a2),d1
	neg.l	d1

	cmp.l	P_Score(a0),d1
	bhi.s	.tooExpensive
	moveq	#0,d0
	bra.s	.exit
.tooExpensive
	moveq	#-1,d0
.exit
	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
; In:	a6 = address to CUSTOM $dff000
ShopExtraBall:
	move.l	a2,-(sp)

	lea		ItemExtraBall,a2
	move.l	hItemValue0(a2),d0
	add.l	d0,P_Score(a0)			; Update score (subtraction) - add a negative value
	addq.b	#1,BallsLeft(a5)
	bsr		DrawAvailableBalls

	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
; In:	a4 = shop item
; Out:	d0.b = $FF when false, 0 when true
CanShopStealFromPlayer0:
	move.l	a2,-(sp)

	lea		Player0(a5),a1
	cmpa.l	a0,a1
	beq.s	.notPossible

	move.l	(a4),a2
	move.l	hItemValue0(a2),d0
	cmp.l	P_Score(a1),d0
	bhs.s	.notPossible

	moveq	#0,d0
	bra.s	.exit
.notPossible
	moveq	#-1,d0
.exit
	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
ShopStealFromPlayer0:
	lea		ItemStealFromPlayer0,a1
	move.l	hItemValue0(a1),d0		; How much?

	sub.l	d0,Player0+P_Score(a5)	; Take score
	add.l	d0,P_Score(a0)			; Give score
	clr.l	DirtyPlayer0Score(a5)	; Set all to dirty
	rts

; In:	a0 = adress to player
; In:	a4 = shop item
; Out:	d0.b = $FF when false, 0 when true
CanShopStealFromPlayer1:
	move.l	a2,-(sp)

	lea		Player1(a5),a1
	cmpa.l	a0,a1
	beq.s	.notPossible

	move.l	(a4),a2
	move.l	hItemValue0(a2),d0
	cmp.l	P_Score(a1),d0
	bhs.s	.notPossible

	moveq	#0,d0
	bra.s	.exit
.notPossible
	moveq	#-1,d0
.exit
	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
ShopStealFromPlayer1:
	lea		ItemStealFromPlayer1,a1
	move.l	hItemValue0(a1),d0		; How much?

	sub.l	d0,Player1+P_Score(a5)	; Take score
	add.l	d0,P_Score(a0)			; Give score
	clr.l	DirtyPlayer0Score(a5)	; Set all to dirty
	rts

; In:	a0 = adress to player
; In:	a4 = shop item
; Out:	d0.b = $FF when false, 0 when true
CanShopStealFromPlayer2:
	move.l	a2,-(sp)

	lea		Player2(a5),a1
	cmpa.l	a0,a1
	beq.s	.notPossible

	move.l	(a4),a2
	move.l	hItemValue0(a2),d0
	cmp.l	P_Score(a1),d0
	bhs.s	.notPossible

	moveq	#0,d0
	bra.s	.exit
.notPossible
	moveq	#-1,d0
.exit
	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
ShopStealFromPlayer2:
	lea		ItemStealFromPlayer2,a1
	move.l	hItemValue0(a1),d0		; How much?

	sub.l	d0,Player2+P_Score(a5)	; Take score
	add.l	d0,P_Score(a0)			; Give score
	clr.l	DirtyPlayer0Score(a5)	; Set all to dirty
	rts

; In:	a0 = adress to player
; In:	a4 = shop item
; Out:	d0.b = $FF when false, 0 when true
CanShopStealFromPlayer3:
	move.l	a2,-(sp)

	lea		Player3(a5),a1
	cmpa.l	a0,a1
	beq.s	.notPossible

	move.l	(a4),a2
	move.l	hItemValue0(a2),d0
	cmp.l	P_Score(a1),d0
	bhs.s	.notPossible

	moveq	#0,d0
	bra.s	.exit
.notPossible
	moveq	#-1,d0
.exit
	move.l	(sp)+,a2
	rts

; In:	a0 = adress to player
ShopStealFromPlayer3:
	lea		ItemStealFromPlayer3,a1
	move.l	hItemValue0(a1),d0		; How much?

	sub.l	d0,Player3+P_Score(a5)	; Take score
	add.l	d0,P_Score(a0)			; Give score
	clr.l	DirtyPlayer0Score(a5)	; Set all to dirty
	rts

; Pick a random item from the shop pool
; Out:	a0: adress to random shop item
GetRandomShopItem:
	lea		ShopPool,a0

	moveq	#0,d0
	jsr		RndB
	and.w	#$000f,d0
.loopitem
	tst.l	(a0)+
	beq.s	.startOver
	bne.s	.next
.startOver
	lea		ShopPool,a0
.next
	dbf		d0,.loopitem

	tst.l	(a0)
	bne.s	.getItem
	subq.l	#4,a0
.getItem
	move.l	(a0),a0

	rts

; In:	a6 = address to CUSTOM $dff000
InShopAnimation:
	movem.l	a2-a4,-(sp)

	WAITBOVP	d0

	cmp.b	#50,FrameTick(a5)
	bne		.tick
	clr.b	FrameTick(a5)
	bsr		ToggleSeparator
.tick
	addq.b	#1,FrameTick(a5)


	lea		Shop(a5),a0
	bsr		CopyRestoreFromBobPosToScreen
	
	lea		Shop(a5),a3
	move.l	GAMESCREEN_Ptr(a5),a4
	movea.l	a4,a2
	bsr		BobAnim

	tst.l	DirtyRowBits(a5)		; Keep processing dirty rows too
	beq		.nextBrickAnim
	bsr		ProcessDirtyRowQueue
.nextBrickAnim

	movem.l	(sp)+,a2-a4
	rts