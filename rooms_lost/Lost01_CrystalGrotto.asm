;===========================================================================
; Lost01_CrystalGrotto.asm
;
; Lost in the Mine - Stanza 01: Crystal Grotto (1024 Bytes totali esatti)
;
; Lost01_CrystalGrottoLayout            Size 512 Byte, Offset   0
; Lost01_CrystalGrottoTile              Size  32 Byte, Offset 512
; Lost01_CrystalGrottoBackground        Size   9 Byte, Offset 544
; Lost01_CrystalGrottoFloor             Size   9 Byte, Offset 553
; Lost01_CrystalGrottoCrumblingFloor    Size   9 Byte, Offset 562
; Lost01_CrystalGrottoWall              Size   9 Byte, Offset 571
; Lost01_CrystalGrottoConveyor          Size   9 Byte, Offset 580
; Lost01_CrystalGrottoNasty1            Size   9 Byte, Offset 589
; Lost01_CrystalGrottoNasty2            Size   9 Byte, Offset 598
; Lost01_CrystalGrottoExtra             Size   9 Byte, Offset 607
; Lost01_CrystalGrottoWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost01_CrystalGrottoConveyorData      Size   4 Byte, Offset 623
; Lost01_CrystalGrottoBorderColor       Size   1 Byte, Offset 627
; Lost01_CrystalGrottoApexPause         Size   1 Byte, Offset 628
; Lost01_CrystalGrottoLocationColorItems Size 26 Byte, Offset 629
; Lost01_CrystalGrottoPortal            Size  37 Byte, Offset 655
; Lost01_CrystalGrottoItemGraphic       Size   8 Byte, Offset 692
; Lost01_CrystalGrottoInitialAir        Size   1 Byte, Offset 700
; Lost01_CrystalGrottoGameClock         Size   1 Byte, Offset 701
; Lost01_CrystalGrottoHorizontalGuardians Size 29 Byte, Offset 702
; Lost01_CrystalGrottoAirSpeed          Size   1 Byte, Offset 731
; Lost01_CrystalGrottoUnused2           Size   1 Byte, Offset 732
; Lost01_CrystalGrottoVGuardians        Size   1 Byte, Offset 733
; Lost01_CrystalGrottoUnused3           Size   2 Byte, Offset 734
; Lost01_CrystalGrottoGraphicElement    Size  32 Byte, Offset 736
; Lost01_CrystalGrottoGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost01_CrystalGrottoLayout:
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22	; Riga 0
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 1
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 2
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 66, 66, 66, 66, 66, 22, 22, 22, 22, 22, 0, 0, 22	; Riga 3
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 66, 66, 66, 66, 66, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 22	; Riga 4
	DEFB 22, 0, 0, 0, 0, 0, 0, 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 5
	DEFB 22, 0, 0, 0, 22, 22, 22, 22, 22, 66, 66, 66, 66, 66, 66, 66, 66, 22, 66, 66, 66, 66, 0, 0, 0, 0, 0, 0, 66, 66, 66, 22	; Riga 6
	DEFB 22, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 7
	DEFB 22, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 22	; Riga 8
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 9
	DEFB 22, 22, 22, 4, 4, 4, 4, 4, 4, 4, 4, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 10
	DEFB 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 11
	DEFB 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 0, 0, 0, 0, 0, 22, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 12
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 22, 0, 0, 0, 66, 0, 0, 66, 66, 66, 66, 0, 0, 0, 22	; Riga 13
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 22, 22, 0, 0, 68, 0, 68, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 14
	DEFB 22, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 22	; Riga 15



; 512..543: Nome della stanza (32 caratteri ASCII)
Lost01_CrystalGrottoTile:
	DEFM "         Crystal Grotto         "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost01_CrystalGrottoBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost01_CrystalGrottoFloor:
	DEFB 66,255,255,219,110,197,64,0,0		;DEFB 69, 255,189,219,231,219,189,255,0

Lost01_CrystalGrottoCrumblingFloor:
	DEFB 2,255,219,165,36,82,32,8,0			;DEFB 67, 255,219,165,90,165,66,36,0

Lost01_CrystalGrottoWall:
	DEFB 22,34,255,136,255,34,255,136,255	;DEFB 79, 170,213,186,237,186,87,170,213

Lost01_CrystalGrottoConveyor:
	DEFB 4,240,102,240,102,0,153,255,0		;DEFB 68, 231,126,60,24,24,60,126,231

Lost01_CrystalGrottoNasty1:
	DEFB 68,68,40,148,81,53,214,88,16		;DEFB 70, 24,24,60,60,126,126,255,255

Lost01_CrystalGrottoNasty2:
	DEFB 5,255,254,126,124,76,76,8,8		;DEFB 71, 255,255,126,126,60,60,24,24

Lost01_CrystalGrottoExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost01_CrystalGrottoWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost01_CrystalGrottoConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 31207;28872                            ; Locazione VRAM Spectrum
	DEFB 18                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost01_CrystalGrottoBorderColor:
	DEFB 4                                ; Colore bordo MSX

Lost01_CrystalGrottoApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost01_CrystalGrottoLocationColorItems:
	DEFB 69								; Item 1 Attr (Row 1, Col 4)
	DEFW 23588							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 27)
	DEFW 23611							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 3 Attr (Row 5, Col 16)
	DEFW 23728							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 4 Attr (Row 7, Col 8)
	DEFW 23784							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 5 Attr (Row 11, Col 26)
	DEFW 23930							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost01_CrystalGrottoPortal:
	DEFB 71                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23737;23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost01_CrystalGrottoItemGraphic:
	;DEFB 60, 126, 255, 255, 126, 60, 24, 0
	DEFB 48,72,136,144,104,4,10,4	;Item graphic data

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost01_CrystalGrottoInitialAir:
	DEFB 60                               ; Riserva aria

Lost01_CrystalGrottoGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost01_CrystalGrottoHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23786							; Start AttrAddr: Row 7, Col 10
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 7								; Min Col limit
	DEFB 23								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost01_CrystalGrottoAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost01_CrystalGrottoUnused2:
	DEFB 0                                ; Riserva

Lost01_CrystalGrottoVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost01_CrystalGrottoUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost01_CrystalGrottoGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0


; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost01_CrystalGrottoGraphicGuardian:
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,129,129,66,0,36
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,66,129,36,129,24,0
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,129,66,129,36,0
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,66,129,36,0,24
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,129,66,129,36,0
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,66,129,36,0,24
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,129,129,129,66,0,36
	DEFB 7,224,15,240,31,248,63,252
	DEFB 126,126,125,190,251,223,255,255
	DEFB 127,254,63,252,30,120,36,36
	DEFB 66,66,66,129,36,129,24,0

