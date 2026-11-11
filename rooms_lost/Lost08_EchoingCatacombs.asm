;===========================================================================
; Lost08_EchoingCatacombs.asm
;
; Lost in the Mine - Stanza 08: Echoing Catacombs (1024 Bytes totali esatti)
;
; Lost08_EchoingCatacombsLayout            Size 512 Byte, Offset   0
; Lost08_EchoingCatacombsTile              Size  32 Byte, Offset 512
; Lost08_EchoingCatacombsBackground        Size   9 Byte, Offset 544
; Lost08_EchoingCatacombsFloor             Size   9 Byte, Offset 553
; Lost08_EchoingCatacombsCrumblingFloor    Size   9 Byte, Offset 562
; Lost08_EchoingCatacombsWall              Size   9 Byte, Offset 571
; Lost08_EchoingCatacombsConveyor          Size   9 Byte, Offset 580
; Lost08_EchoingCatacombsNasty1            Size   9 Byte, Offset 589
; Lost08_EchoingCatacombsNasty2            Size   9 Byte, Offset 598
; Lost08_EchoingCatacombsExtra             Size   9 Byte, Offset 607
; Lost08_EchoingCatacombsWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost08_EchoingCatacombsConveyorData      Size   4 Byte, Offset 623
; Lost08_EchoingCatacombsBorderColor       Size   1 Byte, Offset 627
; Lost08_EchoingCatacombsApexPause         Size   1 Byte, Offset 628
; Lost08_EchoingCatacombsLocationColorItems Size 26 Byte, Offset 629
; Lost08_EchoingCatacombsPortal            Size  37 Byte, Offset 655
; Lost08_EchoingCatacombsItemGraphic       Size   8 Byte, Offset 692
; Lost08_EchoingCatacombsInitialAir        Size   1 Byte, Offset 700
; Lost08_EchoingCatacombsGameClock         Size   1 Byte, Offset 701
; Lost08_EchoingCatacombsHorizontalGuardians Size 29 Byte, Offset 702
; Lost08_EchoingCatacombsAirSpeed          Size   1 Byte, Offset 731
; Lost08_EchoingCatacombsUnused2           Size   1 Byte, Offset 732
; Lost08_EchoingCatacombsVGuardians        Size   1 Byte, Offset 733
; Lost08_EchoingCatacombsUnused3           Size   2 Byte, Offset 734
; Lost08_EchoingCatacombsGraphicElement    Size  32 Byte, Offset 736
; Lost08_EchoingCatacombsGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost08_EchoingCatacombsLayout:
	; Riga 0
	DEFB 22,22,22,22,22,22,22,22
	DEFB 22,22,22,22,22,22,22,22
	DEFB 22,22,22,22,22,22,22,22
	DEFB 22,22,22,22,22,22,22,22
	; Riga 1
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 2
	DEFB 22,0,71,71,71,71,0,0
	DEFB 0,0,0,0,71,71,71,71
	DEFB 0,0,0,71,71,71,71,0
	DEFB 0,0,0,0,0,71,71,22
	; Riga 3
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 4
	DEFB 22,0,0,0,71,71,71,71
	DEFB 22,0,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,0,22
	DEFB 71,71,71,71,0,0,0,22
	; Riga 5
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 6
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,71,68,68,68,68
	DEFB 68,68,68,68,71,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 7
	DEFB 22,0,71,71,71,71,0,0
	DEFB 22,0,0,67,67,67,67,0
	DEFB 0,67,67,67,67,0,0,22
	DEFB 0,0,71,71,71,71,71,22
	; Riga 8
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 9
	DEFB 22,0,0,0,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,0,0,0,22
	; Riga 10
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 11
	DEFB 22,0,71,71,71,71,71,0
	DEFB 0,0,71,71,71,71,0,0
	DEFB 0,0,71,71,71,71,0,0
	DEFB 0,71,71,71,71,71,0,22
	; Riga 12
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 13
	DEFB 22,0,71,71,71,71,71,71
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 71,71,71,71,71,71,0,22
	; Riga 14
	DEFB 22,0,71,71,71,71,71,71
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 71,71,71,71,71,71,0,22
	; Riga 15
	DEFB 22,0,71,71,71,71,71,71
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 71,71,71,71,71,71,0,22

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost08_EchoingCatacombsTile:
	DEFM "       Echoing Catacombs        "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost08_EchoingCatacombsBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost08_EchoingCatacombsFloor:
	DEFB 71, 255,255,129,129,129,129,255,0

Lost08_EchoingCatacombsCrumblingFloor:
	DEFB 67, 255,219,165,90,66,36,18,0

Lost08_EchoingCatacombsWall:
	DEFB 22, 255,129,165,129,153,129,129,255

Lost08_EchoingCatacombsConveyor:
	DEFB 68, 240,102,240,102,0,153,255,0

Lost08_EchoingCatacombsNasty1:
	DEFB 70, 36,36,90,90,165,165,255,255

Lost08_EchoingCatacombsNasty2:
	DEFB 69, 255,126,60,24,0,16,0,0

Lost08_EchoingCatacombsExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost08_EchoingCatacombsWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost08_EchoingCatacombsConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28876                            ; Locazione VRAM Spectrum
	DEFB 8                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost08_EchoingCatacombsBorderColor:
	DEFB 1                                ; Colore bordo MSX

Lost08_EchoingCatacombsApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost08_EchoingCatacombsLocationColorItems:
	DEFB 71								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 11)
	DEFW 23883							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 5 Attr (Row 10, Col 19)
	DEFW 23891							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost08_EchoingCatacombsPortal:
	DEFB 71                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost08_EchoingCatacombsItemGraphic:
	DEFB 60, 126, 153, 255, 126, 90, 60, 0

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost08_EchoingCatacombsInitialAir:
	DEFB 60                               ; Riserva aria

Lost08_EchoingCatacombsGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost08_EchoingCatacombsHorizontalGuardians:
	DEFB 71							; Guardiano 1: Attr
	DEFW 23784							; Start AttrAddr: Row 7, Col 8
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 5								; Min Col limit
	DEFB 25								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost08_EchoingCatacombsAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost08_EchoingCatacombsUnused2:
	DEFB 0                                ; Riserva

Lost08_EchoingCatacombsVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost08_EchoingCatacombsUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost08_EchoingCatacombsGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost08_EchoingCatacombsGraphicGuardian:
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,56,28,112,14
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,14,112,7,224
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,56,28,112,14
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,14,112,7,224
	DEFB 7,224,15,240,9,144,15,240
	DEFB 7,224,3,192,15,240,31,248
	DEFB 27,216,3,192,3,192,7,224
	DEFB 14,112,28,56,28,56,28,56

