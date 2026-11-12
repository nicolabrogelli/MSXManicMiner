;===========================================================================
; constants.asm - Constants for Manic Miner MSX1
;===========================================================================

; --- MSX Hardware I/O Ports ---
VDP_DATA:       EQU $98         ; VDP VRAM data port (Read/Write)
VDP_CMD:        EQU $99         ; VDP Command/Status register port
PSG_REG:        EQU $A0         ; PSG Register select
PSG_DATA_WR:    EQU $A1         ; PSG Register write
PSG_DATA_RD:    EQU $A2         ; PSG Register read
PPI_PORT_A:     EQU $A8         ; Primary slot selection register
PPI_PORT_B:     EQU $A9         ; Keyboard matrix read
PPI_PORT_C:     EQU $AA         ; Keyboard row select (lower 4 bits)

; --- VRAM Addresses for SCREEN 2 (Graphics Mode 2) ---
VRAM_PGT:       EQU $0000       ; Pattern Generator Table (3 banchi da 256 char x 8 byte = 6144B)
VRAM_PNT:       EQU $1800       ; Pattern Name Table (32x24 = 768 byte)
VRAM_PCT:       EQU $2000       ; Pattern Color Table (3 banchi da 256 char x 8 byte = 6144B)
VRAM_SAT:       EQU $1B00       ; Sprite Attribute Table (32 sprite x 4 byte = 128B)
VRAM_SPT:       EQU $3800       ; Sprite Pattern Table (2048B)

; --- Color Mapping: ZX Spectrum (0..7) ---
BLACK:          EQU $00
NONE:           EQU $00
BLUE:           EQU $01
RED:            EQU $02
MAGENTA:        EQU $03
GREEN:          EQU $04
CYAN:           EQU $05
YELLOW:         EQU $06
WHITE:          EQU $07

BLUE_FLASH:     EQU $C1
RED_FLASH:      EQU $C2
MAGENTA_FLASH:  EQU $C3
GREEN_FLASH:    EQU $C4
CYAN_FLASH:     EQU $C5
YELLOW_FLASH:   EQU $C6
WHITE_FLASH:    EQU $C7

; --- TMS9918A MSX Palette (0..15) ---
MSX_TRANSPARENT:    EQU 0
MSX_BLACK:          EQU 1
MSX_MEDIUM_GREEN:   EQU 2
MSX_LIGHT_GREEN:    EQU 3
MSX_DARK_BLUE:      EQU 4
MSX_LIGHT_BLUE:     EQU 5
MSX_DARK_RED:       EQU 6
MSX_CYAN:           EQU 7
MSX_MEDIUM_RED:     EQU 8
MSX_LIGHT_RED:      EQU 9
MSX_DARK_YELLOW:    EQU 10
MSX_LIGHT_YELLOW:   EQU 11
MSX_DARK_GREEN:     EQU 12
MSX_MAGENTA:        EQU 13
MSX_GRAY:           EQU 14
MSX_WHITE:          EQU 15

; --- Game Settings ---
INITIAL_LIVES:      EQU 7
TOTAL_ROOMS:        EQU 20
NUM_ROOMS:          EQU 20
NUM_ROOMS_LOST:     EQU 16
NUM_ROOMS_CLASSIC:  EQU 20
BLOCK:              EQU $FF
TOTAL_ITEMS:        EQU 5

; Limiti schermo del Player
PLAYER_MIN_X:       EQU 5
PLAYER_MAX_X:       EQU 245

; Offsets all'interno della struttura dati della Stanza Manic Miner (1024 byte)
OFFSET_LAYOUT:           EQU 0    ; 512 byte (16 righe x 32 colonne)
OFFSET_ROOM_NAME:        EQU 512  ; 32 byte nome stanza
OFFSET_TILES:            EQU 544  ; 72 byte (8 definizioni tile x 9 byte)
OFFSET_BG:               EQU 544  ; Tile 0: Sfondo
OFFSET_FLOOR:            EQU 553  ; Tile 1: Pavimento
OFFSET_CRUMBLING:        EQU 562  ; Tile 2: Pavimento sgretolabile
OFFSET_WALL:             EQU 571  ; Tile 3: Muro
OFFSET_CONVEYOR:         EQU 580  ; Tile 4: Nastro trasportatore
OFFSET_NASTY1:           EQU 589  ; Tile 5: Nasty 1
OFFSET_NASTY2:           EQU 598  ; Tile 6: Nasty 2
OFFSET_EXTRA_TILE:       EQU 607  ; Tile 7: Extra
OFFSET_POS_WILLY:        EQU 616  ; 7 byte pos/aspetto iniziale Willy
OFFSET_CONVEYOR_DATA:    EQU 623  ; 4 byte conveyor (dir, addr, len)
OFFSET_BORDER_COLOR:     EQU 627  ; 1 byte colore bordo
OFFSET_APEX_PAUSE:       EQU 628  ; 1 byte pausa all'apice salto verticale
OFFSET_ITEMS:            EQU 629  ; 26 byte item (fino a 5 x 5B + $FF)
OFFSET_PORTAL:           EQU 655  ; 37 byte portale
OFFSET_ITEM_GRAPHIC:     EQU 692  ; 8 byte bitmap grafica item
OFFSET_INITIAL_AIR:      EQU 700  ; 1 byte aria iniziale
OFFSET_GAME_CLOCK:       EQU 701  ; 1 byte orologio
OFFSET_H_GUARDIANS:      EQU 702  ; 29 byte guardiani orizzontali (4 x 7B + $FF)
OFFSET_AIR_SPEED:        EQU 731  ; 1 byte ampiezza parabola salto
OFFSET_AIR_DEPLETE_RATE: EQU 732  ; 1 byte velocità consumo aria (0 = default DEFAULT_AIR_DEPLETE_RATE)
OFFSET_UNUSED2:          EQU 732  ; alias retrocompatibilità
OFFSET_V_GUARDIANS:      EQU 733  ; 1 byte terminatore / guardiani verticali
OFFSET_UNUSED3:          EQU 734  ; 2 byte di riserva
OFFSET_EXTRA_GRAPHIC:    EQU 736  ; 32 byte grafica extra
OFFSET_GUARDIAN_GRAPHICS: EQU 768 ; 256 byte sprite guardiani stanza (8 frame 16x16)
ROOM_SIZE:               EQU 1024 ; Dimensione stanza Manic Miner

; ID Guardiani / Nemici
LAMETTA:        EQU 0
SEGA:           EQU 1
UCCELLO:        EQU 2
RADAR:          EQU 3
UOVO:           EQU 4
UFO:            EQU 5
FACCIA:         EQU 6
SCIMMIA:        EQU 7
ROBOT:          EQU 8
PALLA:          EQU 9
DOUBLE_BALL:    EQU 10
SOLDATO:        EQU 11
MAIALE:         EQU 12
CANGURO:        EQU 13
FIORE:          EQU 14
FACCIA_PALLA:   EQU 15
CANDELABRO:     EQU 16
FRECCIA:        EQU 17
TRONCHESE:      EQU 18
PERISCOPIO:     EQU 19
NONNINO:        EQU 20
PARRUCCA:       EQU 21
FRATE:          EQU 22
FACE_HL:        EQU 23
FACE_HR:        EQU 24
FACE_LL:        EQU 25
FACE_LR:        EQU 26
PINZA_GHIACCIO: EQU 27
RUOTA:          EQU 28
SALIERA:        EQU 29
GELATO:         EQU 30
PINGUINO:       EQU 31
MURO:           EQU 32
DIAVOLETTO:     EQU 33
VECCHIA:        EQU 34
PIEDE:          EQU 35
CHIP:           EQU 36
IPNOSI:         EQU 37
SWISSARMKIFE:   EQU 38
BOTTE:          EQU 39
ONDA:           EQU 40
PALAZZO:        EQU 41

; --- Modalità di Gioco ---
GAME_MODE_LOST_IN_THE_MINE: EQU 0
GAME_MODE_MANIC_MINER:      EQU 1
GAME_MODE_MANIC_MINER_BW:   EQU 2

