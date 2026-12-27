	SETSO	0
; Sprite structure offsets
hVStart							so.b	1
hHStart							so.b	1
hVStop							so.b	1
hControlBits					so.b	1
	
	SETSO	0
; AllBalls structure offsets
hAllBallsActive					so.l	1
hAllBallsBall0					so.l	1
hAllBallsBall1					so.l	1
hAllBallsBall2					so.l	1
hAllBallsBall3					so.l	1
hAllBallsBall4					so.l	1
hAllBallsBall5					so.l	1
hAllBallsBall6					so.l	1
hAllBallsBall7					so.l	1
AllBallsStruct_SizeOf			so.w	0

	SETSO	0
BobAnimGfx                  	so.l	1
BobAnimMask	            	   	so.l	1
BobAnimStruct_SizeOf        	so.w    0

	SETSO	0
HiscoreEntryScorePtr			so.l	1
HiscoreEntryRank				so.w	1	; Rank (zero-indexed). 10 = DUMMY out of bounds
HiscoreEntryInitialsPtr			so.l	1	; Adress to initials in HighScores struct
HiscoreEntryStruct_SizeOf		so.w	0

	SETSO	0
	so.w	1						; Brick code byte - word is used to simplify coding
	so.w	1						; Position in GAMEAREA - i.e. number of bytes from the start of GAMEAREA table
AllBricksStruct_SizeOf			so.w	0

	SETSO	0
BrickBit_Indestructable			so.b	1
BrickBit_NoCollision			so.b	1
	SETSO	0
BrickGfxPtr						so.l	1
BrickFlags						so.b	1	; Extra properties
BrickByteWidth					so.b	1
BrickPoints						so.l	1
BrickColorY0X0					so.l	16	; A bunch of longwords with COLOR00 changes
BricksStruct_SizeOf				so.w	0

	SETSO	0
	so.w	1						; Brick code byte - word is used to simplify coding
	so.w	1						; Position in GAMEAREA - i.e. number of bytes from the start of GAMEAREA table
AddBrickQueueStruct_SizeOf		so.w	0

	SETSO	0
	so.b	1						; GAMEAREA row
	so.b	1						; Brick code byte
	so.w	1						; Position in GAMEAREA - i.e. number of bytes from the start of GAMEAREA table
AddTileQueueStruct_SizeOf		so.w	0

	SETSO	0
	so.w	1						; GAMEAREA row
	so.w	1						; Position in GAMEAREA - i.e. number of bytes from the start of GAMEAREA table
RemoveTileQueueStruct_SizeOf	so.w	0

	SETSO	0
	so.l	1						; BrickGfxPtr
AnimType						so.w	1
NextAnimPtr						so.l	1
AnimStruct_SizeOf				so.w	0

	SETSO	0
	so.l	1						; Address to animation struct
	so.w	1						; Brick X pos
	so.w	1						; Brick Y pos
	so.l	1						; GAMEAREA byte
AnimBricksStruct_SizeOf			so.w	0

	SETSO	0
hBlinkBrick						so.l	1	; Address
hBlinkBrickGameareaPtr			so.l	1	; Address into GAMEAREA where the brick is located
hBlinkBrickCopperPtr			so.l	1	; Address into copperlist where first copperinstruction is located
hBlinkBrickStruct				so.l	1	; Brickstruct with normal or half luminosity
hBlinkBrickGameareaRowstartPtr	so.l	1	; For adding to dirty queue
AllBlinkBricksStruct_SizeOf		so.w	0

	SETSO	0
	so.l	1						; Adress into copperlist
	so.l	1						; Bytecount: sum of bytes = 1 rasterline worth of copperinstructions
GameAreaRowCopper_SizeOf		so.w	0

	SETSO	0
	so.l	1						; Gfx data
	so.l	1						; Mask
ShopAnimMapStruct_SizeOf		so.w	0


; --- Actors ---
	SETSO	0
; Sprite metadata
Spr_Handle          	so.l    1	; Address to sprite control words.       
Spr_CopSpritePtr		so.l	1	; Address into copperlist
Spr_Col1				so.w	1
Spr_Col2				so.w	1
Spr_Col3				so.w	1
Sprstruct_Sizeof    	so.w    0

	SETSO	0
Bob_Gfx					so.l	1	; Address to chipmem
Bob_Mask				so.l	1	; Address to chipmem
Bob_Blitmasks			so.l	1
Bob_X_LeftOffset		so.w	1
Bob_X_RightOffset		so.w	1
Bob_Y_TopOffset			so.w	1
Bob_Y_BottomOffset		so.w	1
Bob_SrcModulo			so.w	1
Bob_DestModulo			so.w	1
Bob_Blitsize			so.w	1
Bobstruct_sizeof		so.w	0

	SETSO	0
A_Id					so.b	1
A_Type					so.b	1
A_Enabled				so.w	1
A_State					so.w	1
A_OwnerPtr				so.l	1	; Usually address to a bat
A_X						so.w	1	; 16:16, fraction in lower word.
A_X_fraction			so.w	1
A_X_Right				so.w	1	; 16:16
A_X_RightFraction		so.w	1
A_Y						so.w	1	; 16:16
A_Y_fraction			so.w	1
A_Y_Bottom				so.w	1	; 16:16
A_Y_BottomFraction		so.w	1
A_Width					so.w	1
A_Height   		       	so.w    1
; A_HBWidth				so.w	1
; A_HBHeight			so.w	1
; A_XOffset				so.w	1
; A_YOffset				so.w	1
; A_HB_X				so.w	1	; 16:16, fraction in lower word.
; A_HB_X_fraction		so.w	1
; A_HB_Y				so.w	1	; 16:16, fraction in lower word.
; A_HB_Y_fraction		so.w	1
; A_HB_XOffset			so.w	1
; A_HB_YOffset			so.w	1
; A_FlipSprXShift			so.w	1	; Amount of pixels to shift for correct X pos.
; A_FlipHBXShift			so.w	1	; -"-
A_X_Speed				so.l	1	; 16:16, fraction in lower word.
A_Y_Speed				so.l	1
A_X_CurrentSpeed 		so.w	1	; 16:16
A_X_CurrentSpeedFrac	so.w	1	
A_Y_CurrentSpeed 		so.w	1
A_Y_CurrentSpeedFrac	so.w	1

A_AnimMap				so.l	1
A_Index					so.b	1	; Offset into animation map. -1 = ANIMATION OFF
A_LastIndex				so.b	1
A_Radius				so.w	1	; Radius in pixels - could be .b
Actorstruct_sizeof		so.w	0

	SETSO	0
P_Actor					so.b	Actorstruct_sizeof
P_Bob					so.b	Bobstruct_sizeof
P_BatZonesPtr			so.l	1	; Pointer to LUT
P_Score					so.l	1
P_BatEffects			so.w	1
P_Batsize				so.w	1
P_BatGunCooldown		so.w	1
P_AccentCol1			so.w	1
P_AccentCol2			so.w	1
P_AccentCol3			so.w	1
Playerstruct_Sizeof		so.w	0

	SETSO	0
E_Actor					so.b	Actorstruct_sizeof
E_Bob					so.b	Bobstruct_sizeof
E_SpawnMask				so.l	1
E_Points				so.l	1	; Points awarded to player on kill
E_MoveIndex				so.b	1
E_MoveLastIndex			so.b	1
Ememystruct_SizeOf		so.w	0

	SETSO	0
S_Actor					so.b	Actorstruct_sizeof
S_Bob					so.b	Bobstruct_sizeof
S_PosLUTPtr				so.l	1	; Adress into LUT
S_HorizOffset			so.l	1
S_VertOffset			so.l	1
S_CustomerBall			so.l	1
S_ItemAPtr				so.l	1	; Adress to item routine
S_ItemBPtr				so.l	1	; --"--
S_SelectedItemPtr		so.l	1	; --"--
S_PrevDirectionalBits	so.b	1
S_Dummy					so.b	1
Shopstruct_SizeOf		so.w	0

	SETSO	0
SK_Actor				so.b	Actorstruct_sizeof
SK_Bob					so.b	Bobstruct_sizeof
Shopkeepstruct_SizeOf	so.w	0

	SETSO	0
; Ball
B_Actor					so.b	Actorstruct_sizeof
B_Spr					so.b	Sprstruct_Sizeof
B_Effects				so.w	1
B_LeavingBat			so.b	1
B_EVEN					so.b	1
;P_Fadestruct			so.b	Fadestruct_Sizeof
;LP_Moved					so.b	Tostruct_sizeof
Ballstruct_Sizeof		so.w    0

	SETSO	0
; Ball item
BI_Actor				so.b	Actorstruct_sizeof
BI_Bob					so.b	Bobstruct_sizeof
Ballitemstruct_Sizeof	so.w    0

	SETSO	0
; Powerup
Pow_Actor				so.b	Actorstruct_sizeof
Pow_Spr					so.b	Sprstruct_Sizeof
Pow_SpriteAnimMap		so.l	1
Pow_Index				so.b	1	; Offset into animation map. -1 = ANIMATION OFF
Pow_LastIndex			so.b	1	
Pow_RoutinePtr			so.l	1
Powerupstruct_Sizeof	so.w    0

	SETSO	0
Bullet_Actor			so.b	Actorstruct_sizeof
Bullet_Bob				so.b	Bobstruct_sizeof
Bulletstruct_Sizeof		so.w	0