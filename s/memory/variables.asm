	RSRESET	0
; ------------------ Copper pointers ------------------ 
; Adresses into copperlist where spritepointers are set
Copper_SPR0PTL  				rs.l    1               
Copper_SPR0PTH  				rs.l    1
Copper_SPR1PTL  				rs.l    1
Copper_SPR1PTH  				rs.l    1
Copper_SPR2PTL  				rs.l    1
Copper_SPR2PTH  				rs.l    1
Copper_SPR3PTL  				rs.l    1
Copper_SPR3PTH  				rs.l    1
Copper_SPR4PTL  				rs.l    1
Copper_SPR4PTH  				rs.l    1
Copper_SPR5PTL  				rs.l    1
Copper_SPR5PTH  				rs.l    1
Copper_SPR6PTL  				rs.l    1
Copper_SPR6PTH  				rs.l    1
Copper_SPR7PTL  				rs.l    1
Copper_SPR7PTH  				rs.l    1

CopperGameEndPtr				rs.l	1	; Points to AFTER initial boilerplate copper setup
CopperMiscEndPtr				rs.l	1	; -"-

; ------------------ Counters & gamestate ------------------ 
GameTick	           			rs.b    1	; Used to avoid soft-locking, reset on bat-collision.
BoreTick						rs.b	1

Game_VblCount					rs.b	1
FrameTick						rs.b    1	; Syncs to PAL 50 Hz ; TODO: Count downwards instead
GameState						rs.b	1		
UserIntentState 				rs.b 	1
ChillCount						rs.b	1
ChillTick						rs.b	1

; ------------------ Audio ------------------ 
MusicOn		    				rs.w	1
MusicOldFilter	     			rs.b    1 	; 0 = enabled. 1 = disabled
EnableSfx	      				rs.b    1	; -1 = disabled. 0 = enabled

; ------------------ Players ------------------ 
Player0Enabled					rs.b	1
Player1Enabled					rs.b	1
Player2Enabled					rs.b	1
Player3Enabled					rs.b	1
PlayersEnabledCopy				rs.l	1

DirtyPlayer0Score				rs.b	1
DirtyPlayer1Score				rs.b	1
DirtyPlayer2Score				rs.b	1
DirtyPlayer3Score				rs.b	1

; Pointers to chip mem source gfx
Bat0BobPtr						rs.l	1
Bat0BobMaskPtr					rs.l	1
Bat1BobPtr						rs.l	1
Bat1BobMaskPtr					rs.l	1
Bat2BobPtr						rs.l	1
Bat2BobMaskPtr					rs.l	1
Bat3BobPtr						rs.l	1
Bat3BobMaskPtr					rs.l	1

BallOwnerCopy					rs.l	1

Player0AfterHitCount			rs.b	1
Player1AfterHitCount			rs.b	1
Player2AfterHitCount			rs.b	1
Player3AfterHitCount			rs.b	1
Player0AfterHitBall				rs.l	1
Player1AfterHitBall				rs.l	1
Player2AfterHitBall				rs.l	1
Player3AfterHitBall				rs.l	1

; These are used for clearing "spin lines"
SpinBat0X						rs.w	1
SpinBat0Y						rs.w	1
SpinBat0BallX					rs.w	1
SpinBat0BallY					rs.w	1
SpinBat1X						rs.w	1
SpinBat1Y						rs.w	1
SpinBat1BallX					rs.w	1
SpinBat1BallY					rs.w	1
SpinBat2X						rs.w	1
SpinBat2Y						rs.w	1
SpinBat2BallX					rs.w	1
SpinBat2BallY					rs.w	1
SpinBat3X						rs.w	1
SpinBat3Y						rs.w	1
SpinBat3BallX					rs.w	1
SpinBat3BallY					rs.w	1

Paused							rs.b	1
;--- DUMMY
Dummy3							rs.b	1	; EVEN
;--- DUMMY


; ------------------ Actors ---------------------------
; Characters
Player0							rs.b	Playerstruct_Sizeof
Player1							rs.b	Playerstruct_Sizeof
Player2							rs.b	Playerstruct_Sizeof
Player3							rs.b	Playerstruct_Sizeof

EnemyStructs					rs.b	Ememystruct_SizeOf*ENEMIES_DEFAULTMAX

Shop							rs.b	Shopstruct_SizeOf
Shopkeep						rs.b	Shopkeepstruct_SizeOf
Shopkeep_MonGfx					rs.l	1
Shopkeep_AnderGfx				rs.l	1

; Projectiles
Ball0							rs.b	Ballstruct_Sizeof
Ball1							rs.b	Ballstruct_Sizeof
Ball2							rs.b	Ballstruct_Sizeof
Ball3							rs.b	Ballstruct_Sizeof
Ball4							rs.b	Ballstruct_Sizeof
Ball5							rs.b	Ballstruct_Sizeof
Ball6							rs.b	Ballstruct_Sizeof
Ball7							rs.b	Ballstruct_Sizeof

AllBullets						rs.l    BULLET_MAXSLOTS
Bulletstructs					rs.b	Bulletstruct_Sizeof*BULLET_MAXSLOTS

; Items
GenericBall						rs.b	Ballitemstruct_Sizeof
Powerup							rs.b	Powerupstruct_Sizeof


; ------------------ Ball variables ------------------
CollisionRetry					rs.b	1
BallsMovingFlag					rs.b	1
BallsLeft						rs.b    1
BallspeedTick					rs.b	1

BallspeedBase					rs.l    1
BallspeedFrameCount				rs.b	1	; Increase speed every frame/x times
BallspeedFrameCountCopy			rs.b	1
BallSpeedx1						rs.l	1	; 16:16
BallSpeedx2						rs.l	1
BallSpeedx3						rs.l	1

; ------------------ Enemies ------------------
ENEMY_SpawnCount				rs.b	1
;--- DUMMY
Dummy							rs.b	1	; EVEN
;--- DUMMY

ENEMY_Count						rs.w	1
ENEMY_MaxSlots					rs.w	1

ENEMY_StackPtr					rs.l	1
ENEMY_Stack						rs.l	ENEMIES_DEFAULTMAX

ENEMY_1Mask						rs.l	1
ENEMY_1SpawnMask				rs.l	1
ENEMY_1AnimMap					rs.b 	BobAnimStruct_SizeOf*4
Enemy_1SpawnAnimMap				rs.b	BobAnimStruct_SizeOf*4

ENEMY_SuckSpawnAnimMap			rs.b 	BobAnimStruct_SizeOf
ENEMY_SuckOffGfx				rs.l	1
ENEMY_SuckOnGfx					rs.l	1
ENEMY_SuckMask					rs.l	1
ENEMY_SuckSpawnMask				rs.l	1

ExplosionAnimMap				rs.b	BobAnimStruct_SizeOf*ENEMY_EXPLOSIONCOUNT

; ------------------ Screens ------------------ 
GAMESCREEN_Ptr					rs.l	1
GAMESCREEN_BackPtr				rs.l	1
GAMESCREEN_PristinePtr			rs.l	1

FadePhase						rs.b	1
FadeCount						rs.b	1

; Title
TitleBufferPtr					rs.l	1
TitleBackbufferPtr				rs.l	1
LogoCopperEffectPtr				rs.l	1
TitleFrameRoutinePtr			rs.l	1
ScrollerAnimPtr					rs.l    1

MenuRasterOffset				rs.b	1
StayOnTitle						rs.b	1

; Highscore
EditHiScore						rs.b    1	; Flag indicating edit mode
DirtyInitials					rs.b    1	; Flag indicating need for re-draw

CursorPlayer0Y					rs.b    1	; Cursor Y offset from SCREEN top
CursorPlayer1Y					rs.b    1
CursorPlayer2Y					rs.b    1
CursorPlayer3Y					rs.b    1

CursorPlayer0Pos	       		rs.b    1	; Cursor X pos offset (0..3)
CursorPlayer1Pos	       		rs.b    1
CursorPlayer2Pos	       		rs.b    1
CursorPlayer3Pos	       		rs.b    1

HiScorePlayer0Fire      		rs.b    1
HiScorePlayer1Fire      		rs.b    1
HiScorePlayer2Fire      		rs.b    1
HiScorePlayer3Fire      		rs.b    1

; ------------------ Level ------------------ 
LevelPtr						rs.l    1
LevelCount						rs.w	1

; ------------------ Clock ------------------ 
ClockDigitBasePtr				rs.l	1		; Contains base address to digits
ClockSeparatorLitPtr			rs.l	1		; Contains addresses to ":"
ClockSeparatorUnlitPtr			rs.l	1		; Contains addresses to ":"
ClockSeparatorCurrent			rs.l	1

; ------------------ Bricks ------------------ 
BricksLeft						rs.w	1

AllBricksPtr					rs.l	1
RandomBrickStructs				rs.b	BricksStruct_SizeOf*MAX_RANDOMBRICKS

DirtyRowBits					rs.l	1	; Each bit flags a GAMEAREA row for redraw
DirtyRowBitsOnCompletion 		rs.l	1	; New value for DirtyRowBits when GAMEAREA row is completely processed

TargetRowCopperPtr				rs.l	1	; Updates are done in temp - this is where changes should go once generated
AllowUglyUpdate					rs.b	1	; Allow copperglitch
;--- DUMMY
Dummy2							rs.b	1	; EVEN
;--- DUMMY

; On certainty of frame overrun when updating brick COLOR00-words, these carry bare essentials to resume updates.
AbandonedRowCopperPtr			rs.l	1
AbandonedNextRasterline			rs.w	1
AbandonedGameareaRowPtr			rs.l	1
AbandonedGameareaRow			rs.b	1

IsDroppingBricks				rs.b	1

BrickDropPtr	           		rs.l    1
BrickDropMinutes    	   		rs.b    1
BrickDropSeconds	       		rs.b    1

AnimBricksCount					rs.b	1
NextRandomBrickCode				rs.b	1

AddBrickQueuePtr				rs.l	1	; NOTE: When bricks in queue -> points to adress +1
AddTileQueuePtr					rs.l	1	; NOTE: When tiles in queue -> points to adress +1
RemoveTileQueuePtr				rs.l	1	; NOTE: When tiles in queue -> points to adress +1

RandomColor						rs.l	1
BrickMaskPtr					rs.l	1

; ------------------ Powerups ------------------ 
WideningBat						rs.l	1	; Adress to bat getting wider
WideningRoutine 				rs.l	1
WideBatCounter	 				rs.b	1
InsanoState						rs.b	1
InsanoTick						rs.b	1
InsanoDrops						rs.b    1

PwrExtraPointsValue				rs.l	1

PowerupFrameCount				rs.b	1
; Bullets
BulletCount	            		rs.b    1

; ------------------ Shop ------------------ 
IsShopOpenForBusiness			rs.b	1
ShopPreviousDirectionalBits		rs.b	1
ShopCustomerBall				rs.l	1	; The ball that hit the shop

ShopHorizontalOffset			rs.l	1
ShopVerticalOffset				rs.l	1

; Contains item functions (adress to item routine)
ShopItemA						rs.l	1
ShopItemB						rs.l	1
ShopSelectedItem				rs.l	1

ShopTopLeftPosPtr				rs.l	1

; ------------------ Highscore ------------------ 
SortedNewHiScoreEntriesPtr		rs.b	HiscoreEntryStruct_SizeOf*4

; ------------------ Graphics & music poiters ------------------ 
LogoBitmapbasePtr				rs.l	1
LogoPtr							rs.l	1 ; Shares palette

Bitmap2IffPtr					rs.l	1
Bitmap2PalettePtr				rs.l	1
Bitmap2DataPtr					rs.l	1
Bitmap3IffPtr					rs.l	1 ; Shares palette with BITMAP2
Bitmap3DataPtr					rs.l	1
Bitmap4IffPtr					rs.l	1 ; Shares palette with BITMAP2
Bitmap4DataPtr					rs.l	1

BobsDataPtr						rs.l	1
BobsIffPtr						rs.l	1
BobsBitmapbasePtr				rs.l	1

Mod1Ptr							rs.l	1
Mod2Ptr							rs.l	1

; ------------------ System ------------------ 
BaseVBR	                		rs.l	1
_OLDCOPPER1		        		rs.l	1
_OLDCOPPER2		        		rs.l	1
_OLDLEVEL2INTERRUPT 	   		rs.l    1
_OLDLEVEL3INTERRUPT	    		rs.l    1

Variables_SizeOf	   			rs.w    0