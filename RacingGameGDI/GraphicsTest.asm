.386
.model flat, stdcall
option casemap:none
includelib kernel32.lib
includelib user32.lib
includelib gdi32.lib
includelib msimg32.lib
includelib winmm.lib ; Windows multimedia audio

PlaySoundA PROTO :DWORD,:DWORD,:DWORD
GetModuleHandleA PROTO :DWORD
ExitProcess PROTO :DWORD
RegisterClassA PROTO :DWORD
CreateWindowExA PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
DefWindowProcA PROTO :DWORD,:DWORD,:DWORD,:DWORD
ShowWindow PROTO :DWORD,:DWORD
UpdateWindow PROTO :DWORD
GetMessageA PROTO :DWORD,:DWORD,:DWORD,:DWORD
TranslateMessage PROTO :DWORD
DispatchMessageA PROTO :DWORD
PostQuitMessage PROTO :DWORD
BeginPaint PROTO :DWORD,:DWORD
EndPaint PROTO :DWORD,:DWORD
LoadImageA PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
MessageBoxA PROTO :DWORD,:DWORD,:DWORD,:DWORD
AdjustWindowRect PROTO :DWORD,:DWORD,:DWORD
LoadCursorA PROTO :DWORD,:DWORD
CreateCompatibleDC PROTO :DWORD
DeleteDC PROTO :DWORD
SelectObject PROTO :DWORD,:DWORD
DeleteObject PROTO :DWORD
BitBlt PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
TransparentBlt PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
SetTimer PROTO :DWORD,:DWORD,:DWORD,:DWORD
KillTimer PROTO :DWORD,:DWORD
InvalidateRect PROTO :DWORD,:DWORD,:DWORD
GetAsyncKeyState PROTO :DWORD
GetForegroundWindow PROTO
CreateCompatibleBitmap PROTO :DWORD,:DWORD,:DWORD
DestroyWindow PROTO :DWORD

GetTickCount PROTO
GetClientRect PROTO :DWORD,:DWORD
CreateSolidBrush PROTO :DWORD
FillRect PROTO :DWORD,:DWORD,:DWORD
CreateFontA PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
SetTextColor PROTO :DWORD,:DWORD
SetBkMode PROTO :DWORD,:DWORD
TextOutA PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD
lstrlenA PROTO :DWORD
StretchBlt PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
SetStretchBltMode PROTO :DWORD,:DWORD
PatBlt PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
CreateFileA PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
ReadFile PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD
WriteFile PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD
CloseHandle PROTO :DWORD
WndProc PROTO :DWORD,:DWORD,:DWORD,:DWORD
RenderScene PROTO :DWORD,:DWORD
DrawScrollingTrack PROTO :DWORD,:DWORD
DrawRaceMarkers PROTO :DWORD
PrintLine PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD
PrintNumber PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD
DrawSprite PROTO :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD
HandleInput PROTO :DWORD,:DWORD

; Original Irvine color identifiers used only by retained logic.
green EQU 2
brown EQU 6
lightBlue EQU 9
lightRed EQU 12
lightMagenta EQU 13
yellow EQU 14
lightCyan EQU 11
C_WHITE EQU 00EEECE8h
C_GOLD EQU 0058DBFFh
C_GREEN EQU 0080E8A0h
C_CYAN EQU 00F2D990h
C_RED EQU 007B77FFh
MENU_STATE EQU 0
HELP_STATE EQU 1
NAME_STATE EQU 2
COUNT_STATE EQU 3
RACE_STATE EQU 4
PAUSE_STATE EQU 5
RESULT_STATE EQU 6
ASSET_COUNT EQU 10
LAP_LENGTH EQU 120
WORLD_START EQU 21
TILE_HEIGHT EQU 540
MAX_OBSTACLES EQU 18
SFX_PLAY_FLAGS EQU 00020003h ; SND_FILENAME | SND_ASYNC | SND_NODEFAULT

.data



environmentColor DWORD green

score DWORD 0

xPos BYTE 40
yPos DWORD 21


inputChar BYTE ?

boundaryHits DWORD 0
totalPenalties DWORD 0

opponentFinished BYTE 4 DUP(0)

; Start screen variables
gameTitle BYTE "RACING CAR GAME",0

menuBorder BYTE "========================================",0

startOption BYTE "[1] Start Game",0
instructionsOption BYTE "[2] Instructions",0
quitOption BYTE "[3] Quit",0

selectOption BYTE "Select an option: ",0

highScoreText BYTE "Highest Score: ",0
highScore DWORD 0


; Instructions screen variables
instructionsTitle BYTE "GAME INSTRUCTIONS",0

controlsTitle BYTE "CONTROLS",0
control1 BYTE "A / D : Move Left / Right",0
control2 BYTE "W / S : Increase / Decrease Speed",0
control3 BYTE "P     : Pause / Resume",0
control4 BYTE "X     : Quit Race",0

scoringTitle BYTE "SCORING RULES",0
rule1 BYTE "Collect Coin       : +10 Points",0
rule2 BYTE "Complete Lap       : +50 Points",0
rule3 BYTE "Hit Opponent       : -15 Points",0
rule4 BYTE "Hit Obstacle       : -10 Points",0
rule5 BYTE "Hit Boundary       : -5 Points",0
rule6 BYTE "Position Bonus     : 200 / 150 / 100 / 50 / 0",0

objectsTitle BYTE "GAME OBJECTS",0
object1 BYTE "O : Coin",0
object2 BYTE "# : Obstacle",0
object3 BYTE "+ : Speed Booster",0

objective1 BYTE "Complete 3 laps ahead of the four opponents.",0
objective2 BYTE "Collect coins and avoid collisions.",0

backMsg BYTE "Press any key to return to the main menu.",0

; Player name screen variables
nameTitle BYTE "PLAYER REGISTRATION",0
namePrompt BYTE "Enter your name: ",0

playerName BYTE 50 DUP(0)
welcomeMsg BYTE "Welcome, ",0
continueMsg BYTE "Press any key to start the race.",0


; Track variables

trackWidth BYTE 44
leftBoundary BYTE 38
rightBoundary BYTE 81

trackTop BYTE 3
trackBottom BYTE 28

finishY BYTE 5
startY BYTE 26

currentLevel BYTE 1
currentLap DWORD 0

rowPos BYTE 0
colPos BYTE 0


; Car design variables

carWidth BYTE 5
carHeight BYTE 5

carFront BYTE "   ",0
carBody BYTE "   ",0

carErase BYTE "     ",0


; HUD variables

hudPlayer BYTE "PLAYER: ",0
hudLevel BYTE "LEVEL: ",0
hudLap BYTE "LAP: ",0
hudScore BYTE "SCORE: ",0

lapTotal BYTE "/3",0

hudClear BYTE 119 DUP(" "),0

; Countdown variables

countdown DWORD 3
goMsg BYTE "GO!",0
clearCountdown BYTE "     ",0


; Player speed variables

playerSpeed DWORD 5
moveCounter DWORD 0

minSpeed DWORD 2
maxSpeed DWORD 10


; Lap system variables

totalLaps DWORD 3
raceFinished BYTE 0




; Opponent car variables

opponentCount DWORD 4

opponentX BYTE 48,56,64,72
opponentY DWORD 21,21,21,21

opponentColors DWORD lightBlue,yellow,lightMagenta,lightCyan

opponentSpeed DWORD 3,3,4,3
opponentCounter DWORD 4 DUP(0)
opponentLap DWORD 4 DUP(0)
opponentScores DWORD 4 DUP(0)
opponentName1 BYTE "Opponent 1",0
opponentName2 BYTE "Opponent 2",0
opponentName3 BYTE "Opponent 3",0
opponentName4 BYTE "Opponent 4",0
opponentNames DWORD OFFSET opponentName1,OFFSET opponentName2,OFFSET opponentName3,OFFSET opponentName4
leaderboardScoreText BYTE "Score",0

; Car drawing variables

carColor DWORD lightRed
savedX BYTE ?
savedY DWORD ?


; Coin variables

objectUsed BYTE 43200 DUP(0) ; 360 world rows x 120 columns
coinCount DWORD 8

coinX BYTE 42 DUP(0)
coinY DWORD 42 DUP(0)
coinActive BYTE 42 DUP(0)

coinsCollected DWORD 0


; Obstacle variables

obstacleCount DWORD 3

obstacleX BYTE 18 DUP(0)
obstacleY DWORD 18 DUP(0)

obstacleHit BYTE 18 DUP(0)

obstacleHits DWORD 0


; Car collision variables

carCollisions DWORD 0

opponentHit BYTE 4 DUP(0)


; Temporary speed reduction

playerSlowTimer DWORD 0
slowDuration DWORD 2000
slowAmount DWORD 5
effectiveSpeed DWORD 0
lastTimerTick DWORD 0

; Opponent speed reduction variables

opponentSlowTimer DWORD 4 DUP(0)

opponentObstacleHit BYTE 72 DUP(0)

; Speed booster variables

boosterCount DWORD 2

boosterX BYTE 6 DUP(0)
boosterY DWORD 6 DUP(0)
boosterActive BYTE 6 DUP(0)

playerBoostTimer DWORD 0
opponentBoostTimer DWORD 4 DUP(0)

boostDuration DWORD 3000
boostAmount DWORD 2

boostersCollected DWORD 0


; Race ranking variables

finishedCount DWORD 0

finishOrder BYTE 5 DUP(0)

playerRank DWORD 0

positionBonus DWORD 0

bonusTable DWORD 200,150,100,50,0

rankText BYTE "Your Position: ",0
bonusText BYTE "Position Bonus: ",0

; Pause screen variables

pauseQuit BYTE 0
pauseTitle BYTE "GAME PAUSED",0
resumeText BYTE "P: Resume / X: Quit",0



; Opponent lane changing variables

laneChangeChance DWORD 5
newOpponentX BYTE 0
newOpponentY DWORD 0

; Result screen variables

resultTitle BYTE "FINAL RACE RESULTS",0

leaderboardTitle BYTE "LEADERBOARD",0
statisticsTitle BYTE "RACE STATISTICS",0

resultName BYTE "Player: ",0
resultLevel BYTE "Level: ",0

opponentText BYTE "Opponent ",0
rankSeparator BYTE ". ",0

coinsText BYTE "Coins Collected: ",0
obstacleHitsText BYTE "Obstacle Hits: ",0
collisionText BYTE "Car Collisions: ",0
boundaryText BYTE "Boundary Hits: ",0
penaltiesText BYTE "Total Penalties: ",0
boostersText BYTE "Boosters Collected: ",0


; Result menu variables

nextLevelText BYTE "[1] Next Level",0
raceAgainText BYTE "[2] Race Again",0
cancelText BYTE "[3] Cancel",0

resultSelect BYTE "Select an option: ",0

allLevelsComplete BYTE "ALL LEVELS COMPLETED!",0

resultChoice BYTE 0


; High score file variables

scoreFile BYTE "highscore.txt",0

scoreFileHandle DWORD ?

highScoreName BYTE 50 DUP(0)

highScoreNameText BYTE "Record Holder: ",0

scoreFileBuffer BYTE 64 DUP(0)
scoreDigitBuffer BYTE 10 DUP(0)

; Scenery variables

sceneryX BYTE 10,25,95,110
sceneryY BYTE 7,17,7,17

treeTop BYTE " /|\ ",0
treeMiddle BYTE "/|||\",0
treeBottom BYTE "  |  ",0

cactusTop BYTE " | ",0
cactusMiddle BYTE "-|-",0
cactusBottom BYTE " | ",0


; GDI renderer and screen state
className BYTE "RacingFullPixelClass",0
windowTitle BYTE "Racing Car Game - Pixel Art",0
errorText BYTE "Could not initialize the graphical game. Check project settings.",0
assetErrorText BYTE "Missing bitmap: copy all BMP files beside the .vcxproj and set Working Directory to $(ProjectDir).",0
track1Path BYTE "scroll_level1.bmp",0
track2Path BYTE "scroll_level2.bmp",0
redPath BYTE "red.bmp",0
bluePath BYTE "blue.bmp",0
yellowPath BYTE "yellow.bmp",0
greenPath BYTE "green.bmp",0
cyanPath BYTE "cyan.bmp",0
coinPath BYTE "coin.bmp",0
obstaclePath BYTE "obstacle.bmp",0
boosterPath BYTE "booster.bmp",0
assetPaths DWORD OFFSET track1Path,OFFSET track2Path,OFFSET redPath,OFFSET bluePath,OFFSET yellowPath,OFFSET greenPath,OFFSET cyanPath,OFFSET coinPath,OFFSET obstaclePath,OFFSET boosterPath
bitmaps DWORD ASSET_COUNT DUP(0)
hInstance DWORD 0
hWindow DWORD 0
windowClass DWORD 10 DUP(0)
msgBuffer BYTE 32 DUP(0)
paintBuffer BYTE 64 DUP(0)
windowRect DWORD 0,0,800,600
windowW DWORD 0
windowH DWORD 0
exitCode DWORD 0
fontFace BYTE "Consolas",0
hGameFont DWORD 0
hPanelBrush DWORD 0
hBgBrush DWORD 0
fullRect DWORD 0,0,800,600
pauseRect DWORD 228,216,572,365
countRect DWORD 340,253,460,345
headerRect DWORD 0,0,800,60
screenState DWORD MENU_STATE
cameraPx DWORD 0
nextPlayerGate DWORD WORLD_START-LAP_LENGTH
markerRect DWORD 4 DUP(0)
nameLength DWORD 0
randomSeed DWORD 1
countRemaining DWORD 3000
lastCountdownSound DWORD 3

; Sound files live beside the existing BMP assets.
sfxCountdown BYTE "sfx_countdown.wav",0
sfxStart BYTE "sfx_start.wav",0
sfxCoin BYTE "sfx_coin.wav",0
sfxCollision BYTE "sfx_collision.wav",0
sfxBoost BYTE "sfx_boost.wav",0
sfxLap BYTE "sfx_lap.wav",0
sfxFinish BYTE "sfx_finish.wav",0
boundaryLatch BYTE 0
bytesTransferred DWORD 0
saveFailed BYTE 0
menuSubtitle BYTE "PIXEL ART EDITION",0
menuPrompt BYTE "Press 1, 2 or 3",0
noRecord BYTE "None",0
help1 BYTE "A / D   Steer left / right",0
help2 BYTE "W / S   Increase / decrease speed",0
help3 BYTE "P       Pause or resume",0
help4 BYTE "X       Quit race to main menu",0
help5 BYTE "Coin +10 | Lap +50 | Obstacle -10",0
help6 BYTE "Car collision -15 | Boundary -5",0
help7 BYTE "Finish bonuses: 200, 150, 100, 50, 0",0
help8 BYTE "Boosters speed up the first car to reach them.",0
help9 BYTE "Complete 3 laps before the four opponents.",0
help10 BYTE "Level 2: narrower road, more objects, changing lanes.",0
helpBack BYTE "Press any key to return",0
coinLegend BYTE "Coin",0
obstacleLegend BYTE "Obstacle",0
boosterLegend BYTE "Speed booster",0
nameHint BYTE "Type your name (24 characters max)",0
enterHint BYTE "ENTER: Start race     ESC: Back",0
nameCursor BYTE "_",0
speedLabel BYTE "SPEED:",0
slowLabel BYTE "SLOWED",0
boostLabel BYTE "BOOST",0
waitLabel BYTE "FINISHED - waiting for opponents",0
hudHelp BYTE "P: Pause   X: Menu",0
countLabel BYTE "GET READY",0
pauseHint BYTE "P / 1: Resume",0
pauseQuitHint BYTE "X / 2: Quit to menu",0
scoreWarning BYTE "Record could not be written to disk.",0
resultHint BYTE "Select an option with the keyboard",0

.code
main PROC C
    ; Load all bitmaps once, rather than every paint event.
    xor esi,esi
LoadAssets:
    invoke LoadImageA,0,assetPaths[esi*4],0,0,0,2010h
    test eax,eax
    jz AssetError
    mov bitmaps[esi*4],eax
    inc esi
    cmp esi,ASSET_COUNT
    jb LoadAssets

    invoke GetTickCount
    mov randomSeed,eax
    call LoadHighScore
    invoke CreateFontA,-18,0,0,0,400,0,0,0,1,0,0,0,49,ADDR fontFace
    mov hGameFont,eax
    invoke CreateSolidBrush,00312A24h
    mov hPanelBrush,eax
    invoke CreateSolidBrush,001A1714h
    mov hBgBrush,eax
    cmp hPanelBrush,0
    je StartupError
    cmp hBgBrush,0
    je StartupError
    invoke GetModuleHandleA,0
    mov hInstance,eax
    mov windowClass[0],3
    mov windowClass[4],OFFSET WndProc
    mov windowClass[16],eax
    invoke LoadCursorA,0,32512
    mov windowClass[24],eax
    mov windowClass[36],OFFSET className
    invoke RegisterClassA,ADDR windowClass
    test eax,eax
    jz StartupError
    ; Initial client size: 800 x 600; renderer scales when resized.
    invoke AdjustWindowRect,ADDR windowRect,00CF0000h,0
    mov eax,windowRect[8]
    sub eax,windowRect[0]
    mov windowW,eax
    mov eax,windowRect[12]
    sub eax,windowRect[4]
    mov windowH,eax
    invoke CreateWindowExA,0,ADDR className,ADDR windowTitle,00CF0000h,100,50,windowW,windowH,0,0,hInstance,0
    test eax,eax
    jz StartupError
    mov hWindow,eax
    invoke ShowWindow,hWindow,5
    invoke UpdateWindow,hWindow
    invoke SetTimer,hWindow,1,50,0
    test eax,eax
    jnz MessageLoop
    invoke DestroyWindow,hWindow
    jmp StartupError
MessageLoop:
    invoke GetMessageA,ADDR msgBuffer,0,0,0
    cmp eax,0
    jle Cleanup
    invoke TranslateMessage,ADDR msgBuffer
    invoke DispatchMessageA,ADDR msgBuffer
    jmp MessageLoop
AssetError:
    invoke MessageBoxA,0,assetPaths[esi*4],ADDR assetErrorText,10h
    mov exitCode,1
    jmp Cleanup
StartupError:
    invoke MessageBoxA,0,ADDR errorText,ADDR windowTitle,10h
    mov exitCode,1
Cleanup:
    xor esi,esi
FreeAssets:
    cmp bitmaps[esi*4],0
    je NextFree
    invoke DeleteObject,bitmaps[esi*4]
NextFree:
    inc esi
    cmp esi,ASSET_COUNT
    jb FreeAssets
    cmp hGameFont,0
    je FreePanelBrush
    invoke DeleteObject,hGameFont
FreePanelBrush:
    cmp hPanelBrush,0
    je FreeBackgroundBrush
    invoke DeleteObject,hPanelBrush
FreeBackgroundBrush:
    cmp hBgBrush,0
    je ExitGDI
    invoke DeleteObject,hBgBrush
ExitGDI:
    invoke ExitProcess,exitCode
main ENDP

; Play one short WAV asynchronously. A missing file stays silent.
; Passing 0 stops the currently playing sound.
; Preserve volatile registers as well as the normal stdcall registers.
PlayEffect PROC USES eax ecx edx, soundPath:DWORD
    cmp soundPath,0
    je StopEffect
    invoke PlaySoundA,soundPath,0,SFX_PLAY_FLAGS
    ret
StopEffect:
    invoke PlaySoundA,0,0,0
    ret
PlayEffect ENDP

BoundaryPenalty PROC
    invoke PlayEffect,ADDR sfxCollision

    inc boundaryHits
    add totalPenalties,5

    mov eax,slowDuration
    mov playerSlowTimer,eax

    cmp score,5
    jb ResetScore

    sub score,5
    jmp PenaltyDone

ResetScore:

    mov score,0

PenaltyDone:

    ret

BoundaryPenalty ENDP

AutoMovePlayer PROC USES eax

    cmp raceFinished,1
    je AutoMoveDone

    ; Get normal movement interval
    mov eax,playerSpeed

    ; Check slowdown status
    cmp playerSlowTimer,0
    je NormalPlayerSpeed

    add eax,slowAmount

NormalPlayerSpeed:

    cmp playerBoostTimer,0
    je SavePlayerSpeed

    sub eax,boostAmount

    cmp eax,1
    jge SavePlayerSpeed

    mov eax,1

SavePlayerSpeed:

    mov effectiveSpeed,eax

    ; Movement counter
    inc moveCounter

    mov eax,moveCounter
    cmp eax,effectiveSpeed
    jb AutoMoveDone

    mov moveCounter,0

    dec yPos
    mov eax,yPos
    cmp eax,nextPlayerGate
    jg AutoMoveDone
    call CheckLap

AutoMoveDone:

    ret

AutoMovePlayer ENDP

CheckLap PROC USES eax
    inc currentLap
    add score,50
    sub nextPlayerGate,LAP_LENGTH
    mov eax,currentLap
    cmp eax,totalLaps
    jae ScrollPlayerFinalLap
    invoke PlayEffect,ADDR sfxLap
    jmp ScrollLapDone
ScrollPlayerFinalLap:
    mov raceFinished,1
    xor eax,eax
    call RecordFinish
ScrollLapDone:
    ret
CheckLap ENDP

UpdateOpponents PROC USES eax ebx ecx esi
    mov al,xPos
    mov savedX,al
    mov eax,yPos
    mov savedY,eax
    xor esi,esi
ScrollOpponentLoop:
    cmp opponentFinished[esi],1
    je ScrollOpponentNext
    mov eax,opponentSpeed[esi*4]
    cmp opponentSlowTimer[esi*4],0
    je ScrollOpponentBoost
    add eax,slowAmount
ScrollOpponentBoost:
    cmp opponentBoostTimer[esi*4],0
    je ScrollOpponentInterval
    sub eax,boostAmount
    cmp eax,1
    jge ScrollOpponentInterval
    mov eax,1
ScrollOpponentInterval:
    inc opponentCounter[esi*4]
    cmp opponentCounter[esi*4],eax
    jb ScrollOpponentNext
    mov opponentCounter[esi*4],0
    mov al,opponentX[esi]
    mov newOpponentX,al
    mov eax,opponentY[esi*4]
    dec eax
    mov newOpponentY,eax
    call CheckLaneAvailable
    test al,al
    jz ScrollOpponentBlocked
    dec opponentY[esi*4]
    call RandomLaneChange
    mov eax,opponentLap[esi*4]
    inc eax
    imul eax,LAP_LENGTH
    mov ebx,WORLD_START
    sub ebx,eax
    cmp opponentY[esi*4],ebx
    jg ScrollOpponentNext
    inc opponentLap[esi*4]
    add opponentScores[esi*4],50
    mov eax,opponentLap[esi*4]
    cmp eax,totalLaps
    jb ScrollOpponentNext
    mov opponentFinished[esi],1
    mov eax,esi
    inc eax
    call RecordFinish
    jmp ScrollOpponentDone ; Stop processing cars as soon as a winner exists.
ScrollOpponentBlocked:
    call RandomLaneChange
ScrollOpponentNext:
    inc esi
    cmp esi,opponentCount
    jae ScrollOpponentDone
    jmp ScrollOpponentLoop
ScrollOpponentDone:
    ret
UpdateOpponents ENDP

ResetOpponents PROC USES eax ecx esi

    mov esi,0
    mov ecx,opponentCount

ResetOpponentLoop:

    mov opponentY[esi*4],WORLD_START

    mov opponentCounter[esi*4],0
    mov opponentLap[esi*4],0
    mov opponentFinished[esi],0
    mov opponentHit[esi],0
    mov opponentSlowTimer[esi*4],0
    mov opponentBoostTimer[esi*4],0

    inc esi

    loop ResetOpponentLoop

    ret

ResetOpponents ENDP

GenerateCoins PROC USES eax ecx esi edx

    call ClearObjectCells

    mov esi,0
    mov ecx,coinCount

GenerateCoinLoop:

    mov eax,coinCount
    call RandomFreeCell
    mov coinX[esi],al
    mov coinY[esi*4],edx

    ; Activate coin
    mov coinActive[esi],1

    inc esi
    dec ecx
    jnz GenerateCoinLoop

    ret

GenerateCoins ENDP

CheckCoins PROC USES eax ecx esi edx

    mov esi,0
    mov ecx,coinCount

CheckCoinLoop:

    cmp coinActive[esi],0
    je SkipCoin

    ; Check left side
    mov al,coinX[esi]
    cmp al,xPos
    jb SkipCoin

    ; Check right side
    mov al,xPos
    add al,carWidth

    cmp coinX[esi],al
    jae SkipCoin

    ; Check top side
    mov eax,coinY[esi*4]
    cmp eax,yPos
    jl SkipCoin

    mov eax,yPos
    movzx edx,carHeight
    add eax,edx
    cmp coinY[esi*4],eax
    jge SkipCoin

    ; Coin collected
    mov coinActive[esi],0

    add score,10
    inc coinsCollected
    invoke PlayEffect,ADDR sfxCoin

SkipCoin:

    inc esi
    dec ecx
    jnz CheckCoinLoop

    ret

CheckCoins ENDP

; Each active coin can be collected by only one car.
CheckOpponentCoins PROC USES eax ecx edx esi edi
    xor esi,esi
OppCoinCar:
    cmp opponentFinished[esi],1
    je OppCoinNextCar
    xor edi,edi
OppCoinLoop:
    cmp edi,coinCount
    jae OppCoinNextCar
    cmp coinActive[edi],0
    je OppCoinNext
    mov al,coinX[edi]
    cmp al,opponentX[esi]
    jb OppCoinNext
    mov al,opponentX[esi]
    add al,carWidth
    cmp coinX[edi],al
    jae OppCoinNext
    mov eax,coinY[edi*4]
    cmp eax,opponentY[esi*4]
    jl OppCoinNext
    mov eax,opponentY[esi*4]
    movzx edx,carHeight
    add eax,edx
    cmp coinY[edi*4],eax
    jge OppCoinNext
    mov coinActive[edi],0
    add opponentScores[esi*4],10
OppCoinNext:
    inc edi
    jmp OppCoinLoop
OppCoinNextCar:
    inc esi
    cmp esi,opponentCount
    jb OppCoinCar
    ret
CheckOpponentCoins ENDP

GenerateObstacles PROC USES eax ecx esi edx
    mov esi,0
    mov ecx,72

    ClearOpponentObstacleHits:

        mov opponentObstacleHit[esi],0
        inc esi

        loop ClearOpponentObstacleHits

    mov esi,0
    mov ecx,obstacleCount

GenerateObstacleLoop:

    mov eax,obstacleCount
    call RandomFreeCell
    mov obstacleX[esi],al
    mov obstacleY[esi*4],edx

    mov obstacleHit[esi],0

    inc esi
    dec ecx
    jnz GenerateObstacleLoop

    ret

GenerateObstacles ENDP

CheckObstacles PROC USES eax ecx esi edx

    mov esi,0
    mov ecx,obstacleCount

CheckObstacleLoop:

    ; Check horizontal position
    mov al,obstacleX[esi]
    cmp al,xPos
    jb NoObstacleCollision

    mov al,xPos
    add al,carWidth

    cmp obstacleX[esi],al
    jae NoObstacleCollision

    ; Check vertical position
    mov eax,obstacleY[esi*4]
    cmp eax,yPos
    jl NoObstacleCollision

    mov eax,yPos
    movzx edx,carHeight
    add eax,edx
    cmp obstacleY[esi*4],eax
    jge NoObstacleCollision

    ; Avoid repeated penalties
    cmp obstacleHit[esi],1
    je NextObstacle

    mov obstacleHit[esi],1

    inc obstacleHits
    invoke PlayEffect,ADDR sfxCollision
    add totalPenalties,10

    mov eax,slowDuration
    mov playerSlowTimer,eax

    ; Deduct score
    cmp score,10
    jb ObstacleZeroScore

    sub score,10
    jmp NextObstacle

ObstacleZeroScore:

    mov score,0
    jmp NextObstacle

NoObstacleCollision:

    mov obstacleHit[esi],0

NextObstacle:

    inc esi

    dec ecx
    jz ObstacleCheckDone

    jmp CheckObstacleLoop

ObstacleCheckDone:

    ret

CheckObstacles ENDP

CheckCarCollision PROC USES eax ecx esi edx

    mov esi,0
    mov ecx,opponentCount

CheckCarLoop:

    ; Ignore finished opponents
    cmp opponentFinished[esi],1
    je NoCarCollision

    ; Check horizontal overlap
    mov al,xPos
    add al,carWidth

    cmp al,opponentX[esi]
    jbe NoCarCollision

    mov al,opponentX[esi]
    add al,carWidth

    cmp al,xPos
    jbe NoCarCollision

    ; Check vertical overlap
    movzx edx,carHeight
    mov eax,yPos
    add eax,edx
    cmp eax,opponentY[esi*4]
    jle NoCarCollision
    mov eax,opponentY[esi*4]
    add eax,edx
    cmp eax,yPos
    jle NoCarCollision

    ; Prevent repeated penalties
    cmp opponentHit[esi],1
    je NextCar

    mov opponentHit[esi],1
    sub opponentScores[esi*4],15
    jnc OpponentContactScoreReady
    mov opponentScores[esi*4],0
OpponentContactScoreReady:

    inc carCollisions
    invoke PlayEffect,ADDR sfxCollision
    add totalPenalties,15

    mov eax,slowDuration
    mov playerSlowTimer,eax

    ; Deduct score
    cmp score,15
    jb CarZeroScore

    sub score,15
    jmp NextCar

CarZeroScore:

    mov score,0
    jmp NextCar

NoCarCollision:

    mov opponentHit[esi],0

NextCar:

    inc esi

    dec ecx
    jz CarCheckDone

    jmp CheckCarLoop

CarCheckDone:

    ret

CheckCarCollision ENDP

UpdateSpeedTimers PROC USES eax ebx esi

    invoke GetTickCount
    mov ebx,eax
    sub eax,lastTimerTick
    mov lastTimerTick,ebx
    ; EAX = elapsed milliseconds of active play.
    sub playerSlowTimer,eax
    jnc TimerPlayerBoost
    mov playerSlowTimer,0
TimerPlayerBoost:
    sub playerBoostTimer,eax
    jnc TimerOpponentStart
    mov playerBoostTimer,0
TimerOpponentStart:
    xor esi,esi
TimerOpponentLoop:
    sub opponentSlowTimer[esi*4],eax
    jnc TimerOpponentBoost
    mov opponentSlowTimer[esi*4],0
TimerOpponentBoost:
    sub opponentBoostTimer[esi*4],eax
    jnc TimerOpponentNext
    mov opponentBoostTimer[esi*4],0
TimerOpponentNext:
    inc esi
    cmp esi,opponentCount
    jb TimerOpponentLoop
    ret
UpdateSpeedTimers ENDP

ResetTimerClock PROC USES eax
    invoke GetTickCount
    mov lastTimerTick,eax
    ret
ResetTimerClock ENDP

CheckOpponentObstacles PROC USES eax ebx ecx edx esi edi

    mov esi,0

OpponentObstacleOuter:

    cmp opponentFinished[esi],1
    je NextObstacleOpponent

    mov edi,0

OpponentObstacleInner:

    ; Calculate contact array index
    mov ebx,esi
    imul ebx,MAX_OBSTACLES
    add ebx,edi

    ; Check horizontal position
    mov al,obstacleX[edi]
    cmp al,opponentX[esi]
    jb NoOpponentObstacleHit

    mov al,opponentX[esi]
    add al,carWidth

    cmp obstacleX[edi],al
    jae NoOpponentObstacleHit

    ; Check vertical position
    mov eax,obstacleY[edi*4]
    cmp eax,opponentY[esi*4]
    jl NoOpponentObstacleHit

    mov eax,opponentY[esi*4]
    movzx edx,carHeight
    add eax,edx
    cmp obstacleY[edi*4],eax
    jge NoOpponentObstacleHit

    ; Prevent repeated slowdown
    cmp opponentObstacleHit[ebx],1
    je NextOpponentObstacle

    mov opponentObstacleHit[ebx],1
    sub opponentScores[esi*4],10
    jnc OpponentObstacleScoreReady
    mov opponentScores[esi*4],0
OpponentObstacleScoreReady:

    ; Activate slowdown
    mov eax,slowDuration
    mov opponentSlowTimer[esi*4],eax

    jmp NextOpponentObstacle

NoOpponentObstacleHit:

    mov opponentObstacleHit[ebx],0

NextOpponentObstacle:

    inc edi
    cmp edi,obstacleCount
    jae NextObstacleOpponent

    jmp OpponentObstacleInner

NextObstacleOpponent:

    inc esi
    cmp esi,opponentCount
    jae OpponentObstacleDone

    jmp OpponentObstacleOuter

OpponentObstacleDone:

    ret

CheckOpponentObstacles ENDP

GenerateBoosters PROC USES eax ecx esi edx

    mov esi,0
    mov ecx,boosterCount

GenerateBoosterLoop:

    mov eax,boosterCount
    call RandomFreeCell
    mov boosterX[esi],al
    mov boosterY[esi*4],edx

    mov boosterActive[esi],1

    inc esi
    dec ecx
    jnz GenerateBoosterLoop

    ret

GenerateBoosters ENDP

CheckPlayerBoosters PROC USES eax ecx esi edx

    mov esi,0
    mov ecx,boosterCount

CheckPlayerBoosterLoop:

    cmp boosterActive[esi],0
    je NextPlayerBooster

    mov al,boosterX[esi]
    cmp al,xPos
    jb NextPlayerBooster

    mov al,xPos
    add al,carWidth

    cmp boosterX[esi],al
    jae NextPlayerBooster

    mov eax,boosterY[esi*4]
    cmp eax,yPos
    jl NextPlayerBooster

    mov eax,yPos
    movzx edx,carHeight
    add eax,edx
    cmp boosterY[esi*4],eax
    jge NextPlayerBooster

    ; Collect booster
    mov boosterActive[esi],0

    mov eax,boostDuration
    mov playerBoostTimer,eax

    inc boostersCollected
    invoke PlayEffect,ADDR sfxBoost

NextPlayerBooster:

    inc esi
    dec ecx
    jnz CheckPlayerBoosterLoop

    ret

CheckPlayerBoosters ENDP

CheckOpponentBoosters PROC USES eax esi edi edx

    mov esi,0

OpponentBoosterOuter:

    cmp opponentFinished[esi],1
    je NextBoosterOpponent

    mov edi,0

OpponentBoosterInner:

    cmp boosterActive[edi],0
    je NextOpponentBooster

    mov al,boosterX[edi]
    cmp al,opponentX[esi]
    jb NextOpponentBooster

    mov al,opponentX[esi]
    add al,carWidth

    cmp boosterX[edi],al
    jae NextOpponentBooster

    mov eax,boosterY[edi*4]
    cmp eax,opponentY[esi*4]
    jl NextOpponentBooster

    mov eax,opponentY[esi*4]
    movzx edx,carHeight
    add eax,edx
    cmp boosterY[edi*4],eax
    jge NextOpponentBooster

    ; Opponent collects booster
    mov boosterActive[edi],0

    mov eax,boostDuration
    mov opponentBoostTimer[esi*4],eax

NextOpponentBooster:

    inc edi
    cmp edi,boosterCount
    jae NextBoosterOpponent

    jmp OpponentBoosterInner

NextBoosterOpponent:

    inc esi
    cmp esi,opponentCount
    jae OpponentBoosterDone

    jmp OpponentBoosterOuter

OpponentBoosterDone:

    ret

CheckOpponentBoosters ENDP

RecordFinish PROC USES ebx

    mov ebx,finishedCount

    cmp ebx,5
    jae RecordFinishDone

    mov finishOrder[ebx],al

    inc finishedCount

RecordFinishDone:

    ret

RecordFinish ENDP

CalculatePositionBonus PROC USES eax ebx

    mov eax,playerRank

    dec eax

    mov ebx,bonusTable[eax*4]

    mov positionBonus,ebx

    add score,ebx

    ret

CalculatePositionBonus ENDP

; Preserve the actual winner, then rank remaining cars by signed world Y.
; Lower Y means farther along the track. Ties go to the lower car ID.
FinalizeRaceStandings PROC USES eax ebx ecx edx esi edi
    xor edi,edi                         ; Bit mask of ranked car IDs
    movzx eax,finishOrder[0]
    bts edi,eax                         ; Winner already recorded
FinalStandingsNext:
    cmp finishedCount,5
    jae FinalStandingsFindPlayer
    mov ebx,-1                          ; No candidate selected yet
    mov edx,7FFFFFFFh                    ; Best (lowest) world Y
    xor esi,esi                         ; Car ID: 0=player, 1..4=opponents
FinalStandingsScan:
    bt edi,esi
    jc FinalStandingsSkip
    test esi,esi
    jnz FinalStandingsOpponent
    mov eax,yPos
    jmp FinalStandingsCompare
FinalStandingsOpponent:
    mov eax,opponentY[esi*4-4]
FinalStandingsCompare:
    cmp ebx,-1
    je FinalStandingsSelect
    cmp eax,edx
    jge FinalStandingsSkip              ; Signed comparison; preserve ties
FinalStandingsSelect:
    mov ebx,esi
    mov edx,eax
FinalStandingsSkip:
    inc esi
    cmp esi,5
    jb FinalStandingsScan
    bts edi,ebx
    mov eax,ebx
    call RecordFinish
    jmp FinalStandingsNext
FinalStandingsFindPlayer:
    xor esi,esi
FinalStandingsRankLoop:
    cmp finishOrder[esi],0
    je FinalStandingsPlayerFound
    inc esi
    cmp esi,5
    jb FinalStandingsRankLoop
    ret
FinalStandingsPlayerFound:
    mov eax,esi
    inc eax
    mov playerRank,eax
    call CalculatePositionBonus         ; Award player bonus exactly once
    xor esi,esi
AwardOpponentRankBonus:
    movzx eax,finishOrder[esi]
    test eax,eax
    jz NextOpponentRankBonus
    mov ebx,bonusTable[esi*4]
    add opponentScores[eax*4-4],ebx
NextOpponentRankBonus:
    inc esi
    cmp esi,5
    jb AwardOpponentRankBonus
    ret
FinalizeRaceStandings ENDP


SetupLevel PROC USES eax

    cmp currentLevel,2
    je SetupLevelTwo

SetupLevelOne:

    mov trackWidth,44

    mov leftBoundary,38
    mov rightBoundary,81

    mov environmentColor,green

    mov coinCount,24
    mov obstacleCount,9
    mov boosterCount,6

    mov xPos,40

    mov opponentX[0],48
    mov opponentX[1],56
    mov opponentX[2],64
    mov opponentX[3],72

    jmp LevelSetupDone

SetupLevelTwo:

    mov trackWidth,32

    mov leftBoundary,44
    mov rightBoundary,75

    mov environmentColor,brown

    mov coinCount,42
    mov obstacleCount,18
    mov boosterCount,6

    mov xPos,45

    mov opponentX[0],51
    mov opponentX[1],57
    mov opponentX[2],63
    mov opponentX[3],69

LevelSetupDone:

    mov yPos,WORLD_START

    ret

SetupLevel ENDP

RandomLaneChange PROC USES eax ebx ecx edi

    ; Only change lanes in Level 2
    cmp currentLevel,2
    jne LaneChangeDone

    ; Random chance
    mov eax,laneChangeChance
    call RandomRange

    cmp eax,0
    jne LaneChangeDone

    ; Choose left or right
    mov eax,2
    call RandomRange

    cmp eax,0
    je OpponentMoveLeft

OpponentMoveRight:

    mov al,opponentX[esi]
    inc al
    mov newOpponentX,al

    add al,carWidth
    cmp al,rightBoundary
    ja BoundarySlowdown

    jmp CheckLaneSafety

OpponentMoveLeft:

    mov al,opponentX[esi]
    dec al

    cmp al,leftBoundary
    jbe BoundarySlowdown

    mov newOpponentX,al

    jmp CheckLaneSafety

BoundarySlowdown:
    sub opponentScores[esi*4],5
    jnc OpponentBoundaryScoreReady
    mov opponentScores[esi*4],0
OpponentBoundaryScoreReady:
    mov eax,slowDuration
    mov opponentSlowTimer[esi*4],eax

    jmp LaneChangeDone

CheckLaneSafety:

    mov eax,opponentY[esi*4]
    mov newOpponentY,eax
    call CheckLaneAvailable

    cmp al,0
    je LaneChangeDone

    mov al,newOpponentX
    mov opponentX[esi],al

LaneChangeDone:

    ret

RandomLaneChange ENDP

CheckLaneAvailable PROC USES ebx ecx edx edi

    mov edi,0

CheckOtherCar:

    ; Ignore itself
    cmp edi,esi
    je NextLaneCar

    ; Ignore finished opponents
    cmp opponentFinished[edi],1
    je NextLaneCar

    ; Horizontal overlap
    mov al,newOpponentX
    add al,carWidth

    cmp al,opponentX[edi]
    jbe NextLaneCar

    mov al,opponentX[edi]
    add al,carWidth

    cmp al,newOpponentX
    jbe NextLaneCar

    ; Vertical overlap
    movzx edx,carHeight
    mov eax,newOpponentY
    add eax,edx
    cmp eax,opponentY[edi*4]
    jle NextLaneCar
    mov eax,opponentY[edi*4]
    add eax,edx
    cmp eax,newOpponentY
    jle NextLaneCar

    jmp LaneBlocked

NextLaneCar:

    inc edi
    cmp edi,opponentCount
    jb CheckOtherCar

    ; Check player position
    cmp raceFinished,1
    je LaneAvailable

    mov al,newOpponentX
    add al,carWidth

    cmp al,savedX
    jbe LaneAvailable

    mov al,savedX
    add al,carWidth

    cmp al,newOpponentX
    jbe LaneAvailable

    movzx edx,carHeight
    mov eax,newOpponentY
    add eax,edx
    cmp eax,savedY
    jle LaneAvailable
    mov eax,savedY
    add eax,edx
    cmp eax,newOpponentY
    jle LaneAvailable

LaneBlocked:

    mov al,0
    ret

LaneAvailable:

    mov al,1
    ret

CheckLaneAvailable ENDP

ClearObjectCells PROC USES eax ecx edi
    cld
    xor eax,eax
    mov edi,OFFSET objectUsed
    mov ecx,LENGTHOF objectUsed
    rep stosb
    ret
ClearObjectCells ENDP

RandomFreeCell PROC USES ebx ecx esi edi
    LOCAL lapBase:DWORD
    LOCAL worldDistance:DWORD
    LOCAL candidateX:DWORD
    ; Allocate exactly one third of each object type to each lap.
    xor edx,edx
    mov ebx,3
    div ebx
    mov ebx,eax
    mov eax,esi
    xor edx,edx
    div ebx
    imul eax,LAP_LENGTH
    mov lapBase,eax
ScrollCellRetry:
    movzx eax,rightBoundary
    movzx ebx,leftBoundary
    sub eax,ebx
    dec eax
    call RandomRange
    movzx ebx,leftBoundary
    add eax,ebx
    inc eax
    mov candidateX,eax
    mov eax,LAP_LENGTH-12
    call RandomRange
    add eax,6
    add eax,lapBase
    mov worldDistance,eax
    imul ebx,eax,120
    add ebx,candidateX
    cmp objectUsed[ebx],0
    jne ScrollCellRetry
    mov objectUsed[ebx],1
    mov edx,WORLD_START
    sub edx,worldDistance
    mov eax,candidateX
    ret
RandomFreeCell ENDP

UpdateHighScore PROC USES eax ebx ecx esi edi
    ; Select the highest actual score, not simply the race winner.
    mov eax,score
    mov esi,OFFSET playerName
    xor ebx,ebx
HighScoreScan:
    cmp opponentScores[ebx*4],eax
    jbe HighScoreNext
    mov eax,opponentScores[ebx*4]
    mov esi,opponentNames[ebx*4]
HighScoreNext:
    inc ebx
    cmp ebx,opponentCount
    jb HighScoreScan
    cmp eax,highScore
    jbe HighScoreDone
    mov highScore,eax
    mov edi,OFFSET highScoreName
    cld
HighScoreCopyName:
    lodsb
    stosb
    test al,al
    jnz HighScoreCopyName
    call SaveHighScore
HighScoreDone:
    ret
UpdateHighScore ENDP

; -------------------- Random generation and persistent scores --------------------
; EAX = upper bound (exclusive); return random value in EAX.
RandomRange PROC USES ebx edx
    mov ebx,eax
    test ebx,ebx
    jz RandomZero
    mov eax,randomSeed
    imul eax,1664525
    add eax,1013904223
    mov randomSeed,eax
    shr eax,8
    xor edx,edx
    div ebx
    mov eax,edx
    ret
RandomZero:
    xor eax,eax
    ret
RandomRange ENDP

SaveHighScore PROC USES eax ebx ecx edx esi edi
    ; Convert unsigned score to decimal ASCII, in reverse order.
    mov saveFailed,1
    mov eax,highScore
    mov ebx,10
    xor esi,esi
SaveTextDigit:
    xor edx,edx
    div ebx
    add dl,'0'
    mov scoreDigitBuffer[esi],dl
    inc esi
    test eax,eax
    jnz SaveTextDigit
    xor edi,edi
SaveTextReverse:
    dec esi
    mov al,scoreDigitBuffer[esi]
    mov scoreFileBuffer[edi],al
    inc edi
    test esi,esi
    jnz SaveTextReverse
    mov scoreFileBuffer[edi],13
    inc edi
    mov scoreFileBuffer[edi],10
    inc edi
    xor esi,esi
SaveTextName:
    cmp esi,24
    jae SaveTextEndName
    mov al,highScoreName[esi]
    test al,al
    jz SaveTextEndName
    mov scoreFileBuffer[edi],al
    inc esi
    inc edi
    jmp SaveTextName
SaveTextEndName:
    mov scoreFileBuffer[edi],13
    inc edi
    mov scoreFileBuffer[edi],10
    inc edi
    ; EDI = exact byte count, no binary padding.
    invoke CreateFileA,ADDR scoreFile,40000000h,1,0,2,80h,0
    cmp eax,-1
    je SaveGdiDone
    mov scoreFileHandle,eax
    mov bytesTransferred,0
    invoke WriteFile,scoreFileHandle,ADDR scoreFileBuffer,edi,ADDR bytesTransferred,0
    test eax,eax
    jz SaveGdiClose
    cmp bytesTransferred,edi
    jne SaveGdiClose
    mov saveFailed,0
SaveGdiClose:
    invoke CloseHandle,scoreFileHandle
SaveGdiDone:
    ret
SaveHighScore ENDP

LoadHighScore PROC USES eax ebx ecx edx esi edi
    invoke CreateFileA,ADDR scoreFile,80000000h,1,0,3,80h,0
    cmp eax,-1
    je LoadGdiDone
    mov scoreFileHandle,eax
    mov bytesTransferred,0
    invoke ReadFile,scoreFileHandle,ADDR scoreFileBuffer,64,ADDR bytesTransferred,0
    test eax,eax
    jz LoadGdiClose
    ; Legacy binary records were exactly 54 bytes.
    cmp bytesTransferred,54
    je LoadLegacyScore
    cmp bytesTransferred,0
    je LoadGdiClose
    cmp bytesTransferred,38
    ja LoadGdiClose
    xor esi,esi
    xor ebx,ebx
LoadTextDigit:
    cmp esi,bytesTransferred
    jae LoadGdiClose
    movzx edi,scoreFileBuffer[esi]
    cmp edi,13
    je LoadTextCR
    cmp edi,10
    je LoadTextLF
    sub edi,'0'
    cmp edi,9
    ja LoadGdiClose
    cmp esi,10
    jae LoadGdiClose
    mov eax,ebx
    mov ecx,10
    mul ecx
    test edx,edx
    jnz LoadGdiClose
    add eax,edi
    jc LoadGdiClose
    mov ebx,eax
    inc esi
    jmp LoadTextDigit
LoadTextCR:
    test esi,esi
    jz LoadGdiClose
    inc esi
    cmp esi,bytesTransferred
    jae LoadGdiClose
    cmp scoreFileBuffer[esi],10
    jne LoadGdiClose
LoadTextLF:
    test esi,esi
    jz LoadGdiClose
    inc esi
    mov edi,esi
    xor ecx,ecx
LoadTextNameCheck:
    cmp esi,bytesTransferred
    jae LoadTextCommit
    mov al,scoreFileBuffer[esi]
    cmp al,13
    je LoadTextCommit
    cmp al,10
    je LoadTextCommit
    cmp al,32
    jb LoadGdiClose
    cmp al,126
    ja LoadGdiClose
    cmp ecx,24
    jae LoadGdiClose
    inc ecx
    inc esi
    jmp LoadTextNameCheck
LoadTextCommit:
    test ecx,ecx
    jz LoadGdiClose
    mov highScore,ebx
    lea esi,scoreFileBuffer[edi]
    mov edi,OFFSET highScoreName
    cld
    rep movsb
    mov BYTE PTR [edi],0
    jmp LoadGdiClose
LoadLegacyScore:
    ; Validate the old ASCII name before migrating the binary record.
    xor esi,esi
LoadLegacyNameCheck:
    cmp esi,24
    jae LoadLegacyNameEnd
    mov al,scoreFileBuffer[esi+4]
    test al,al
    jz LoadLegacyNameEnd
    cmp al,32
    jb LoadGdiClose
    cmp al,126
    ja LoadGdiClose
    inc esi
    jmp LoadLegacyNameCheck
LoadLegacyNameEnd:
    test esi,esi
    jz LoadGdiClose
    cmp scoreFileBuffer[esi+4],0
    jne LoadGdiClose
    mov eax,DWORD PTR scoreFileBuffer[0]
    mov highScore,eax
    mov ecx,esi
    lea esi,scoreFileBuffer[4]
    mov edi,OFFSET highScoreName
    cld
    rep movsb
    mov BYTE PTR [edi],0
    invoke CloseHandle,scoreFileHandle
    call SaveHighScore
    jmp LoadGdiDone
LoadGdiClose:
    invoke CloseHandle,scoreFileHandle
LoadGdiDone:
    ret
LoadHighScore ENDP

; -------------------- Race state and keyboard input --------------------
ResetAllScores PROC
    mov score,0
    mov opponentScores[0],0
    mov opponentScores[4],0
    mov opponentScores[8],0
    mov opponentScores[12],0
    ret
ResetAllScores ENDP

InitializeRace PROC USES eax
    mov currentLap,0
    mov cameraPx,0
    mov nextPlayerGate,WORLD_START-LAP_LENGTH
    mov effectiveSpeed,5
    mov raceFinished,0
    mov coinsCollected,0
    mov obstacleHits,0
    mov carCollisions,0
    mov playerSlowTimer,0
    mov playerBoostTimer,0
    mov boostersCollected,0
    mov finishedCount,0
    mov playerRank,0
    mov positionBonus,0
    mov playerSpeed,5
    mov moveCounter,0
    mov boundaryHits,0
    mov totalPenalties,0
    mov boundaryLatch,0
    call SetupLevel
    call ResetOpponents
    call GenerateCoins
    call GenerateObstacles
    call GenerateBoosters
    mov countRemaining,3000
    mov lastCountdownSound,3
    mov screenState,COUNT_STATE
    invoke PlayEffect,ADDR sfxCountdown
    call ResetTimerClock
    ret
InitializeRace ENDP

; Poll steering once per active timer tick; penalize each new boundary contact.
SteerPlayer PROC USES eax
    invoke GetAsyncKeyState,41h
    test ax,8000h
    jz SteerRightCheck
    mov al,leftBoundary
    inc al
    cmp xPos,al
    jbe LeftContact
    dec xPos
    mov boundaryLatch,0
    ret
LeftContact:
    cmp boundaryLatch,1
    je SteerDone
    mov boundaryLatch,1
    call BoundaryPenalty
    ret
SteerRightCheck:
    invoke GetAsyncKeyState,44h
    test ax,8000h
    jz SteerReleased
    mov al,xPos
    add al,carWidth
    cmp al,rightBoundary
    jae RightContact
    inc xPos
    mov boundaryLatch,0
    ret
RightContact:
    cmp boundaryLatch,2
    je SteerDone
    mov boundaryLatch,2
    call BoundaryPenalty
    ret
SteerReleased:
    mov boundaryLatch,0
SteerDone:
    ret
SteerPlayer ENDP

TickGame PROC USES eax ebx edx
    invoke GetForegroundWindow
    cmp eax,hWindow
    je GameHasFocus
    ; Freeze active time while another window is focused.
    call ResetTimerClock
    ret
GameHasFocus:
    cmp screenState,COUNT_STATE
    jne TickRace
    invoke GetTickCount
    mov ebx,eax
    sub eax,lastTimerTick
    mov lastTimerTick,ebx
    cmp eax,countRemaining
    jae CountdownFinished
    sub countRemaining,eax
    ; Play once when the displayed countdown changes (3 -> 2 -> 1).
    mov eax,countRemaining
    add eax,999
    xor edx,edx
    mov ebx,1000
    div ebx
    cmp eax,lastCountdownSound
    je CountdownSoundDone
    mov lastCountdownSound,eax
    invoke PlayEffect,ADDR sfxCountdown
CountdownSoundDone:
    ret
CountdownFinished:
    mov countRemaining,0
    mov screenState,RACE_STATE
    invoke PlayEffect,ADDR sfxStart
    call ResetTimerClock
    ret
TickRace:
    cmp screenState,RACE_STATE
    jne TickFinished
    call UpdateSpeedTimers
    call SteerPlayer
    call CheckCoins
    call CheckObstacles
    call CheckCarCollision
    call CheckPlayerBoosters
    call AutoMovePlayer
    cmp finishedCount,1
    jae TickEndRace
    call CheckCoins
    call CheckObstacles
    call CheckCarCollision
    call CheckPlayerBoosters
    call CheckOpponentCoins
    call UpdateOpponents
    cmp finishedCount,1
    jae TickEndRace
    call CheckOpponentCoins
    call CheckOpponentObstacles
    call CheckOpponentBoosters
    call CheckCarCollision
    jmp TickFinished
TickEndRace:
    call FinalizeRaceStandings
    mov raceFinished,1
    call UpdateHighScore
    mov screenState,RESULT_STATE
    invoke PlayEffect,ADDR sfxFinish
TickFinished:
    ret
TickGame ENDP

HandleInput PROC USES eax ecx edi, keyCode:DWORD,keyFlags:DWORD
    mov eax,screenState
    cmp eax,MENU_STATE
    je MenuInput
    cmp eax,HELP_STATE
    je HelpInput
    cmp eax,NAME_STATE
    je NameInput
    cmp eax,RESULT_STATE
    je ResultInput
    cmp eax,PAUSE_STATE
    je PauseInput
    cmp eax,COUNT_STATE
    je CountdownInput
    cmp eax,RACE_STATE
    je RaceInput
    jmp InputDone
MenuInput:
    mov eax,keyCode
    cmp eax,'1'
    je OpenName
    cmp eax,'2'
    je OpenHelp
    cmp eax,'3'
    je InputExit
    cmp eax,27
    je InputExit
    jmp InputDone
OpenName:
    ; Ignore key auto-repeat when entering a new screen.
    test keyFlags,40000000h
    jnz InputDone
    cld
    xor eax,eax
    mov edi,OFFSET playerName
    mov ecx,50
    rep stosb
    mov nameLength,0
    mov screenState,NAME_STATE
    jmp InputDone
OpenHelp:
    test keyFlags,40000000h
    jnz InputDone
    mov screenState,HELP_STATE
    jmp InputDone
HelpInput:
    test keyFlags,40000000h
    jnz InputDone
    jmp InputMenu
NameInput:
    mov eax,keyCode
    cmp eax,27
    je InputMenu
    cmp eax,13
    je NameAccepted
    cmp eax,8
    je NameBackspace
    cmp eax,32
    jb InputDone
    cmp eax,126
    ja InputDone
    mov ecx,nameLength
    cmp ecx,24
    jae InputDone
    mov playerName[ecx],al
    inc ecx
    mov playerName[ecx],0
    mov nameLength,ecx
    jmp InputDone
NameBackspace:
    mov ecx,nameLength
    test ecx,ecx
    jz InputDone
    dec ecx
    mov nameLength,ecx
    mov playerName[ecx],0
    jmp InputDone
NameAccepted:
    cmp nameLength,0
    je InputDone
    call ResetAllScores
    mov currentLevel,1
    call InitializeRace
    jmp InputDone
CountdownInput:
    mov eax,keyCode
    cmp eax,27
    je InputMenu
    or al,20h
    cmp al,'x'
    je InputMenu
    jmp InputDone
RaceInput:
    mov eax,keyCode
    cmp eax,27
    je InputMenu
    or al,20h
    cmp al,'x'
    je InputMenu
    cmp al,'p'
    je EnterPause
    cmp raceFinished,1
    je InputDone
    cmp al,'w'
    je IncreaseSpeed
    cmp al,'s'
    je DecreaseSpeed
    jmp InputDone
IncreaseSpeed:
    mov eax,playerSpeed
    cmp eax,minSpeed
    jbe InputDone
    dec playerSpeed
    jmp InputDone
DecreaseSpeed:
    mov eax,playerSpeed
    cmp eax,maxSpeed
    jae InputDone
    inc playerSpeed
    jmp InputDone
EnterPause:
    test keyFlags,40000000h
    jnz InputDone
    mov screenState,PAUSE_STATE
    invoke PlayEffect,0
    jmp InputDone
PauseInput:
    mov eax,keyCode
    cmp eax,27
    je InputMenu
    cmp eax,'1'
    je ResumeRace
    cmp eax,'2'
    je InputMenu
    or al,20h
    cmp al,'x'
    je InputMenu
    cmp al,'p'
    jne InputDone
ResumeRace:
    test keyFlags,40000000h
    jnz InputDone
    mov screenState,RACE_STATE
    mov boundaryLatch,0
    call ResetTimerClock
    jmp InputDone
ResultInput:
    test keyFlags,40000000h
    jnz InputDone
    mov eax,keyCode
    cmp eax,'1'
    je ResultNext
    cmp eax,'2'
    je ResultAgain
    cmp eax,'3'
    je InputMenu
    cmp eax,27
    je InputMenu
    jmp InputDone
ResultNext:
    cmp currentLevel,1
    jne InputDone
    mov currentLevel,2
    call InitializeRace
    jmp InputDone
ResultAgain:
    call ResetAllScores
    mov currentLevel,1
    call InitializeRace
    jmp InputDone
InputMenu:
    invoke PlayEffect,0
    mov screenState,MENU_STATE
    jmp InputDone
InputExit:
    invoke DestroyWindow,hWindow
InputDone:
    ret
HandleInput ENDP

; -------------------- Drawing helpers --------------------
PrintLine PROC USES eax, destDC:DWORD, xposPix:DWORD, yposPix:DWORD, strPtr:DWORD, clr:DWORD
    invoke SetTextColor,destDC,clr
    invoke lstrlenA,strPtr
    invoke TextOutA,destDC,xposPix,yposPix,strPtr,eax
    ret
PrintLine ENDP

PrintNumber PROC USES eax ebx edx edi, destDC:DWORD, xposPix:DWORD, yposPix:DWORD, numValue:DWORD, clr:DWORD
    LOCAL digits[12]:BYTE
    lea edi,digits
    add edi,11
    mov BYTE PTR [edi],0
    mov eax,numValue
    mov ebx,10
PrintDigitLoop:
    xor edx,edx
    div ebx
    add dl,'0'
    dec edi
    mov BYTE PTR [edi],dl
    test eax,eax
    jnz PrintDigitLoop
    invoke PrintLine,destDC,xposPix,yposPix,edi,clr
    ret
PrintNumber ENDP

; Position and hit boxes use the original console's logical grid.
; Graphics mapping: x = 9 * column - 140, y = 19 * row + 38.
DrawSprite PROC USES eax ebx, destDC:DWORD, srcDC:DWORD, imageIndex:DWORD, logicalX:DWORD, logicalY:DWORD, drawW:DWORD, drawH:DWORD, sourceW:DWORD, sourceH:DWORD
    LOCAL spriteX:DWORD
    LOCAL spriteY:DWORD
    mov eax,logicalX
    imul eax,9
    sub eax,140
    cmp imageIndex,7
    jb SpriteXReady
    sub eax,4
SpriteXReady:
    mov spriteX,eax
    mov eax,logicalY
    imul eax,19
    add eax,38
    add eax,cameraPx
    cmp imageIndex,7
    jb SpriteYReady
    sub eax,4
SpriteYReady:
    cmp imageIndex,2
    jne SpriteClip
    mov eax,WORLD_START*19+38
SpriteClip:
    cmp eax,600
    jge SpriteDone
    mov ebx,eax
    add ebx,drawH
    cmp ebx,60
    jle SpriteDone
    mov spriteY,eax
    mov ebx,imageIndex
    invoke SelectObject,srcDC,bitmaps[ebx*4]
    invoke TransparentBlt,destDC,spriteX,spriteY,drawW,drawH,srcDC,0,0,sourceW,sourceH,00FF00FFh
SpriteDone:
    ret
DrawSprite ENDP

; Camera scrolls by the player's distance, with sub-cell interpolation.
DrawScrollingTrack PROC USES eax ebx ecx edx esi, destDC:DWORD,srcDC:DWORD
    LOCAL offsetY:DWORD
    LOCAL remainingH:DWORD
    LOCAL destY:DWORD
    mov eax,WORLD_START
    sub eax,yPos
    imul eax,19
    mov esi,eax
    cmp raceFinished,1
    je ScrollCameraReady
    mov eax,moveCounter
    imul eax,19
    xor edx,edx
    mov ecx,effectiveSpeed
    test ecx,ecx
    jz ScrollCameraReady
    div ecx
    cmp eax,18
    jbe ScrollFractionReady
    mov eax,18
ScrollFractionReady:
    add esi,eax
ScrollCameraReady:
    cmp esi,cameraPx
    jae ScrollCameraStore
    mov esi,cameraPx
ScrollCameraStore:
    mov cameraPx,esi
    mov eax,esi
    xor edx,edx
    mov ecx,TILE_HEIGHT
    div ecx
    mov offsetY,edx
    movzx ebx,currentLevel
    dec ebx
    invoke SelectObject,srcDC,bitmaps[ebx*4]
    cmp offsetY,0
    je ScrollSecondStrip
    mov eax,TILE_HEIGHT
    sub eax,offsetY
    invoke BitBlt,destDC,0,60,800,offsetY,srcDC,0,eax,00CC0020h
ScrollSecondStrip:
    mov eax,TILE_HEIGHT
    sub eax,offsetY
    mov remainingH,eax
    mov eax,60
    add eax,offsetY
    mov destY,eax
    invoke BitBlt,destDC,0,destY,800,remainingH,srcDC,0,0,00CC0020h
    ret
DrawScrollingTrack ENDP

; Start marker is drawn once. Three physical checkpoints are shared by all cars.
DrawRaceMarkers PROC USES eax ebx ecx edx esi edi, destDC:DWORD
    LOCAL markY:DWORD
    LOCAL brush:DWORD
    mov eax,cameraPx
    add eax,532
    cmp eax,600
    jge ScrollGateStart
    mov markerRect[4],eax
    add eax,4
    mov markerRect[12],eax
    movzx eax,leftBoundary
    inc eax
    imul eax,9
    sub eax,140
    mov markerRect[0],eax
    movzx eax,rightBoundary
    imul eax,9
    sub eax,140
    mov markerRect[8],eax
    invoke CreateSolidBrush,003E4DE4h
    mov brush,eax
    test eax,eax
    jz ScrollGateStart
    invoke FillRect,destDC,ADDR markerRect,brush
    invoke DeleteObject,brush
ScrollGateStart:
    mov esi,1
ScrollGateLoop:
    mov eax,esi
    imul eax,LAP_LENGTH*19
    neg eax
    add eax,cameraPx
    add eax,WORLD_START*19+38
    cmp eax,600
    jge ScrollGateNext
    cmp eax,42
    jl ScrollGateNext
    mov markY,eax
    movzx edi,leftBoundary
    inc edi
ScrollGateColumn:
    movzx eax,rightBoundary
    cmp edi,eax
    jae ScrollGateNext
    mov ebx,edi
    imul ebx,9
    sub ebx,140
    test edi,1
    jz ScrollGateWhite
    invoke PatBlt,destDC,ebx,markY,9,9,00000042h
    mov eax,markY
    add eax,9
    invoke PatBlt,destDC,ebx,eax,9,9,00FF0062h
    jmp ScrollGateColumnNext
ScrollGateWhite:
    invoke PatBlt,destDC,ebx,markY,9,9,00FF0062h
    mov eax,markY
    add eax,9
    invoke PatBlt,destDC,ebx,eax,9,9,00000042h
ScrollGateColumnNext:
    inc edi
    jmp ScrollGateColumn
ScrollGateNext:
    inc esi
    cmp esi,3
    jbe ScrollGateLoop
    ret
DrawRaceMarkers ENDP

; Draw the current scene onto the memory device context.
RenderScene PROC USES eax ebx ecx edx esi edi, destDC:DWORD, srcDC:DWORD
    LOCAL objX:DWORD
    LOCAL objY:DWORD
    LOCAL printY:DWORD
    LOCAL bitmapIndex:DWORD
    invoke SetBkMode,destDC,1
    cmp screenState,MENU_STATE
    je RenderMenu
    cmp screenState,HELP_STATE
    je RenderHelp
    cmp screenState,NAME_STATE
    je RenderName
    cmp screenState,RESULT_STATE
    je RenderResults
    ; Race, countdown and pause share the same background.
    invoke DrawScrollingTrack,destDC,srcDC
    invoke DrawRaceMarkers,destDC
    xor esi,esi
RenderCoins:
    cmp esi,coinCount
    jae RenderObstacleStart
    cmp coinActive[esi],0
    je RenderCoinNext
    movzx eax,coinX[esi]
    mov objX,eax
    mov eax,coinY[esi*4]
    mov objY,eax
    invoke DrawSprite,destDC,srcDC,7,objX,objY,18,27,24,36
RenderCoinNext:
    inc esi
    jmp RenderCoins
RenderObstacleStart:
    xor esi,esi
RenderObstacles:
    cmp esi,obstacleCount
    jae RenderBoosterStart
    movzx eax,obstacleX[esi]
    mov objX,eax
    mov eax,obstacleY[esi*4]
    mov objY,eax
    invoke DrawSprite,destDC,srcDC,8,objX,objY,18,27,24,36
    inc esi
    jmp RenderObstacles
RenderBoosterStart:
    xor esi,esi
RenderBoosters:
    cmp esi,boosterCount
    jae RenderCPUStart
    cmp boosterActive[esi],0
    je RenderBoosterNext
    movzx eax,boosterX[esi]
    mov objX,eax
    mov eax,boosterY[esi*4]
    mov objY,eax
    invoke DrawSprite,destDC,srcDC,9,objX,objY,18,27,24,36
RenderBoosterNext:
    inc esi
    jmp RenderBoosters
RenderCPUStart:
    xor esi,esi
RenderCPU:
    cmp esi,opponentCount
    jae RenderPlayerSprite
    cmp opponentFinished[esi],1
    je RenderCPUNext
    movzx eax,opponentX[esi]
    mov objX,eax
    mov eax,opponentY[esi*4]
    mov objY,eax
    mov eax,esi
    add eax,3
    mov bitmapIndex,eax
    invoke DrawSprite,destDC,srcDC,bitmapIndex,objX,objY,45,95,48,88
RenderCPUNext:
    inc esi
    jmp RenderCPU
RenderPlayerSprite:
    cmp raceFinished,1
    je RenderHudText
    movzx eax,xPos
    mov objX,eax
    mov eax,yPos
    mov objY,eax
    invoke DrawSprite,destDC,srcDC,2,objX,objY,45,95,48,88
RenderHudText:
    invoke FillRect,destDC,ADDR headerRect,hBgBrush
    invoke PrintLine,destDC,12,7,ADDR hudPlayer,C_CYAN
    invoke PrintLine,destDC,92,7,ADDR playerName,C_CYAN
    invoke PrintLine,destDC,352,7,ADDR hudLevel,C_WHITE
    movzx eax,currentLevel
    invoke PrintNumber,destDC,422,7,eax,C_WHITE
    invoke PrintLine,destDC,452,7,ADDR hudLap,C_WHITE
    invoke PrintNumber,destDC,502,7,currentLap,C_WHITE
    invoke PrintLine,destDC,514,7,ADDR lapTotal,C_WHITE
    invoke PrintLine,destDC,590,7,ADDR hudScore,C_GOLD
    invoke PrintNumber,destDC,668,7,score,C_GOLD
    invoke PrintLine,destDC,12,33,ADDR speedLabel,C_WHITE
    mov eax,maxSpeed
    sub eax,playerSpeed
    inc eax
    invoke PrintNumber,destDC,86,33,eax,C_WHITE
    cmp playerSlowTimer,0
    je HudBoost
    invoke PrintLine,destDC,130,33,ADDR slowLabel,C_RED
HudBoost:
    cmp playerBoostTimer,0
    je HudFinishCheck
    invoke PrintLine,destDC,222,33,ADDR boostLabel,C_CYAN
HudFinishCheck:
    cmp raceFinished,1
    jne HudControls
    invoke PrintLine,destDC,320,33,ADDR waitLabel,C_GREEN
    jmp RenderOverlay
HudControls:
    invoke PrintLine,destDC,520,33,ADDR hudHelp,C_WHITE
RenderOverlay:
    cmp screenState,PAUSE_STATE
    je RenderPause
    cmp screenState,COUNT_STATE
    je RenderCountdown
    jmp RenderSceneDone
RenderPause:
    invoke FillRect,destDC,ADDR pauseRect,hPanelBrush
    invoke PrintLine,destDC,336,237,ADDR pauseTitle,C_GOLD
    invoke PrintLine,destDC,320,282,ADDR pauseHint,C_GREEN
    invoke PrintLine,destDC,292,312,ADDR pauseQuitHint,C_WHITE
    jmp RenderSceneDone
RenderCountdown:
    invoke FillRect,destDC,ADDR countRect,hPanelBrush
    invoke PrintLine,destDC,352,267,ADDR countLabel,C_GOLD
    mov eax,countRemaining
    add eax,999
    xor edx,edx
    mov ebx,1000
    div ebx
    invoke PrintNumber,destDC,394,300,eax,C_WHITE
    jmp RenderSceneDone
RenderMenu:
    invoke FillRect,destDC,ADDR fullRect,hBgBrush
    invoke PrintLine,destDC,312,92,ADDR gameTitle,C_GOLD
    invoke PrintLine,destDC,310,125,ADDR menuSubtitle,C_CYAN
    invoke PrintLine,destDC,245,197,ADDR highScoreText,C_WHITE
    invoke PrintNumber,destDC,410,197,highScore,C_GOLD
    invoke PrintLine,destDC,245,229,ADDR highScoreNameText,C_WHITE
    cmp highScoreName[0],0
    je RenderNoRecord
    invoke PrintLine,destDC,410,229,ADDR highScoreName,C_CYAN
    jmp RenderMenuOptions
RenderNoRecord:
    invoke PrintLine,destDC,410,229,ADDR noRecord,C_CYAN
RenderMenuOptions:
    invoke PrintLine,destDC,310,310,ADDR startOption,C_GREEN
    invoke PrintLine,destDC,310,350,ADDR instructionsOption,C_WHITE
    invoke PrintLine,destDC,310,390,ADDR quitOption,C_RED
    invoke PrintLine,destDC,308,480,ADDR menuPrompt,C_WHITE
    jmp RenderSceneDone
RenderHelp:
    invoke FillRect,destDC,ADDR fullRect,hBgBrush
    invoke PrintLine,destDC,305,45,ADDR instructionsTitle,C_GOLD
    invoke PrintLine,destDC,100,105,ADDR help1,C_WHITE
    invoke PrintLine,destDC,100,137,ADDR help2,C_WHITE
    invoke PrintLine,destDC,100,169,ADDR help3,C_WHITE
    invoke PrintLine,destDC,100,201,ADDR help4,C_WHITE
    invoke PrintLine,destDC,100,251,ADDR help5,C_GOLD
    invoke PrintLine,destDC,100,283,ADDR help6,C_WHITE
    invoke PrintLine,destDC,100,315,ADDR help7,C_WHITE
    invoke PrintLine,destDC,100,365,ADDR help8,C_CYAN
    invoke PrintLine,destDC,100,397,ADDR help9,C_WHITE
    invoke PrintLine,destDC,100,429,ADDR help10,C_WHITE
    ; Show the actual item sprites in the instructions.
    invoke SelectObject,srcDC,bitmaps[28]
    invoke TransparentBlt,destDC,100,466,16,24,srcDC,0,0,24,36,00FF00FFh
    invoke PrintLine,destDC,124,468,ADDR coinLegend,C_GOLD
    invoke SelectObject,srcDC,bitmaps[32]
    invoke TransparentBlt,destDC,255,466,16,24,srcDC,0,0,24,36,00FF00FFh
    invoke PrintLine,destDC,279,468,ADDR obstacleLegend,C_WHITE
    invoke SelectObject,srcDC,bitmaps[36]
    invoke TransparentBlt,destDC,450,466,16,24,srcDC,0,0,24,36,00FF00FFh
    invoke PrintLine,destDC,474,468,ADDR boosterLegend,C_CYAN
    invoke PrintLine,destDC,275,530,ADDR helpBack,C_GREEN
    jmp RenderSceneDone
RenderName:
    invoke FillRect,destDC,ADDR fullRect,hBgBrush
    invoke PrintLine,destDC,295,110,ADDR nameTitle,C_GOLD
    invoke PrintLine,destDC,210,225,ADDR nameHint,C_WHITE
    invoke PrintLine,destDC,210,270,ADDR playerName,C_CYAN
    mov eax,nameLength
    imul eax,11
    add eax,210
    invoke PrintLine,destDC,eax,270,ADDR nameCursor,C_CYAN
    invoke PrintLine,destDC,210,400,ADDR enterHint,C_GREEN
    jmp RenderSceneDone
RenderResults:
    invoke FillRect,destDC,ADDR fullRect,hBgBrush
    invoke PrintLine,destDC,300,45,ADDR resultTitle,C_GOLD
    invoke PrintLine,destDC,45,96,ADDR resultName,C_CYAN
    invoke PrintLine,destDC,130,96,ADDR playerName,C_CYAN
    invoke PrintLine,destDC,620,96,ADDR resultLevel,C_CYAN
    movzx eax,currentLevel
    invoke PrintNumber,destDC,690,96,eax,C_CYAN
    invoke PrintLine,destDC,45,145,ADDR leaderboardTitle,C_GOLD
    invoke PrintLine,destDC,345,145,ADDR leaderboardScoreText,C_GOLD
    invoke PrintLine,destDC,430,145,ADDR statisticsTitle,C_GOLD
    xor esi,esi
LeaderboardPaintLoop:
    cmp esi,5
    jae ResultStats
    mov eax,esi
    imul eax,32
    add eax,184
    mov printY,eax
    mov eax,esi
    inc eax
    invoke PrintNumber,destDC,45,printY,eax,C_WHITE
    cmp finishOrder[esi],0
    jne ResultOpponent
    invoke PrintLine,destDC,75,printY,ADDR playerName,C_GREEN
    invoke PrintNumber,destDC,345,printY,score,C_GREEN
    jmp LeaderboardPaintNext
ResultOpponent:
    invoke PrintLine,destDC,75,printY,ADDR opponentText,C_WHITE
    movzx eax,finishOrder[esi]
    invoke PrintNumber,destDC,184,printY,eax,C_WHITE
    movzx eax,finishOrder[esi]
    mov eax,opponentScores[eax*4-4]
    invoke PrintNumber,destDC,345,printY,eax,C_WHITE
LeaderboardPaintNext:
    inc esi
    jmp LeaderboardPaintLoop
ResultStats:
    invoke PrintLine,destDC,430,184,ADDR coinsText,C_WHITE
    invoke PrintNumber,destDC,670,184,coinsCollected,C_WHITE
    invoke PrintLine,destDC,430,216,ADDR obstacleHitsText,C_WHITE
    invoke PrintNumber,destDC,670,216,obstacleHits,C_WHITE
    invoke PrintLine,destDC,430,248,ADDR collisionText,C_WHITE
    invoke PrintNumber,destDC,670,248,carCollisions,C_WHITE
    invoke PrintLine,destDC,430,280,ADDR boundaryText,C_WHITE
    invoke PrintNumber,destDC,670,280,boundaryHits,C_WHITE
    invoke PrintLine,destDC,430,312,ADDR penaltiesText,C_WHITE
    invoke PrintNumber,destDC,670,312,totalPenalties,C_RED
    invoke PrintLine,destDC,430,344,ADDR boostersText,C_WHITE
    invoke PrintNumber,destDC,670,344,boostersCollected,C_WHITE
    invoke PrintLine,destDC,45,388,ADDR rankText,C_GREEN
    invoke PrintNumber,destDC,225,388,playerRank,C_GREEN
    invoke PrintLine,destDC,45,419,ADDR bonusText,C_GREEN
    invoke PrintNumber,destDC,225,419,positionBonus,C_GREEN
    invoke PrintLine,destDC,430,388,ADDR hudScore,C_GOLD
    invoke PrintNumber,destDC,670,388,score,C_GOLD
    invoke PrintLine,destDC,430,419,ADDR highScoreText,C_GOLD
    invoke PrintNumber,destDC,670,419,highScore,C_GOLD
    cmp saveFailed,0
    je ResultMenuPaint
    invoke PrintLine,destDC,45,451,ADDR scoreWarning,C_RED
ResultMenuPaint:
    cmp currentLevel,1
    jne ResultAllComplete
    invoke PrintLine,destDC,45,492,ADDR nextLevelText,C_GREEN
    jmp ResultOtherOptions
ResultAllComplete:
    invoke PrintLine,destDC,45,492,ADDR allLevelsComplete,C_GREEN
ResultOtherOptions:
    invoke PrintLine,destDC,340,492,ADDR raceAgainText,C_WHITE
    invoke PrintLine,destDC,615,492,ADDR cancelText,C_RED
    invoke PrintLine,destDC,220,550,ADDR resultHint,C_WHITE
RenderSceneDone:
    ret
RenderScene ENDP

; -------------------- Windows message loop and double-buffered paint --------------------
WndProc PROC USES ebx esi edi, hwnd:DWORD,uMsg:DWORD,wParam:DWORD,lParam:DWORD
    LOCAL paintDC:DWORD
    LOCAL sourceDC:DWORD
    LOCAL frameDC:DWORD
    LOCAL frameBitmap:DWORD
    LOCAL oldFrameBitmap:DWORD
    LOCAL originalBitmap:DWORD
    LOCAL originalFont:DWORD
    LOCAL clientRect[4]:DWORD
    LOCAL displayW:DWORD
    LOCAL displayH:DWORD
    LOCAL displayX:DWORD
    LOCAL displayY:DWORD

    cmp uMsg,000Fh
    je PaintWindow
    cmp uMsg,0113h
    je TimerTick
    cmp uMsg,0102h
    je CharacterInput
    cmp uMsg,0014h
    je SkipErase
    cmp uMsg,0005h
    je ResizeWindow
    cmp uMsg,0002h
    je CloseWindow
    invoke DefWindowProcA,hwnd,uMsg,wParam,lParam
    ret
TimerTick:
    cmp wParam,1
    jne WindowHandled
    cmp screenState,COUNT_STATE
    je ActiveTick
    cmp screenState,RACE_STATE
    jne WindowHandled
ActiveTick:
    call TickGame
    invoke InvalidateRect,hwnd,0,0
    jmp WindowHandled
CharacterInput:
    invoke HandleInput,wParam,lParam
    cmp hWindow,0
    je WindowHandled
    invoke InvalidateRect,hwnd,0,0
    jmp WindowHandled
ResizeWindow:
    invoke InvalidateRect,hwnd,0,0
    jmp WindowHandled
SkipErase:
    mov eax,1
    ret
PaintWindow:
    invoke BeginPaint,hwnd,ADDR paintBuffer
    mov paintDC,eax
    mov sourceDC,0
    mov frameDC,0
    mov frameBitmap,0
    mov oldFrameBitmap,0
    mov originalBitmap,0
    mov originalFont,0
    invoke CreateCompatibleDC,paintDC
    mov sourceDC,eax
    test eax,eax
    jz PaintCleanup
    invoke CreateCompatibleDC,paintDC
    mov frameDC,eax
    test eax,eax
    jz PaintCleanup
    invoke CreateCompatibleBitmap,paintDC,800,600
    mov frameBitmap,eax
    test eax,eax
    jz PaintCleanup
    invoke SelectObject,frameDC,frameBitmap
    test eax,eax
    jz PaintCleanup
    mov oldFrameBitmap,eax
    invoke SelectObject,sourceDC,bitmaps[0]
    test eax,eax
    jz PaintCleanup
    mov originalBitmap,eax
    cmp hGameFont,0
    je RenderFrame
    invoke SelectObject,frameDC,hGameFont
    mov originalFont,eax
RenderFrame:
    invoke RenderScene,frameDC,sourceDC
    invoke GetClientRect,hwnd,ADDR clientRect
    test eax,eax
    jz PaintCleanup
    mov esi,clientRect[8]
    mov edi,clientRect[12]
    test esi,esi
    jz PaintCleanup
    test edi,edi
    jz PaintCleanup
    ; Preserve the 4:3 canvas aspect ratio when maximizing.
    mov eax,esi
    imul eax,600
    mov ebx,edi
    imul ebx,800
    cmp eax,ebx
    ja FitByHeight
    mov displayW,esi
    xor edx,edx
    mov ebx,800
    div ebx
    mov displayH,eax
    jmp FitCenter
FitByHeight:
    mov displayH,edi
    mov eax,edi
    imul eax,800
    xor edx,edx
    mov ebx,600
    div ebx
    mov displayW,eax
FitCenter:
    mov eax,esi
    sub eax,displayW
    shr eax,1
    mov displayX,eax
    mov eax,edi
    sub eax,displayH
    shr eax,1
    mov displayY,eax
    ; Clear only the letterbox margins, never the game image.
    invoke PatBlt,paintDC,0,0,displayX,edi,00000042h
    mov eax,displayX
    add eax,displayW
    mov ebx,esi
    sub ebx,eax
    invoke PatBlt,paintDC,eax,0,ebx,edi,00000042h
    invoke PatBlt,paintDC,displayX,0,displayW,displayY,00000042h
    mov eax,displayY
    add eax,displayH
    mov ebx,edi
    sub ebx,eax
    invoke PatBlt,paintDC,displayX,eax,displayW,ebx,00000042h
    invoke SetStretchBltMode,paintDC,3
    invoke StretchBlt,paintDC,displayX,displayY,displayW,displayH,frameDC,0,0,800,600,00CC0020h
PaintCleanup:
    cmp originalBitmap,0
    je FreeSourceDC
    invoke SelectObject,sourceDC,originalBitmap
FreeSourceDC:
    cmp sourceDC,0
    je RestoreFrameFont
    invoke DeleteDC,sourceDC
RestoreFrameFont:
    cmp originalFont,0
    je RestoreFrame
    invoke SelectObject,frameDC,originalFont
RestoreFrame:
    cmp oldFrameBitmap,0
    je FreeFrameDC
    invoke SelectObject,frameDC,oldFrameBitmap
FreeFrameDC:
    cmp frameDC,0
    je FreeFrameBitmap
    invoke DeleteDC,frameDC
FreeFrameBitmap:
    cmp frameBitmap,0
    je FinishPaint
    invoke DeleteObject,frameBitmap
FinishPaint:
    invoke EndPaint,hwnd,ADDR paintBuffer
    jmp WindowHandled
CloseWindow:
    invoke PlayEffect,0
    invoke KillTimer,hwnd,1
    mov hWindow,0
    invoke PostQuitMessage,0
WindowHandled:
    xor eax,eax
    ret
WndProc ENDP

END main
