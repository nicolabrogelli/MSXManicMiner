;===========================================================================
; Lost13_TheEmeraldCavern.asm
;
; Lost in the Mine - Stanza 13: The Emerald Cavern (1024 Bytes totali esatti)
;
; Lost13_TheEmeraldCavernLayout            Size 512 Byte, Offset   0
; Lost13_TheEmeraldCavernTile              Size  32 Byte, Offset 512
; Lost13_TheEmeraldCavernBackground        Size   9 Byte, Offset 544
; Lost13_TheEmeraldCavernFloor             Size   9 Byte, Offset 553
; Lost13_TheEmeraldCavernCrumblingFloor    Size   9 Byte, Offset 562
; Lost13_TheEmeraldCavernWall              Size   9 Byte, Offset 571
; Lost13_TheEmeraldCavernConveyor          Size   9 Byte, Offset 580
; Lost13_TheEmeraldCavernNasty1            Size   9 Byte, Offset 589
; Lost13_TheEmeraldCavernNasty2            Size   9 Byte, Offset 598
; Lost13_TheEmeraldCavernExtra             Size   9 Byte, Offset 607
; Lost13_TheEmeraldCavernWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost13_TheEmeraldCavernConveyorData      Size   4 Byte, Offset 623
; Lost13_TheEmeraldCavernBorderColor       Size   1 Byte, Offset 627
; Lost13_TheEmeraldCavernApexPause         Size   1 Byte, Offset 628
; Lost13_TheEmeraldCavernLocationColorItems Size 26 Byte, Offset 629
; Lost13_TheEmeraldCavernPortal            Size  37 Byte, Offset 655
; Lost13_TheEmeraldCavernItemGraphic       Size   8 Byte, Offset 692
; Lost13_TheEmeraldCavernInitialAir        Size   1 Byte, Offset 700
; Lost13_TheEmeraldCavernGameClock         Size   1 Byte, Offset 701
; Lost13_TheEmeraldCavernHorizontalGuardians Size 29 Byte, Offset 702
; Lost13_TheEmeraldCavernAirSpeed          Size   1 Byte, Offset 731
; Lost13_TheEmeraldCavernUnused2           Size   1 Byte, Offset 732
; Lost13_TheEmeraldCavernVGuardians        Size   1 Byte, Offset 733
; Lost13_TheEmeraldCavernUnused3           Size   2 Byte, Offset 734
; Lost13_TheEmeraldCavernGraphicElement    Size  32 Byte, Offset 736
; Lost13_TheEmeraldCavernGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost13_TheEmeraldCavernLayout:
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
	DEFB 20,0,68,68,68,68,0,0
	DEFB 0,0,0,0,68,68,68,68
	DEFB 68,68,68,68,0,0,0,0
	DEFB 0,0,68,68,68,68,0,20
	; Riga 3
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,71,0,0,0
	DEFB 0,0,0,71,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 4
	DEFB 20,0,0,0,0,68,68,68
	DEFB 68,68,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,68,68
	DEFB 68,68,68,0,0,0,0,20
	; Riga 5
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 6
	DEFB 20,0,0,0,0,0,0,68
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,68,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 7
	DEFB 20,0,68,68,68,68,0,0
	DEFB 0,0,70,70,70,70,0,0
	DEFB 0,0,70,70,70,70,0,0
	DEFB 0,0,68,68,68,68,0,20
	; Riga 8
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 9
	DEFB 20,0,0,0,0,68,68,68
	DEFB 68,68,68,68,68,68,68,68
	DEFB 68,68,68,68,68,68,68,68
	DEFB 68,68,0,0,0,0,0,20
	; Riga 10
	DEFB 20,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,20
	; Riga 11
	DEFB 20,0,68,68,68,68,68,0
	DEFB 0,0,70,70,70,70,0,0
	DEFB 0,0,70,70,70,70,0,0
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
	DEFB 67,67,67,67,67,67,67,67
	DEFB 67,67,67,67,67,67,67,67
	DEFB 68,68,68,68,68,68,0,20

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost13_TheEmeraldCavernTile:
	DEFM "       The Emerald Cavern       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost13_TheEmeraldCavernBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost13_TheEmeraldCavernFloor:
	DEFB 68, 255,189,219,231,219,189,255,0

Lost13_TheEmeraldCavernCrumblingFloor:
	DEFB 70, 255,219,165,90,66,36,24,0

Lost13_TheEmeraldCavernWall:
	DEFB 20, 186,219,170,85,186,219,170,85

Lost13_TheEmeraldCavernConveyor:
	DEFB 69, 231,126,60,24,24,60,126,231

Lost13_TheEmeraldCavernNasty1:
	DEFB 67, 24,60,126,255,126,255,255,255

Lost13_TheEmeraldCavernNasty2:
	DEFB 71, 255,255,126,60,60,24,24,0

Lost13_TheEmeraldCavernExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost13_TheEmeraldCavernWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost13_TheEmeraldCavernConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28872                            ; Locazione VRAM Spectrum
	DEFB 13                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost13_TheEmeraldCavernBorderColor:
	DEFB 3                                ; Colore bordo MSX

Lost13_TheEmeraldCavernApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost13_TheEmeraldCavernLocationColorItems:
	DEFB 68								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 4 Attr (Row 10, Col 11)
	DEFW 23883							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 10, Col 20)
	DEFW 23892							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost13_TheEmeraldCavernPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost13_TheEmeraldCavernItemGraphic:
	DEFB 60, 126, 255, 255, 126, 60, 24, 0

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost13_TheEmeraldCavernInitialAir:
	DEFB 60                               ; Riserva aria

Lost13_TheEmeraldCavernGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost13_TheEmeraldCavernHorizontalGuardians:
	DEFB 68							; Guardiano 1: Attr
	DEFW 23784							; Start AttrAddr: Row 7, Col 8
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 5								; Min Col limit
	DEFB 24								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost13_TheEmeraldCavernAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost13_TheEmeraldCavernUnused2:
	DEFB 0                                ; Riserva

Lost13_TheEmeraldCavernVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost13_TheEmeraldCavernUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost13_TheEmeraldCavernGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost13_TheEmeraldCavernGraphicGuardian:
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,136,136,128,8
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,8,128
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,64,4
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,8,128
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,17,17,16,1
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,1,16
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,34,34,68,68,32,2
	DEFB 3,192,7,224,15,240,30,120
	DEFB 63,252,127,254,123,222,123,222
	DEFB 127,254,63,252,31,248,63,252
	DEFB 102,102,68,68,34,34,1,16

