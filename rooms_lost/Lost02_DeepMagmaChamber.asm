;===========================================================================
; Lost02_DeepMagmaChamber.asm
;
; Lost in the Mine - Stanza 02: Deep Magma Chamber (1024 Bytes totali esatti)
;
; Lost02_DeepMagmaChamberLayout            Size 512 Byte, Offset   0
; Lost02_DeepMagmaChamberTile              Size  32 Byte, Offset 512
; Lost02_DeepMagmaChamberBackground        Size   9 Byte, Offset 544
; Lost02_DeepMagmaChamberFloor             Size   9 Byte, Offset 553
; Lost02_DeepMagmaChamberCrumblingFloor    Size   9 Byte, Offset 562
; Lost02_DeepMagmaChamberWall              Size   9 Byte, Offset 571
; Lost02_DeepMagmaChamberConveyor          Size   9 Byte, Offset 580
; Lost02_DeepMagmaChamberNasty1            Size   9 Byte, Offset 589
; Lost02_DeepMagmaChamberNasty2            Size   9 Byte, Offset 598
; Lost02_DeepMagmaChamberExtra             Size   9 Byte, Offset 607
; Lost02_DeepMagmaChamberWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost02_DeepMagmaChamberConveyorData      Size   4 Byte, Offset 623
; Lost02_DeepMagmaChamberBorderColor       Size   1 Byte, Offset 627
; Lost02_DeepMagmaChamberApexPause         Size   1 Byte, Offset 628
; Lost02_DeepMagmaChamberLocationColorItems Size 26 Byte, Offset 629
; Lost02_DeepMagmaChamberPortal            Size  37 Byte, Offset 655
; Lost02_DeepMagmaChamberItemGraphic       Size   8 Byte, Offset 692
; Lost02_DeepMagmaChamberInitialAir        Size   1 Byte, Offset 700
; Lost02_DeepMagmaChamberGameClock         Size   1 Byte, Offset 701
; Lost02_DeepMagmaChamberHorizontalGuardians Size 29 Byte, Offset 702
; Lost02_DeepMagmaChamberAirSpeed          Size   1 Byte, Offset 731
; Lost02_DeepMagmaChamberUnused2           Size   1 Byte, Offset 732
; Lost02_DeepMagmaChamberVGuardians        Size   1 Byte, Offset 733
; Lost02_DeepMagmaChamberUnused3           Size   2 Byte, Offset 734
; Lost02_DeepMagmaChamberGraphicElement    Size  32 Byte, Offset 736
; Lost02_DeepMagmaChamberGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost02_DeepMagmaChamberLayout:
	DEFB 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22	; Riga 0
	DEFB 22, 5, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 1
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 2
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 3
	DEFB 22, 0, 0, 0, 0, 66, 66, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 66, 66, 66, 66, 66, 66, 0, 0, 0, 0, 0, 22	; Riga 4
	DEFB 22, 0, 0, 66, 66, 0, 0, 0, 0, 66, 66, 66, 66, 66, 66, 66, 66, 66, 0, 5, 0, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 22	; Riga 5
	DEFB 22, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 22	; Riga 6
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 66, 66, 0, 0, 2, 0, 22	; Riga 7
	DEFB 22, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 2, 2, 2, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 8
	DEFB 22, 0, 0, 2, 2, 22, 22, 2, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 0, 0, 0, 22	; Riga 9
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 22	; Riga 10
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 11
	DEFB 22, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 22, 2, 2, 22	; Riga 12
	DEFB 22, 0, 0, 0, 2, 2, 22, 0, 0, 0, 0, 0, 0, 0, 0, 66, 22, 66, 66, 0, 2, 2, 2, 22, 2, 0, 66, 66, 22, 0, 0, 22	; Riga 13
	DEFB 22, 0, 0, 0, 0, 68, 22, 0, 0, 0, 0, 68, 0, 0, 0, 0, 22, 0, 0, 0, 68, 68, 0, 22, 0, 0, 68, 0, 22, 0, 0, 22	; Riga 14
	DEFB 22, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 66, 22	; Riga 15

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost02_DeepMagmaChamberTile:
	DEFM "       Deep Magma Chamber       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost02_DeepMagmaChamberBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost02_DeepMagmaChamberFloor:
	DEFB 66,255,255,219,110,197,64,0,0 	;DEFB 70, 255,231,195,195,231,255,0,0

Lost02_DeepMagmaChamberCrumblingFloor:
	DEFB 2,255,219,165,36,82,32,8,0		;DEFB 67, 255,189,165,90,66,36,24,0

Lost02_DeepMagmaChamberWall:
	DEFB 22,34,255,136,255,34,255,136,255	;DEFB 18, 170,85,170,85,170,85,170,85

Lost02_DeepMagmaChamberConveyor:
	DEFB 4,240,102,240,102,0,153,255,0	;DEFB 68, 240,102,240,102,0,153,255,0

Lost02_DeepMagmaChamberNasty1:
	DEFB 68,68,40,148,81,53,214,88,16	;DEFB 66, 0,36,90,165,219,255,255,255

Lost02_DeepMagmaChamberNasty2:
	DEFB 5,255,254,126,124,76,76,8,8	;DEFB 71, 255,126,60,24,24,0,24,0

Lost02_DeepMagmaChamberExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost02_DeepMagmaChamberWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost02_DeepMagmaChamberConveyorData:
	DEFB 1                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 31016 ;28873                            ; Locazione VRAM Spectrum
	DEFB 20                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost02_DeepMagmaChamberBorderColor:
	DEFB 2                                ; Colore bordo MSX

Lost02_DeepMagmaChamberApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost02_DeepMagmaChamberLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 66								; Item 3 Attr (Row 5, Col 15)
	DEFW 23631							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 11)
	DEFW 23883							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 10, Col 21)
	DEFW 23893							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost02_DeepMagmaChamberPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	;DEFW 23996                            ; AttrAddr
	;DEFW 27932                            ; ScrAddr
	DEFW 23997								;Location in the attribute buffer at 23552: (13,29)
	DEFW 26813								;Location in the screen buffer at 24576: (13,29)

; 692..699: Bitmap 8x8 grafica dell'Item
Lost02_DeepMagmaChamberItemGraphic:
	;DEFB 24, 60, 126, 255, 255, 126, 60, 24
	DEFB 48,72,136,144,104,4,10,4	;Item graphic data

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost02_DeepMagmaChamberInitialAir:
	DEFB 60                               ; Riserva aria

Lost02_DeepMagmaChamberGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost02_DeepMagmaChamberHorizontalGuardians:
	DEFB 66							; Guardiano 1: Attr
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
Lost02_DeepMagmaChamberAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost02_DeepMagmaChamberUnused2:
	DEFB 0                                ; Riserva

Lost02_DeepMagmaChamberVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost02_DeepMagmaChamberUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost02_DeepMagmaChamberGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost02_DeepMagmaChamberGraphicGuardian:
	DEFB 0,0,1,192,3,224,7,240
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,66,66,64,2
	DEFB 0,0,1,192,3,224,7,240
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,34,68,2,64
	DEFB 0,0,1,192,3,224,7,240
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,66,66,66,66,32,4
	DEFB 0,0,1,192,3,224,7,240
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,34,68,2,64
	DEFB 0,0,3,128,7,192,15,224
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,66,66,64,2
	DEFB 0,0,3,128,7,192,15,224
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,34,68,2,64
	DEFB 0,0,3,128,7,192,15,224
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,66,66,66,66,32,4
	DEFB 0,0,3,128,7,192,15,224
	DEFB 14,112,30,120,63,252,127,254
	DEFB 127,254,63,252,31,248,14,112
	DEFB 26,88,34,68,34,68,2,64

