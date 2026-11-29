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
	beq		.exit
	clr.b	KeyArray+KEY_M
	lea		Bat0,a1
	bsr		PwrStartMultiball
.exit
	rts

DebugGlueBats:
	tst.b	Player0Enabled(a5)
	bmi		.p1
	lea		Bat0,a1
	bsr		PwrStartGluebat
.p1
	tst.b	Player1Enabled(a5)
	bmi		.p2
	lea		Bat1,a1
	bsr		PwrStartGluebat
.p2
	tst.b	Player2Enabled(a5)
	bmi		.p3
	lea		Bat2,a1
	bsr		PwrStartGluebat
.p3
	tst.b	Player3Enabled(a5)
	bmi		.exit
	lea		Bat3,a1
	bsr		PwrStartGluebat
.exit
	rts

; TODO: BUG Seems like every enabled player gets the powerup!
PwrDebugGun:
	tst.b	Player0Enabled(a5)
	bmi		.p1
	lea		Bat0,a1
	bsr		PwrGun
.p1
	tst.b	Player1Enabled(a5)
	bmi		.p2
	lea		Bat1,a1
	bsr		PwrGun
.p2
	tst.b	Player2Enabled(a5)
	bmi		.p3
	lea		Bat2,a1
	bsr		PwrGun
.p3
	tst.b	Player3Enabled(a5)
	bmi		.exit
	lea		Bat3,a1
	bsr		PwrGun
.exit
	rts