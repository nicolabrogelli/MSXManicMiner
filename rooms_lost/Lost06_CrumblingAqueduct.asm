;===========================================================================
; Lost06_CrumblingAqueduc.asm
;
; Lost in the Mine - Lost06_CrumblingAqueduc (1024 Bytes totali esatti)
;
; Lost06_CrumblingAqueductLayout            Size 512 Byte, Offset   0
; Lost06_CrumblingAqueductTile              Size  32 Byte, Offset 512
; Lost06_CrumblingAqueductBackground        Size   9 Byte, Offset 544
; Lost06_CrumblingAqueductFloor             Size   9 Byte, Offset 553
; Lost06_CrumblingAqueductCrumblingFloor    Size   9 Byte, Offset 562
; Lost06_CrumblingAqueductWall              Size   9 Byte, Offset 571
; Lost06_CrumblingAqueductConveyor          Size   9 Byte, Offset 580
; Lost06_CrumblingAqueductNasty1            Size   9 Byte, Offset 589
; Lost06_CrumblingAqueductNasty2            Size   9 Byte, Offset 598
; Lost06_CrumblingAqueductExtra             Size   9 Byte, Offset 607
; Lost06_CrumblingAqueductWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost06_CrumblingAqueductConveyorData      Size   4 Byte, Offset 623
; Lost06_CrumblingAqueductBorderColor       Size   1 Byte, Offset 627
; Lost06_CrumblingAqueductApexPause         Size   1 Byte, Offset 628
; Lost06_CrumblingAqueductLocationColorItems Size 26 Byte, Offset 629
; Lost06_CrumblingAqueductPortal            Size  37 Byte, Offset 655
; Lost06_CrumblingAqueductItemGraphic       Size   8 Byte, Offset 692
; Lost06_CrumblingAqueductInitialAir        Size   1 Byte, Offset 700
; Lost06_CrumblingAqueductGameClock         Size   1 Byte, Offset 701
; Lost06_CrumblingAqueductHorizontalGuardians Size 29 Byte, Offset 702
; Lost06_CrumblingAqueductAirSpeed          Size   1 Byte, Offset 731
; Lost06_CrumblingAqueductUnused2           Size   1 Byte, Offset 732
; Lost06_CrumblingAqueductVGuardians        Size   1 Byte, Offset 733
; Lost06_CrumblingAqueductUnused3           Size   2 Byte, Offset 734
; Lost06_CrumblingAqueductGraphicElement    Size  32 Byte, Offset 736
; Lost06_CrumblingAqueductGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost06_CrumblingAqueductLayout:
	; Riga 0
	DEFB   7, 77, 77, 77, 77, 77, 77, 77
	DEFB  77, 77, 77, 77, 77, 77, 77, 77
	DEFB  77, 77, 77, 77, 77, 77, 77, 77
	DEFB  77, 77, 77, 77, 77, 77, 77, 77
	; Riga 1
	DEFB  77,  2,  2,  2,  2,  2,  2, 22
	DEFB   2,  2,  2,  2,  2,  2, 77,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 77
	; Riga 2
	DEFB  77,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2, 22,  2,  2,  2, 77,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 77
	; Riga 3
	DEFB  77,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2, 77,  2
	DEFB   2,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2, 22
	; Riga 4
	DEFB  77,  2,  2,  2, 22,  2,  2,  2
	DEFB  70, 70, 70,  2,  2,  2,  2,  2
	DEFB   2,  2,  0,  0,  0,  0,  0,  0
	DEFB   5,  0,  0,  0,  0,  0,  2, 22
	; Riga 5
	DEFB  77,  2,  2,  2,  2, 22,  2,  2
	DEFB   2,  2,  2,  2, 70,  2,  2, 22
	DEFB   2, 70, 70,  2,  2,  2,  2,  2
	DEFB   2,  0,  0,  0,  0,  0,  2, 22
	; Riga 6
	DEFB  77,  2,  2,  2, 22,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2,  2
	DEFB  22, 77,  2,  0,  0,  0,  5,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 22
	; Riga 7
	DEFB  77,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2, 77,  2,  2,  2
	DEFB   2, 77,  2,  0,  0,  0,  5,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 22
	; Riga 8
	DEFB  77, 70,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0, 77,  2,  2,  2
	DEFB   2, 77,  2,  2,  2,  0,  5,  0
	DEFB   0,  0,  2,  2,  2,  2,  2, 22
	; Riga 9
	DEFB  77, 22,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0, 77, 77, 77,  2
	DEFB   2,  2, 77,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2, 77
	; Riga 10
	DEFB  77,  0,  0, 77, 77, 77, 77, 77
	DEFB  77, 77, 70, 70,  2,  2, 77,  2
	DEFB   2,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2, 77
	; Riga 11
	DEFB  77,  2,  2,  2, 22,  2,  2,  2
	DEFB   2,  2, 70,  2,  2,  2, 77,  2
	DEFB   2,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2, 77
	; Riga 12
	DEFB  77,  2,  2,  2,  2,  2,  2, 22
	DEFB   2,  2,  2,  2,  2,  2, 77,  2
	DEFB   2,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  2, 77
	; Riga 13
	DEFB  77,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2, 77,  2
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 77
	; Riga 14
	DEFB  77,  2,  2,  2,  2,  2,  2,  2
	DEFB   2,  2,  2,  2,  2,  2,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0, 77
	; Riga 15
	DEFB  77, 77, 77, 77, 22, 77, 77, 77
	DEFB  77, 77, 22,  4,  4,  4,  4,  4
	DEFB   4,  4,  4,  4,  4,  4,  4,  4
	DEFB   4,  4,  4,  4,  4,  4,  4, 77

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost06_CrumblingAqueductTile:
	DEFM "       Crumbling Aqueduct       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost06_CrumblingAqueductBackground:
	DEFB   0,   0,  0,  0,  0,  0,  0,  0,  0

Lost06_CrumblingAqueductFloor:
	DEFB  70, 255,255,219,110,197, 64,  0,  0

Lost06_CrumblingAqueductCrumblingFloor:
	DEFB   2, 255,170, 85,170, 85,170, 85,170

Lost06_CrumblingAqueductWall:
	DEFB  77,  34,255,136,255, 34,255,136,255

Lost06_CrumblingAqueductConveyor:
	DEFB   4, 244,102,244,  0,  0,  0,  0,  0

Lost06_CrumblingAqueductNasty1:
	DEFB   5,  68, 40,148, 81, 53,214, 88, 16

Lost06_CrumblingAqueductNasty2:
	DEFB  22, 165, 66, 60,219, 60,126,165, 36

Lost06_CrumblingAqueductExtra:
	DEFB   0,   0,  0,  0,  0,  0,  0,  0,  0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost06_CrumblingAqueductWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB   0                              ; Animation frame
	DEFB   0                              ; Direction
	DEFB   0                              ; Airborne status
	DEFW 23970                            ; AttrAddr
	DEFB   0                              ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost06_CrumblingAqueductConveyorData:
	DEFB   0                                ; Direzione
	DEFW 28839                            ; Locazione VRAM Spectrum
	DEFB   5                                ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost06_CrumblingAqueductBorderColor:
	DEFB   4                                ; Colore bordo MSX

Lost06_CrumblingAqueductApexPause:
	DEFB   0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost06_CrumblingAqueductLocationColorItems:
	DEFB  19                                ; Item 1 Attr
	DEFW 23678                              ; AttrAddr
	DEFB  96, 255
	DEFB  20                                ; Item 2 Attr
	DEFW 23764                              ; AttrAddr
	DEFB  96, 255
	DEFB  21                                ; Item 3 Attr
	DEFW 23803                              ; AttrAddr
	DEFB  96, 255
	DEFB  22                                ; Item 4 Attr
	DEFW 23891                              ; AttrAddr
	DEFB 104, 255
	DEFB  19                                ; Item 5 Attr
	DEFW 23934                              ; AttrAddr
	DEFB 104, 255
	DEFB 255                                ; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost06_CrumblingAqueductPortal:
	DEFB  11                               ; Attributo colore
	DEFB 255,255,129,129,129,129,129,129
	DEFB 129,129,129,129,129,129,255,255
	DEFB 255,255,129,129,129,129,129,129
	DEFB 129,129,129,129,129,129,255,255
	DEFW 23983                            ; AttrAddr
	DEFW 26799                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost06_CrumblingAqueductItemGraphic:
	DEFB  48, 72,136,144,104,  4, 10,  4

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost06_CrumblingAqueductInitialAir:
	DEFB  63                               ; Riserva aria

Lost06_CrumblingAqueductGameClock:
	DEFB 128                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost06_CrumblingAqueductHorizontalGuardians:
	DEFB  69							; Guardiano 1: Attr
	DEFW 23599						; Start AttrAddr
	DEFB  96							; Anim mask
	DEFB   0							; Frame iniziale
	DEFB  47							; Min Col limit
	DEFB  61							; Max Col limit
	DEFB  67							; Guardiano 2: Attr
	DEFW 23818						; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB   7							; Frame iniziale
	DEFB   2							; Min Col limit
	DEFB  10							; Max Col limit
	DEFB   6							; Guardiano 3: Attr
	DEFW 23985						; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB   0							; Frame iniziale
	DEFB 177							; Min Col limit
	DEFB 189							; Max Col limit
	DEFB 255,  0,  0,  0,  0,  0,  0			; Guardiano 4 (inutilizzato)
	DEFB 255							; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost06_CrumblingAqueductAirSpeed:
	DEFB   0                                ; Air speed preset standard

Lost06_CrumblingAqueductUnused2:
	DEFB   0                                ; Riserva

Lost06_CrumblingAqueductVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost06_CrumblingAqueductUnused3:
	DEFB   0,   0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost06_CrumblingAqueductGraphicElement:
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   0,  0,  0,  0,  0,  0,  0,  0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost06_CrumblingAqueductGraphicGuardian:
	; Frame 0
	DEFB  24,  0, 28,  0, 10,128, 15,128
	DEFB  12,  0, 28,  0, 30,  0, 29,  0
	DEFB  60,  0, 62,  0, 62,  0,110,  0
	DEFB  68,  0, 66,  0,129,  0,  0,  0
	; Frame 1
	DEFB   0,  0,  0,  0,  6,  0,  7,  0
	DEFB   2,160,  3,224,  3,128,  7,  0
	DEFB   7,128,  7, 64, 15,  0, 15,128
	DEFB  15,128, 27,128, 51,  0, 64,192
	; Frame 2
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   1,128,  1,192,  0,168,  0,248
	DEFB   0,224,  1,192,  1,224,  1,208
	DEFB   3,192,  3,224,  7,224, 62,248
	; Frame 3
	DEFB   0,  0,  0,  0,  0, 96,  0,112
	DEFB   0, 42,  0, 62,  0, 56,  0,112
	DEFB   0,120,  0,116,  0,240,  0,248
	DEFB   1,248,  1,176,  3, 12,  4,  0
	; Frame 4
	DEFB   0,  0,  0,  0,  6,  0, 14,  0
	DEFB  84,  0,124,  0, 28,  0, 14,  0
	DEFB  30,  0, 46,  0, 15,  0, 31,  0
	DEFB  31,128, 13,128, 48,192,  0, 32
	; Frame 5
	DEFB   0,  0,  0,  0,  0,  0,  0,  0
	DEFB   1,128,  3,128, 21,  0, 31,  0
	DEFB   7,  0,  3,128,  7,128, 11,128
	DEFB   3,192,  7,192,  7,224, 31,124
	; Frame 6
	DEFB   0,  0,  0,  0,  0, 96,  0,224
	DEFB   5, 64,  7,192,  1,192,  0,224
	DEFB   1,224,  2,224,  0,240,  1,240
	DEFB   1,240,  1,216,  0,204,  3,  2
	; Frame 7
	DEFB   0, 24,  0, 56,  1, 80,  1,240
	DEFB   0, 48,  0, 56,  0,120,  0,184
	DEFB   0, 60,  0,124,  0,124,  0,118
	DEFB   0, 34,  0, 66,  0,129,  0,  0
