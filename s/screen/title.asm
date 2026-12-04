	include 's/utilities/scroller.asm'

InitTitlescreen:
	move.l 	#TitleRunningFrame,TitleFrameRoutinePtr(a5)
	move.b	#10,MenuRasterOffset(a5)
	move.l	#ScrollerAnimTable,ScrollerAnimPtr(a5)

	; Draw Titlescreen
	move.l	GAMESCREEN_Ptr(a5),TitleBufferPtr(a5)
	move.l	GAMESCREEN_BackPtr(a5),TitleBackbufferPtr(a5)

	bsr		ClearGamescreen
	bsr		ClearBackscreen

	move.l	TitleBufferPtr(a5),a1
	bsr		DrawTitlescreenLogo
	move.l	TitleBackbufferPtr(a5),a1
	bsr		DrawTitlescreenLogo

	move.l	TitleBufferPtr(a5),a1
	bsr		DrawTitlescreenButtons
	move.l	TitleBackbufferPtr(a5),a1
	bsr		DrawTitlescreenButtons

	move.l	TitleBufferPtr(a5),a0
	bsr		DrawTitlescreenCredits
	move.l	TitleBackbufferPtr(a5),a0
	bsr		DrawTitlescreenCredits

	move.l	TitleBufferPtr(a5),a2
	bsr		DrawTitlescreenVersion
	move.l	TitleBackbufferPtr(a5),a2
	bsr		DrawTitlescreenVersion

	bsr		AppendTitleCopper
	lea		Copper_MISC,a1
	jsr		LoadCopper

	rts

; Doesn't run from VBL
ShowTitlescreen:
	bsr		InitTitlescreen

	clr.b	Game_VblCount(a5)
	clr.b	FrameTick(a5)
	move.b	#12,ChillCount(a5)		; Seconds

	move.b	#USERINTENT_CHILL,UserIntentState(a5)

.titleFrame:
	cmpi.b	#1,Game_VblCount(a5)
	blt		.titleFrame				; Wait for VBL
	bhi		.frameOverrun

	move.l	TitleBufferPtr(a5),d1	; Swap screenbuffers
	move.l	TitleBackbufferPtr(a5),TitleBufferPtr(a5)
	move.l	d1,TitleBackbufferPtr(a5)

	move.l	CopperMiscEndPtr(a5),a0
	lea		-(2*4*4)(a0),a0			; 2*4 longword instructions * 4 bitplanes

	move.l	d7,-(sp)
	BUFRSWAP	a0,d1,d0,d7
	move.l	(sp)+,d7

	move.l	TitleFrameRoutinePtr(a5),a0
	jsr		(a0)

	cmp.b	#USERINTENT_PLAY,UserIntentState(a5)
	bne		.next
	tst.b	FadeCount(a5)
	bls		.exitScreen
.next
	cmp.b	#USERINTENT_QUIT_CONFIRMED,UserIntentState(a5)
	beq		.exitScreen
	cmp.b	#USERINTENT_CREDITS,UserIntentState(a5)
	beq		.exitScreen
	tst.b	ChillCount(a5)			; Next chill screen?
	beq		.fade
	bpl		.frameDone
	bmi		.exitScreen
.fade
	move.l	#TitleToChillFrame,TitleFrameRoutinePtr(a5)

.frameDone
	clr.b	Game_VblCount(a5)
	IFD		RASTERMONITOR
	move.w	#$000,$dff180
	ENDIF
	bra		.titleFrame

.frameOverrun
	clr.b	Game_VblCount(a5)		; Clear it to wait for next VBL interrupt
	IFD		ENABLE_RASTERMONITOR
	move.w	$f00,COLOR00(a6)
	ENDIF
	bra		.titleFrame

.exitScreen
	rts

; The regular tile frame.
TitleRunningFrame:
	move.l	a2,-(sp)

	cmp.b	#USERINTENT_QUIT,UserIntentState(a5)
	beq		.confirmExitCheck

	subq.b	#1,MenuRasterOffset(a5)
	bne		.frameTick
	move.b	#10,MenuRasterOffset(a5)
.frameTick
	addq.b	#1,FrameTick(a5)
	cmpi.b	#50,FrameTick(a5)
	bne		.title

	clr.b	FrameTick(a5)
	addq.b	#1,ChillTick(a5)

	bsr		TitleToggleFireToStart

	subq.b	#1,ChillCount(a5)
	beq		.exit

.title
	tst.b	KeyArray+KEY_ESCAPE		; Exit game?
	beq		.checkCredits
	bne		.confirmExit
.checkCredits
	tst.b	KeyArray+KEY_F8
	beq		.continue
	clr.b	KeyArray+KEY_F8			; Clear KeyDown

	bsr		SetupTitleAnimFade
	move.l	#TitleToCreditsFrame,TitleFrameRoutinePtr(a5)

.continue
	IFD		ENABLE_RASTERMONITOR
	move.w	#$f00,$dff180
	ENDIF
	bsr		DrawLinescroller
	bsr		UpdateMenuCopper
	bsr		CheckAllPossibleFirebuttons

	tst.b	d0
	bne		.fastExit

	bra		.controls

.confirmExit
	bsr		DrawLinescroller
	bsr		UpdateMenuCopper

	move.l	TitleBackbufferPtr(a5),a2
	bsr		DrawTitleConfirmExit
	move.l	TitleBufferPtr(a5),a2
	bsr		DrawTitleConfirmExit

	move.b	#USERINTENT_QUIT,UserIntentState(a5)
	
	bra		.fastExit
.confirmExitCheck
	bsr		DrawLinescroller
	bsr		UpdateMenuCopper

	tst.b	KeyArray+KEY_Y			; Quit game
	bne		.quitIntent
	tst.b	KeyArray+KEY_N
	bne		.stay
	beq		.fastExit

.stay
	move.l	TitleBackbufferPtr(a5),a0
	bsr		ClearTitlecreenControlsText
	move.l	TitleBufferPtr(a5),a0
	bsr		ClearTitlecreenControlsText

	move.b	#USERINTENT_CHILL,UserIntentState(a5)

	bra		.fastExit
.controls
	move.b	#USERINTENT_PLAY,UserIntentState(a5)

	bra		.exit
.quitIntent
	move.b	#USERINTENT_QUIT_CONFIRMED,UserIntentState(a5)
.exit
	bsr		SetupTitleAnimFade
	move.l	#TitleFadeoutFrame,TitleFrameRoutinePtr(a5)

.fastExit
	move.l	(sp)+,a2

	rts

TitleRestoreBitplanePtrs:
	move.l	GAMESCREEN_BackPtr(a5),d1	; Restore bitplane pointers
	move.l	CopperMiscEndPtr(a5),a0
	lea		-(2*4*4)(a0),a0			; 2*4 longword instructions * 4 bitplanes

	BUFRSWAP	a0,d1,d0,d7

	rts

; Fade to credits frame.
TitleToCreditsFrame:
	tst.b	FadeCount(a5)			; Fadeout done?
	bgt		.fadeStep

	bsr		TitleFadeoutComplete
	move.b	#USERINTENT_CREDITS,UserIntentState(a5)
	bra		.exit
.fadeStep
	bsr		TitleFadeoutFrame
.exit
	rts

TitleToChillFrame:
	tst.b	FadeCount(a5)			; Fadeout done?
	bgt		.fadeStep

	bsr		TitleFadeoutComplete
	st		ChillCount(a5)			; done-signal
	bra		.exit
.fadeStep
	bsr		TitleFadeoutFrame
.exit
	rts

SetupTitleAnimFade:
	lea		Copper_MISC,a0
	lea		hColor00(a0),a0

	move.b	#$f,FadeCount(a5)
	jsr		InitFadeOut16

	rts

TitleFadeoutComplete:
	bsr		TitleRestoreBitplanePtrs

	lea		Copper_MISC,a0
	lea		hColor00(a0),a0
	jsr		ResetFadePalette

	rts

; Fadeout frame.
TitleFadeoutFrame:
	tst.b	FadeCount(a5)			; Fadeout done?
	bgt		.fadeStep

	bra		.exit

.fadeStep
	subq.b	#1,MenuRasterOffset(a5)
	bne		.updateRasters
	move.b	#10,MenuRasterOffset(a5)
.updateRasters
	bsr		UpdateMenuCopper
	bsr		DrawLinescroller

	lea		Copper_MISC,a0
	lea		hColor00(a0),a0

	jsr		FadeOutStep16			; a0 = Starting fadestep from COLOR00

	subq.b	#1,FadeCount(a5)		; Faster fade
	bhi		.exit

	bsr		TitleFadeoutComplete
.exit
	rts

UpdateMenuCopper:
	move.l	LogoCopperEffectPtr(a5),a1

	tst.b	FadePhase(a5)
	bmi		.noFade

	moveq	#0,d1
	moveq	#$f,d7
	sub.b	FadePhase(a5),d7
	bra		.fade
.noFade
	moveq	#0,d7
.fade
	moveq	#0,d0
	moveq	#0,d4
	move.b	MenuRasterOffset(a5),d4
	lea		PowTable,a0
	move.b	(a0,d4.w),d1
.l
	cmp.b	#48,d0
	bhs		.exit

	addq.l	#4+2,a1

	move.w	d1,d3
	moveq	#0,d2

	lsr.b	#2,d3
	addq.b	#3,d3
	sub.b	d7,d3					; Apply fade
	bpl		.okFade
	moveq	#0,d3
.okFade
	move.b	d3,d2
	lsl.b	#4,d2
	or.b	d3,d2
	lsl.w	#4,d2
	or.b	d3,d2

	cmp.b	d1,d0
	beq		.line

	move.w	d2,(a1)+
	bra		.doneLine
.line
	sub.w	#$222,d2
	bpl		.goodLine
	moveq	#0,d2
.goodLine
	move.w	d2,(a1)+
	add.b	#10,d4

	cmp.b	#60,d4
	blo		.lookup
	bra		.doneLine
.lookup
	lea		PowTable,a0
	move.b	(a0,d4.w),d1			; Lookup in tile map

.doneLine
	addq.l	#4+2,a1

	moveq	#0,d2
	move.w	#$d,d3					; Reset color
	sub.b	d7,d3					; Apply fade
	bpl		.okReset
	moveq	#0,d3
.okReset
	move.b	d3,d2
	lsl.b	#4,d2
	or.b	d3,d2
	lsl.w	#4,d2
	or.b	d3,d2

	move.w	d2,(a1)+

	addq.b	#1,d0
	bra		.l
.exit
	rts

TitleToggleFireToStart:
	btst	#0,ChillTick(a5)
	bne		.off
	bsr		DrawBackscreenFireToStartText
	bra		.done
.off
	bsr		ClearBackscreenFireToStartText
.done
	rts

; Set up hw-sprites in copperlist - no attached sprites.
AppendTitleCopper:
	bsr		AppendDisarmedSprites
	move.l	a1,LogoCopperEffectPtr(a5)

	moveq	#47,d0					; Add WAITs for logo-effect
	move.l	#$9363fffe,d1
	move.l	#$93bbfffe,d2
	move.l	#$01000000,d3
.l
	move.l	d1,(a1)+
	move.l	#COLOR07<<16+$0fff,(a1)+
	move.l	d2,(a1)+
	move.l	#COLOR07<<16+$0ddd,(a1)+

	add.l	d3,d1
	add.l	d3,d2

	dbf		d0,.l


	move.l	#COPPERLIST_END,(a1)
	rts

; In:	a1 = Destination. Pointer to bitmap in CHIP memory.
DrawTitlescreenButtons:
	bsr		DrawEscButton

	lea		BTN_F8_SM,a0			; F8 small
	lea		RL_SIZE*(3+BTN_HEIGHT_SMALL)*4(a1),a1

	WAITBLIT

	move.l	#$09f00000,BLTCON0(a6)
	move.l 	#DEFAULT_MASK,BLTAFWM(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w	#0,BLTAMOD(a6)
	move.w	#RL_SIZE-2,BLTDMOD(a6)
	move.w 	#(64*BTN_HEIGHT_SMALL*4)+1,BLTSIZE(a6)

	rts

; In:	a0 = Destination. Pointer to bitmap in CHIP memory.
; In:	a6 = address to CUSTOM $dff000
DrawTitlescreenCredits:
	movem.l	d5-d6/a2,-(sp)

	lea		(RL_SIZE*4*(7+BTN_HEIGHT_SMALL))+2(a0),a0
	moveq	#RL_SIZE-10,d0
	move.w	#(64*8*4)+5,d1

	bsr		ClearBlitWords

	lea		CREDITS_STR,a2
	lea		StringBuffer,a1
	COPYSTR	a2,a1
	move.l	a0,a2
	move.l	d0,d5
	move.l	d1,d6
	bsr		DrawStringBuffer

	movem.l	(sp)+,d5-d6/a2
	rts

; In:	a2 = Destination. Pointer to bitmap in CHIP memory.
DrawTitlescreenVersion:
	lea		VERSION_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	add.l	#(RL_SIZE*248*4)+36,a2
	moveq	#RL_SIZE-4,d5
	move.w	#(64*8*4)+2,d6
	bsr		DrawStringBuffer
	rts

; In:	a1 = Destination. Pointer to bitmap in CHIP memory.
DrawTitlescreenLogo:
	move.l	LogoBitmapbasePtr(a5),a0
	lea		(RL_SIZE*58*4)+8(a1),a1

	WAITBLIT

	move.l	#$79f07000,BLTCON0(a6)	; Maxshift - incorrectly 2px to the left of center
	move.l 	#DEFAULT_MASK,BLTAFWM(a6)
	move.l	a0,BLTAPTH(a6)
	move.l	a1,BLTDPTH(a6)
	move.w	#0,BLTAMOD(a6)
	move.w	#RL_SIZE-22,BLTDMOD(a6)

	move.w 	#(64*94*4)+11,BLTSIZE(a6)
	rts

; In:	a2 = Destination. Pointer to bitmap in CHIP memory.
DrawTitleConfirmExit:
	lea		QUIT_STR,a0
	lea		StringBuffer,a1
	COPYSTR	a0,a1

	lea		(RL_SIZE*164*4)+16(a2),a2
	moveq	#RL_SIZE-10,d5
	move.w	#(64*8*4)+5,d6
	bsr		DrawStringBuffer
	rts

; In:	a0 = Destination. Pointer to bitmap in CHIP memory.
; In:	a6 = address to CUSTOM $dff000
ClearTitlecreenControlsText:
	lea		(RL_SIZE*164*4)+14(a0),a0
	moveq	#RL_SIZE-14,d0
	move.w	#(64*16*4)+7,d1

	bsr		ClearBlitWords
	rts