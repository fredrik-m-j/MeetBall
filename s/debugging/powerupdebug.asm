DebugCheckAddPowerup:
	tst.b	KeyArray+KEY_I
	beq		.g
	clr.b	KeyArray+KEY_I
	bsr		PwrStartInsanoballz
.g
	tst.b	KeyArray+KEY_G
	beq		.p
	clr.b	KeyArray+KEY_G
	bsr		DebugGlueBats
.p
	tst.b	KeyArray+KEY_P
	beq		.m
	clr.b	KeyArray+KEY_P
	bsr		PwrDebugGun
.m
	tst.b	KeyArray+KEY_M
	beq		.b
	clr.b	KeyArray+KEY_M
	bsr		PwrDebugMultiball
.b
	tst.b	KeyArray+KEY_B
	beq		.e
	clr.b	KeyArray+KEY_B
	lea		Player0(a5),a1
	bsr		PwrStartBreachball
.e
	tst.b	KeyArray+KEY_E
	beq		.i
	clr.b	KeyArray+KEY_E
	lea		Player0(a5),a1
	bsr		PwrStartWideBat
.i
	tst.b	KeyArray+KEY_I
	beq		.exit
	clr.b	KeyArray+KEY_I
	bsr		PwrStartInsanoballz
.exit
	rts

DebugGlueBats:
	tst.b	Player0Enabled(a5)
	bmi		.p1
	lea		Player0(a5),a1
	bsr		PwrStartGluebat
.p1
	tst.b	Player1Enabled(a5)
	bmi		.p2
	lea		Player1(a5),a1
	bsr		PwrStartGluebat
.p2
	tst.b	Player2Enabled(a5)
	bmi		.p3
	lea		Player2(a5),a1
	bsr		PwrStartGluebat
.p3
	tst.b	Player3Enabled(a5)
	bmi		.exit
	lea		Player3(a5),a1
	bsr		PwrStartGluebat
.exit
	rts

PwrDebugGun:
	tst.b	Player0Enabled(a5)
	bmi		.p1
	lea		Player0(a5),a1
	bsr		PwrGun
.p1
	tst.b	Player1Enabled(a5)
	bmi		.p2
	lea		Player1(a5),a1
	bsr		PwrGun
.p2
	tst.b	Player2Enabled(a5)
	bmi		.p3
	lea		Player2(a5),a1
	bsr		PwrGun
.p3
	tst.b	Player3Enabled(a5)
	bmi		.exit
	lea		Player3(a5),a1
	bsr		PwrGun
.exit
	rts

PwrDebugMultiball:
	lea		Player0(a5),a1
	bsr		PwrStartMultiball
	rts