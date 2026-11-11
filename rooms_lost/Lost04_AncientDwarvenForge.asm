;===========================================================================
; Lost04_AncientDwarvenForge.asm
;
; Lost in the Mine - Stanza 04: Ancient Dwarven Forge (1024 Bytes totali esatti)
;
; Lost04_AncientDwarvenForgeLayout            Size 512 Byte, Offset   0
; Lost04_AncientDwarvenForgeTile              Size  32 Byte, Offset 512
; Lost04_AncientDwarvenForgeBackground        Size   9 Byte, Offset 544
; Lost04_AncientDwarvenForgeFloor             Size   9 Byte, Offset 553
; Lost04_AncientDwarvenForgeCrumblingFloor    Size   9 Byte, Offset 562
; Lost04_AncientDwarvenForgeWall              Size   9 Byte, Offset 571
; Lost04_AncientDwarvenForgeConveyor          Size   9 Byte, Offset 580
; Lost04_AncientDwarvenForgeNasty1            Size   9 Byte, Offset 589
; Lost04_AncientDwarvenForgeNasty2            Size   9 Byte, Offset 598
; Lost04_AncientDwarvenForgeExtra             Size   9 Byte, Offset 607
; Lost04_AncientDwarvenForgeWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost04_AncientDwarvenForgeConveyorData      Size   4 Byte, Offset 623
; Lost04_AncientDwarvenForgeBorderColor       Size   1 Byte, Offset 627
; Lost04_AncientDwarvenForgeApexPause         Size   1 Byte, Offset 628
; Lost04_AncientDwarvenForgeLocationColorItems Size 26 Byte, Offset 629
; Lost04_AncientDwarvenForgePortal            Size  37 Byte, Offset 655
; Lost04_AncientDwarvenForgeItemGraphic       Size   8 Byte, Offset 692
; Lost04_AncientDwarvenForgeInitialAir        Size   1 Byte, Offset 700
; Lost04_AncientDwarvenForgeGameClock         Size   1 Byte, Offset 701
; Lost04_AncientDwarvenForgeHorizontalGuardians Size 29 Byte, Offset 702
; Lost04_AncientDwarvenForgeAirSpeed          Size   1 Byte, Offset 731
; Lost04_AncientDwarvenForgeUnused2           Size   1 Byte, Offset 732
; Lost04_AncientDwarvenForgeVGuardians        Size   1 Byte, Offset 733
; Lost04_AncientDwarvenForgeUnused3           Size   2 Byte, Offset 734
; Lost04_AncientDwarvenForgeGraphicElement    Size  32 Byte, Offset 736
; Lost04_AncientDwarvenForgeGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost04_AncientDwarvenForgeLayout:
	; Riga 0
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	; Riga 1
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	; Riga 2
	DEFB 71,0,70,70,70,70,70,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,70,70,70,70,70,0,71
	; Riga 3
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,69,0,0,0,0,0,71
	; Riga 4
	DEFB 71,0,0,0,70,70,70,70
	DEFB 70,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,70
	DEFB 70,70,70,70,0,0,0,71
	; Riga 5
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	; Riga 6
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,70,68,68,68,68
	DEFB 68,68,68,70,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	; Riga 7
	DEFB 71,0,70,70,70,70,0,0
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 0,0,0,70,70,70,70,71
	; Riga 8
	DEFB 71,0,0,0,0,0,0,0
	DEFB 70,70,70,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	; Riga 9
	DEFB 71,0,0,0,70,70,70,0
	DEFB 0,0,0,0,0,71,71,71
	DEFB 71,71,71,0,0,0,0,0
	DEFB 0,70,70,70,0,0,0,71
	; Riga 10
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,71,71,71
	DEFB 71,71,71,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	; Riga 11
	DEFB 71,0,70,70,70,0,0,0
	DEFB 0,0,0,71,71,71,71,71
	DEFB 71,71,71,71,71,0,0,0
	DEFB 0,0,0,70,70,70,70,71
	; Riga 12
	DEFB 71,0,0,0,0,0,67,67
	DEFB 67,67,0,71,71,71,71,71
	DEFB 71,71,71,71,71,0,67,67
	DEFB 67,67,0,0,0,0,0,71
	; Riga 13
	DEFB 71,0,70,70,70,70,70,0
	DEFB 0,0,0,71,71,71,71,71
	DEFB 71,71,71,71,71,0,0,0
	DEFB 0,70,70,70,70,70,70,71
	; Riga 14
	DEFB 71,0,70,70,70,70,70,0
	DEFB 0,0,0,71,71,71,71,71
	DEFB 71,71,71,71,71,0,0,0
	DEFB 0,70,70,70,70,70,70,71
	; Riga 15
	DEFB 71,0,70,70,70,70,70,66
	DEFB 66,66,66,71,71,71,71,71
	DEFB 71,71,71,71,71,66,66,66
	DEFB 66,70,70,70,70,70,70,71

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost04_AncientDwarvenForgeTile:
	DEFM "     Ancient Dwarven Forge      "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost04_AncientDwarvenForgeBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost04_AncientDwarvenForgeFloor:
	DEFB 70, 255,219,255,219,255,219,255,0

Lost04_AncientDwarvenForgeCrumblingFloor:
	DEFB 67, 255,165,90,36,24,16,8,0

Lost04_AncientDwarvenForgeWall:
	DEFB 71, 255,130,186,186,186,186,130,255

Lost04_AncientDwarvenForgeConveyor:
	DEFB 68, 240,102,240,102,0,153,255,0

Lost04_AncientDwarvenForgeNasty1:
	DEFB 66, 24,90,165,255,126,255,255,255

Lost04_AncientDwarvenForgeNasty2:
	DEFB 69, 255,126,60,24,0,24,0,0

Lost04_AncientDwarvenForgeExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost04_AncientDwarvenForgeWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost04_AncientDwarvenForgeConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28876                            ; Locazione VRAM Spectrum
	DEFB 6                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost04_AncientDwarvenForgeBorderColor:
	DEFB 2                                ; Colore bordo MSX

Lost04_AncientDwarvenForgeApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost04_AncientDwarvenForgeLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 11, Col 7)
	DEFW 23911							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 11, Col 24)
	DEFW 23928							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost04_AncientDwarvenForgePortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost04_AncientDwarvenForgeItemGraphic:
	DEFB 60, 126, 126, 60, 24, 24, 24, 24

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost04_AncientDwarvenForgeInitialAir:
	DEFB 60                               ; Riserva aria

Lost04_AncientDwarvenForgeGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost04_AncientDwarvenForgeHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23725							; Start AttrAddr: Row 5, Col 13
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 9								; Min Col limit
	DEFB 22								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost04_AncientDwarvenForgeAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost04_AncientDwarvenForgeUnused2:
	DEFB 0                                ; Riserva

Lost04_AncientDwarvenForgeVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost04_AncientDwarvenForgeUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost04_AncientDwarvenForgeGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost04_AncientDwarvenForgeGraphicGuardian:
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,56,28,112,14
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,14,112,7,224
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,56,28,112,14
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,14,112,7,224
	DEFB 15,240,31,248,63,252,57,156
	DEFB 63,252,31,248,127,254,127,254
	DEFB 127,254,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56

