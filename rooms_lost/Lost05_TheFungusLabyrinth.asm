;===========================================================================
; Lost05_TheFungusLabyrint.asm
;
; Lost in the Mine - Lost05_TheFungusLabyrint (1024 Bytes totali esatti)
;
; Lost05_TheFungusLabyrinthLayout            Size 512 Byte, Offset   0
; Lost05_TheFungusLabyrinthTile              Size  32 Byte, Offset 512
; Lost05_TheFungusLabyrinthBackground        Size   9 Byte, Offset 544
; Lost05_TheFungusLabyrinthFloor             Size   9 Byte, Offset 553
; Lost05_TheFungusLabyrinthCrumblingFloor    Size   9 Byte, Offset 562
; Lost05_TheFungusLabyrinthWall              Size   9 Byte, Offset 571
; Lost05_TheFungusLabyrinthConveyor          Size   9 Byte, Offset 580
; Lost05_TheFungusLabyrinthNasty1            Size   9 Byte, Offset 589
; Lost05_TheFungusLabyrinthNasty2            Size   9 Byte, Offset 598
; Lost05_TheFungusLabyrinthExtra             Size   9 Byte, Offset 607
; Lost05_TheFungusLabyrinthWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost05_TheFungusLabyrinthConveyorData      Size   4 Byte, Offset 623
; Lost05_TheFungusLabyrinthBorderColor       Size   1 Byte, Offset 627
; Lost05_TheFungusLabyrinthApexPause         Size   1 Byte, Offset 628
; Lost05_TheFungusLabyrinthLocationColorItems Size 26 Byte, Offset 629
; Lost05_TheFungusLabyrinthPortal            Size  37 Byte, Offset 655
; Lost05_TheFungusLabyrinthItemGraphic       Size   8 Byte, Offset 692
; Lost05_TheFungusLabyrinthInitialAir        Size   1 Byte, Offset 700
; Lost05_TheFungusLabyrinthGameClock         Size   1 Byte, Offset 701
; Lost05_TheFungusLabyrinthHorizontalGuardians Size 29 Byte, Offset 702
; Lost05_TheFungusLabyrinthAirSpeed          Size   1 Byte, Offset 731
; Lost05_TheFungusLabyrinthUnused2           Size   1 Byte, Offset 732
; Lost05_TheFungusLabyrinthVGuardians        Size   1 Byte, Offset 733
; Lost05_TheFungusLabyrinthUnused3           Size   2 Byte, Offset 734
; Lost05_TheFungusLabyrinthGraphicElement    Size  32 Byte, Offset 736
; Lost05_TheFungusLabyrinthGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost05_TheFungusLabyrinthLayout:
	; Riga 0
	DEFB  13,  0,  0,  0,  0,  0,  0,  0
	DEFB   4,  6,  5,  0,  0,  0,  0,  0
	DEFB   0, 67, 67, 67, 67, 67, 67, 67
	DEFB  67, 67, 67, 67, 67, 67, 67, 67
	; Riga 1
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 2
	DEFB  67,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  3
	DEFB   3, 22, 67, 67, 67, 67, 67, 67
	DEFB  67, 67, 67, 67, 67, 67, 67, 67
	; Riga 3
	DEFB  67,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 4
	DEFB  67,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 5
	DEFB  22,  3,  3,  3,  0,  0, 67,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  3,  3, 22, 67, 67, 67
	DEFB   0,  0,  0,  0,  0,  0,  0, 22
	; Riga 6
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  0,  0, 22,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 7
	DEFB  22,  0,  0,  0,  0,  0, 67, 67
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  0,  0, 22,  0,  3,  3
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 8
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0, 22,  3,  3, 22,  0,  0,  0
	DEFB   3, 67, 67, 67, 67, 67, 67, 67
	; Riga 9
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0, 67, 67, 67, 67,  0,  0
	DEFB   0,  0,  0,  0, 22,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 10
	DEFB  22, 67, 67,  0,  0, 67, 67, 67
	DEFB  67, 67,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  3,  3,  0,  0,  4
	DEFB   6,  5,  0,  0,  0,  0,  0, 67
	; Riga 11
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 67
	; Riga 12
	DEFB  22, 67, 67, 67, 67, 67, 67,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 22
	; Riga 13
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0, 67, 67, 67, 22,  3
	DEFB   3, 22,  3,  3,  3,  3,  3,  3
	DEFB   3,  0,  0,  0,  0,  0,  3, 22
	; Riga 14
	DEFB  22,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0, 22,  0
	DEFB   0, 22,  0,  3,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 22
	; Riga 15
	DEFB  22, 22, 22, 22, 22, 22, 22, 22
	DEFB  22, 22, 22, 22, 22, 22, 22, 22
	DEFB  22, 22, 22, 22, 22, 22, 22, 22
	DEFB  22, 22, 22, 22, 22, 22, 22, 22

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost05_TheFungusLabyrinthTile:
	DEFM "      The Fungus Labyrinth      "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost05_TheFungusLabyrinthBackground:
	DEFB   0,   0,  0,  0,  0,  0,  0,  0,  0

Lost05_TheFungusLabyrinthFloor:
	DEFB  67, 255,255,219,110,197, 64,  0,  0

Lost05_TheFungusLabyrinthCrumblingFloor:
	DEFB   3, 255, 85, 85,170,170, 84, 40, 16

Lost05_TheFungusLabyrinthWall:
	DEFB  22,  34,255,136,255, 34,255,136,255

Lost05_TheFungusLabyrinthConveyor:
	DEFB  70, 240,102,240,170,  0,  0,  0,  0

Lost05_TheFungusLabyrinthNasty1:
	DEFB   4,   0,  0,  7, 31, 63,127, 68,  0

Lost05_TheFungusLabyrinthNasty2:
	DEFB   5,   0,  0,224,248,252,254, 34,  0

Lost05_TheFungusLabyrinthExtra:
	DEFB   6,  24, 60,255,255,255,255, 36,102

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost05_TheFungusLabyrinthWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB   0                              ; Animation frame
	DEFB   0                              ; Direction
	DEFB   0                              ; Airborne status
	DEFW 23970                            ; AttrAddr
	DEFB   0                              ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost05_TheFungusLabyrinthConveyorData:
	DEFB   1                                ; Direzione
	DEFW 30898                            ; Locazione VRAM Spectrum
	DEFB  11                                ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost05_TheFungusLabyrinthBorderColor:
	DEFB   2                                ; Colore bordo MSX

Lost05_TheFungusLabyrinthApexPause:
	DEFB   0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost05_TheFungusLabyrinthLocationColorItems:
	DEFB   3                                ; Item 1 Attr
	DEFW 23663                              ; AttrAddr
	DEFB  96, 255
	DEFB   4                                ; Item 2 Attr
	DEFW 23792                              ; AttrAddr
	DEFB  96, 255
	DEFB   5                                ; Item 3 Attr
	DEFW 23746                              ; AttrAddr
	DEFB  96, 255
	DEFB   6                                ; Item 4 Attr
	DEFW 23997                              ; AttrAddr
	DEFB 104, 255
	DEFB   3                                ; Item 5 Attr
	DEFW 23738                              ; AttrAddr
	DEFB  96, 255
	DEFB 255                                ; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost05_TheFungusLabyrinthPortal:
	DEFB  20                               ; Attributo colore
	DEFB 255,255,128,  1,128,  1,128,  1
	DEFB 128, 13,146, 13,171, 17,169,161
	DEFB 144,193,144,193,144,241,145,157
	DEFB 145,129,146,129,146,129,255,255
	DEFW 23983                            ; AttrAddr
	DEFW 26799                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost05_TheFungusLabyrinthItemGraphic:
	DEFB   4, 10, 17, 10,  4, 40,144, 96

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost05_TheFungusLabyrinthInitialAir:
	DEFB  63                               ; Riserva aria

Lost05_TheFungusLabyrinthGameClock:
	DEFB 128                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost05_TheFungusLabyrinthHorizontalGuardians:
	DEFB  68							; Guardiano 1: Attr
	DEFW 23977						; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB   7							; Frame iniziale
	DEFB 161							; Min Col limit
	DEFB 169							; Max Col limit
	DEFB 198							; Guardiano 2: Attr
	DEFW 23915						; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB   0							; Frame iniziale
	DEFB 107							; Min Col limit
	DEFB 111							; Max Col limit
	DEFB   0,  0,  0,  0,  0,  0,  0			; Guardiano 3 (inutilizzato)
	DEFB   5							; Guardiano 4: Attr
	DEFW 23769						; Start AttrAddr
	DEFB  96							; Anim mask
	DEFB   0							; Frame iniziale
	DEFB 217							; Min Col limit
	DEFB 220							; Max Col limit
	DEFB 255							; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost05_TheFungusLabyrinthAirSpeed:
	DEFB   0                                ; Air speed preset standard

Lost05_TheFungusLabyrinthUnused2:
	DEFB   0                                ; Riserva

Lost05_TheFungusLabyrinthVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost05_TheFungusLabyrinthUnused3:
	DEFB   0,   0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost05_TheFungusLabyrinthGraphicElement:
	DEFB  76,  0,  0,204, 51,  0,  0,  0
	DEFB   0, 82,  0,240, 15,  0,240, 15
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost05_TheFungusLabyrinthGraphicGuardian:
	; Frame 0 (Movimento verso destra - fase 0)
	DEFB   4, 48,  4, 48,  6, 64,  2,128
	DEFB   3,  0,  5,128,  9, 96,  9,  0
	DEFB   9,  0,255,252, 48, 48, 72, 72
	DEFB 164,164,148,148, 72, 72, 48, 48
	; Frame 1 (Movimento verso destra - fase 1)
	DEFB   2, 24,  2, 24,  3, 32,  1, 64
	DEFB   1,128,  2,192,  4,176,  4,128
	DEFB   4,128,127,254, 24, 24, 36, 36
	DEFB  74, 74, 82, 82, 36, 36, 24, 24
	; Frame 2 (Movimento verso destra - fase 2)
	DEFB   2, 24,  2, 24,  3, 32,  1, 64
	DEFB   1,128,  2,192,  4,176,  4,128
	DEFB   4,128,127,254, 24, 24, 36, 36
	DEFB  82, 82, 74, 74, 36, 36, 24, 24
	; Frame 3 (Movimento verso destra - fase 3)
	DEFB   1, 12,  1, 12,  1,144,  0,160
	DEFB   0,192,  1, 96,  2, 88,  2, 64
	DEFB   2, 64, 63,255, 12, 12, 18, 18
	DEFB  37, 37, 41, 41, 18, 18, 12, 12
	; Frame 4 (Movimento verso sinistra - fase 3)
	DEFB  48,128, 48,128,  9,128,  5,  0
	DEFB   3,  0,  6,128, 26, 64,  2, 64
	DEFB   2, 64,255,252, 48, 48, 72, 72
	DEFB 164,164,148,148, 72, 72, 48, 48
	; Frame 5 (Movimento verso sinistra - fase 2)
	DEFB  24, 64, 24, 64,  4,192,  2,128
	DEFB   1,128,  3, 64, 13, 32,  1, 32
	DEFB   1, 32,127,254, 24, 24, 36, 36
	DEFB  74, 74, 82, 82, 36, 36, 24, 24
	; Frame 6 (Movimento verso sinistra - fase 1)
	DEFB  24, 64, 24, 64,  4,192,  2,128
	DEFB   1,128,  3, 64, 13, 32,  1, 32
	DEFB   1, 32,127,254, 24, 24, 36, 36
	DEFB  82, 82, 74, 74, 36, 36, 24, 24
	; Frame 7 (Movimento verso sinistra - fase 0)
	DEFB  12, 32, 12, 32,  2, 96,  1, 64
	DEFB   0,192,  1,160,  6,144,  0,144
	DEFB   0,144, 63,255, 12, 12, 18, 18
	DEFB  37, 37, 41, 41, 18, 18, 12, 12
