;===========================================================================
; Lost15_TheAbyssalRift.asm
;
; Lost in the Mine - Stanza 15: The Abyssal Rift (1024 Bytes totali esatti)
;
; Lost15_TheAbyssalRiftLayout            Size 512 Byte, Offset   0
; Lost15_TheAbyssalRiftTile              Size  32 Byte, Offset 512
; Lost15_TheAbyssalRiftBackground        Size   9 Byte, Offset 544
; Lost15_TheAbyssalRiftFloor             Size   9 Byte, Offset 553
; Lost15_TheAbyssalRiftCrumblingFloor    Size   9 Byte, Offset 562
; Lost15_TheAbyssalRiftWall              Size   9 Byte, Offset 571
; Lost15_TheAbyssalRiftConveyor          Size   9 Byte, Offset 580
; Lost15_TheAbyssalRiftNasty1            Size   9 Byte, Offset 589
; Lost15_TheAbyssalRiftNasty2            Size   9 Byte, Offset 598
; Lost15_TheAbyssalRiftExtra             Size   9 Byte, Offset 607
; Lost15_TheAbyssalRiftWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost15_TheAbyssalRiftConveyorData      Size   4 Byte, Offset 623
; Lost15_TheAbyssalRiftBorderColor       Size   1 Byte, Offset 627
; Lost15_TheAbyssalRiftApexPause         Size   1 Byte, Offset 628
; Lost15_TheAbyssalRiftLocationColorItems Size 26 Byte, Offset 629
; Lost15_TheAbyssalRiftPortal            Size  37 Byte, Offset 655
; Lost15_TheAbyssalRiftItemGraphic       Size   8 Byte, Offset 692
; Lost15_TheAbyssalRiftInitialAir        Size   1 Byte, Offset 700
; Lost15_TheAbyssalRiftGameClock         Size   1 Byte, Offset 701
; Lost15_TheAbyssalRiftHorizontalGuardians Size 29 Byte, Offset 702
; Lost15_TheAbyssalRiftAirSpeed          Size   1 Byte, Offset 731
; Lost15_TheAbyssalRiftUnused2           Size   1 Byte, Offset 732
; Lost15_TheAbyssalRiftVGuardians        Size   1 Byte, Offset 733
; Lost15_TheAbyssalRiftUnused3           Size   2 Byte, Offset 734
; Lost15_TheAbyssalRiftGraphicElement    Size  32 Byte, Offset 736
; Lost15_TheAbyssalRiftGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost15_TheAbyssalRiftLayout:
	; Riga 0
	DEFB 17,17,17,17,17,17,17,17
	DEFB 17,17,17,17,17,17,17,17
	DEFB 17,17,17,17,17,17,17,17
	DEFB 17,17,17,17,17,17,17,17
	; Riga 1
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 2
	DEFB 17,0,71,71,71,71,71,0
	DEFB 0,0,0,0,0,71,71,71
	DEFB 71,71,71,71,71,0,0,0
	DEFB 0,0,0,71,71,71,71,17
	; Riga 3
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,70,0,0
	DEFB 0,0,0,0,70,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 4
	DEFB 17,0,0,0,71,71,71,71
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,71,71,71,71,71,0,17
	; Riga 5
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 6
	DEFB 17,0,0,0,0,0,0,0
	DEFB 71,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,69,71
	DEFB 0,0,0,0,0,0,0,17
	; Riga 7
	DEFB 17,0,71,71,71,71,0,0
	DEFB 0,0,0,0,0,67,67,67
	DEFB 67,0,0,67,67,67,67,0
	DEFB 0,0,0,71,71,71,71,17
	; Riga 8
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 9
	DEFB 17,0,0,0,0,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,0,0,0,0,0,17
	; Riga 10
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 11
	DEFB 17,0,71,71,71,71,71,0
	DEFB 0,0,67,67,67,0,0,0
	DEFB 0,0,0,0,0,67,67,67
	DEFB 0,0,71,71,71,71,71,17
	; Riga 12
	DEFB 17,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,17
	; Riga 13
	DEFB 17,0,71,71,71,71,71,71
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 71,71,71,71,71,71,0,17
	; Riga 14
	DEFB 17,0,71,71,71,71,71,71
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 71,71,71,71,71,71,0,17
	; Riga 15
	DEFB 17,0,71,71,71,71,71,71
	DEFB 65,65,65,65,65,65,65,65
	DEFB 65,65,65,65,65,65,65,65
	DEFB 71,71,71,71,71,71,0,17

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost15_TheAbyssalRiftTile:
	DEFM "        The Abyssal Rift        "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost15_TheAbyssalRiftBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost15_TheAbyssalRiftFloor:
	DEFB 71, 255,255,129,129,129,255,255,0

Lost15_TheAbyssalRiftCrumblingFloor:
	DEFB 67, 255,189,90,36,24,16,0,0

Lost15_TheAbyssalRiftWall:
	DEFB 17, 195,231,126,60,60,126,231,195

Lost15_TheAbyssalRiftConveyor:
	DEFB 69, 255,126,60,24,24,60,126,255

Lost15_TheAbyssalRiftNasty1:
	DEFB 65, 0,66,129,189,126,255,255,255

Lost15_TheAbyssalRiftNasty2:
	DEFB 70, 24,60,126,255,126,60,24,0

Lost15_TheAbyssalRiftExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost15_TheAbyssalRiftWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost15_TheAbyssalRiftConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28873                            ; Locazione VRAM Spectrum
	DEFB 13                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost15_TheAbyssalRiftBorderColor:
	DEFB 1                                ; Colore bordo MSX

Lost15_TheAbyssalRiftApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost15_TheAbyssalRiftLocationColorItems:
	DEFB 71								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 11)
	DEFW 23883							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 5 Attr (Row 10, Col 21)
	DEFW 23893							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost15_TheAbyssalRiftPortal:
	DEFB 71                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost15_TheAbyssalRiftItemGraphic:
	DEFB 24, 60, 126, 255, 255, 126, 60, 24

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost15_TheAbyssalRiftInitialAir:
	DEFB 60                               ; Riserva aria

Lost15_TheAbyssalRiftGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost15_TheAbyssalRiftHorizontalGuardians:
	DEFB 71							; Guardiano 1: Attr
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
Lost15_TheAbyssalRiftAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost15_TheAbyssalRiftUnused2:
	DEFB 0                                ; Riserva

Lost15_TheAbyssalRiftVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost15_TheAbyssalRiftUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost15_TheAbyssalRiftGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost15_TheAbyssalRiftGraphicGuardian:
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,56,28,112,14
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,14,112,7,224
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,56,28,112,14
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,14,112,7,224
	DEFB 7,224,15,240,31,248,57,156
	DEFB 63,252,127,254,127,254,255,255
	DEFB 255,255,127,254,63,252,30,120
	DEFB 60,60,60,60,28,56,28,56

