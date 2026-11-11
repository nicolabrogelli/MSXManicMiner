;===========================================================================
; Lost05_TheFungusLabyrinth.asm
;
; Lost in the Mine - Stanza 05: The Fungus Labyrinth (1024 Bytes totali esatti)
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
	DEFB 20,20,20,20,20,20,20,20
	DEFB 20,20,20,20,20,20,20,20
	DEFB 20,20,20,20,20,20,20,20
	DEFB 20,20,20,20,20,20,20,20
	; Riga 1
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 2
	DEFB 20,0,68,68,68,68,68,0
	DEFB 0,0,0,68,68,68,68,68
	DEFB 68,0,0,0,0,68,68,68
	DEFB 68,68,68,0,0,0,68,20
	; Riga 3
	DEFB 20,0,0,0,20,0,0,0
	DEFB 0,0,0,0,0,20,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 4
	DEFB 20,0,0,0,20,0,0,68
	DEFB 68,68,68,0,0,20,0,0
	DEFB 0,68,68,68,68,0,0,0
	DEFB 20,0,0,68,68,68,68,20
	; Riga 5
	DEFB 20,0,0,0,20,0,0,0
	DEFB 0,0,0,0,0,20,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 6
	DEFB 20,0,0,0,20,0,0,0
	DEFB 68,69,69,69,69,69,69,69
	DEFB 69,68,0,0,0,0,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 7
	DEFB 20,0,68,68,20,0,0,0
	DEFB 67,67,67,67,0,0,67,67
	DEFB 67,67,0,0,0,0,0,0
	DEFB 20,0,0,68,68,0,0,20
	; Riga 8
	DEFB 20,0,0,0,20,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 9
	DEFB 20,0,0,0,20,0,68,68
	DEFB 68,68,68,68,68,68,68,68
	DEFB 68,68,68,68,68,68,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 10
	DEFB 20,0,0,0,20,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 20,0,0,0,0,0,0,20
	; Riga 11
	DEFB 20,0,68,68,68,68,68,0
	DEFB 0,0,68,68,68,68,0,0
	DEFB 0,0,68,68,68,68,0,0
	DEFB 0,68,68,68,68,68,0,20
	; Riga 12
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 13
	DEFB 20,0,68,68,68,68,68,68
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 68,68,68,68,68,68,0,20
	; Riga 14
	DEFB 20,0,68,68,68,68,68,68
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 68,68,68,68,68,68,0,20
	; Riga 15
	DEFB 20,0,68,68,68,68,68,68
	DEFB 66,66,66,66,66,66,66,66
	DEFB 66,66,66,66,66,66,66,66
	DEFB 68,68,68,68,68,68,0,20

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost05_TheFungusLabyrinthTile:
	DEFM "      The Fungus Labyrinth      "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost05_TheFungusLabyrinthBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost05_TheFungusLabyrinthFloor:
	DEFB 68, 60,126,255,255,255,255,0,0

Lost05_TheFungusLabyrinthCrumblingFloor:
	DEFB 67, 255,219,126,60,24,0,0,0

Lost05_TheFungusLabyrinthWall:
	DEFB 20, 102,102,153,153,102,102,153,153

Lost05_TheFungusLabyrinthConveyor:
	DEFB 69, 240,102,240,102,0,153,255,0

Lost05_TheFungusLabyrinthNasty1:
	DEFB 66, 36,90,165,231,126,255,255,255

Lost05_TheFungusLabyrinthNasty2:
	DEFB 71, 126,255,255,126,60,24,0,0

Lost05_TheFungusLabyrinthExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost05_TheFungusLabyrinthWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost05_TheFungusLabyrinthConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28873                            ; Locazione VRAM Spectrum
	DEFB 8                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost05_TheFungusLabyrinthBorderColor:
	DEFB 3                                ; Colore bordo MSX

Lost05_TheFungusLabyrinthApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost05_TheFungusLabyrinthLocationColorItems:
	DEFB 68								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 11)
	DEFW 23883							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 10, Col 19)
	DEFW 23891							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost05_TheFungusLabyrinthPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost05_TheFungusLabyrinthItemGraphic:
	DEFB 60, 126, 255, 255, 24, 24, 24, 60

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost05_TheFungusLabyrinthInitialAir:
	DEFB 60                               ; Riserva aria

Lost05_TheFungusLabyrinthGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost05_TheFungusLabyrinthHorizontalGuardians:
	DEFB 68							; Guardiano 1: Attr
	DEFW 23784							; Start AttrAddr: Row 7, Col 8
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 6								; Min Col limit
	DEFB 20								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost05_TheFungusLabyrinthAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost05_TheFungusLabyrinthUnused2:
	DEFB 0                                ; Riserva

Lost05_TheFungusLabyrinthVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost05_TheFungusLabyrinthUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost05_TheFungusLabyrinthGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost05_TheFungusLabyrinthGraphicGuardian:
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,136,136,128,8
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,8,128
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,64,4
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,8,128
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,17,17,16,1
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,1,16
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,32,2
	DEFB 3,192,7,224,15,240,27,216
	DEFB 63,252,127,254,255,255,127,254
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,1,16

