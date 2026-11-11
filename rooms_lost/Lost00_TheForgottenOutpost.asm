;===========================================================================
; Lost00_TheForgottenOutpost.asm
;
; Lost in the Mine - Stanza 00: The Forgotten Outpost (1024 Bytes totali esatti)
;
; Lost00_TheForgottenOutpostLayout            Size 512 Byte, Offset   0
; Lost00_TheForgottenOutpostTile              Size  32 Byte, Offset 512
; Lost00_TheForgottenOutpostBackground        Size   9 Byte, Offset 544
; Lost00_TheForgottenOutpostFloor             Size   9 Byte, Offset 553
; Lost00_TheForgottenOutpostCrumblingFloor    Size   9 Byte, Offset 562
; Lost00_TheForgottenOutpostWall              Size   9 Byte, Offset 571
; Lost00_TheForgottenOutpostConveyor          Size   9 Byte, Offset 580
; Lost00_TheForgottenOutpostNasty1            Size   9 Byte, Offset 589
; Lost00_TheForgottenOutpostNasty2            Size   9 Byte, Offset 598
; Lost00_TheForgottenOutpostExtra             Size   9 Byte, Offset 607
; Lost00_TheForgottenOutpostWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost00_TheForgottenOutpostConveyorData      Size   4 Byte, Offset 623
; Lost00_TheForgottenOutpostBorderColor       Size   1 Byte, Offset 627
; Lost00_TheForgottenOutpostApexPause         Size   1 Byte, Offset 628
; Lost00_TheForgottenOutpostLocationColorItems Size 26 Byte, Offset 629
; Lost00_TheForgottenOutpostPortal            Size  37 Byte, Offset 655
; Lost00_TheForgottenOutpostItemGraphic       Size   8 Byte, Offset 692
; Lost00_TheForgottenOutpostInitialAir        Size   1 Byte, Offset 700
; Lost00_TheForgottenOutpostGameClock         Size   1 Byte, Offset 701
; Lost00_TheForgottenOutpostHorizontalGuardians Size 29 Byte, Offset 702
; Lost00_TheForgottenOutpostAirSpeed          Size   1 Byte, Offset 731
; Lost00_TheForgottenOutpostUnused2           Size   1 Byte, Offset 732
; Lost00_TheForgottenOutpostVGuardians        Size   1 Byte, Offset 733
; Lost00_TheForgottenOutpostUnused3           Size   2 Byte, Offset 734
; Lost00_TheForgottenOutpostGraphicElement    Size  32 Byte, Offset 736
; Lost00_TheForgottenOutpostGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost00_TheForgottenOutpostLayout:
	; Riga 0
	;DEFB 22, 22, 22, 22, 22, 22, 22, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 22, 22, 22, 22, 22, 22, 22	; Riga 0
	;DEFB 22, 0, 0, 0, 22, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 22, 0, 0, 0, 22	; Riga 1
	;DEFB 22, 0, 0, 0, 70, 0, 0, 22, 0, 0, 0, 0, 0, 0, 67, 67, 67, 67, 0, 0, 0, 0, 0, 0, 22, 0, 0, 70, 0, 0, 0, 22	; Riga 2
	;DEFB 22, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 22	; Riga 3
	;DEFB 22, 70, 70, 70, 70, 70, 0, 22, 0, 0, 0, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 0, 0, 0, 22, 0, 70, 70, 70, 70, 70, 22	; Riga 4
	;DEFB 22, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 71, 0, 0, 0, 0, 0, 0, 0, 0, 71, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 22	; Riga 5
	;DEFB 22, 0, 0, 0, 0, 0, 0, 70, 70, 70, 70, 67, 67, 67, 67, 0, 0, 67, 67, 67, 67, 70, 70, 70, 70, 0, 0, 0, 0, 0, 0, 22	; Riga 6
	;DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 7
	;DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70, 68, 68, 68, 68, 68, 68, 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 8
	;DEFB 22, 0, 0, 0, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 0, 0, 0, 22	; Riga 9
	;DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 10
	;DEFB 22, 70, 70, 70, 70, 0, 0, 0, 0, 0, 22, 22, 0, 0, 0, 0, 0, 0, 0, 0, 22, 22, 0, 0, 0, 0, 0, 70, 70, 70, 70, 22	; Riga 11
	;DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 12
	;DEFB 22, 70, 70, 70, 70, 70, 70, 0, 0, 0, 22, 0, 0, 67, 67, 67, 67, 67, 67, 0, 0, 22, 0, 0, 0, 70, 70, 70, 70, 70, 70, 22	; Riga 13
	;DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 70, 70, 70, 70, 70, 70, 22	; Riga 14
	;DEFB 22, 70, 70, 70, 70, 70, 70, 66, 66, 66, 22, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 22, 66, 66, 66, 70, 70, 70, 70, 70, 70, 22	; Riga 15

	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 0
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 1
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 2
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70, 70, 70, 70, 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 3
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 4
	DEFB 22, 70, 70, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 67, 67, 67, 67, 22	; Riga 5
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 6
	DEFB 22, 70, 70, 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 7
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 8
	DEFB 22, 70, 70, 70, 70, 70, 70, 70, 67, 67, 67, 67, 67, 67, 67, 67, 67, 67, 67, 67, 67, 70, 70, 70, 70, 70, 70, 70, 67, 67, 67, 22	; Riga 9
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 10
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70, 70, 70, 70, 70, 67, 67, 67, 67, 22	; Riga 11
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 12
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 67, 67, 67, 67, 67, 67, 0, 0, 0, 0, 0, 67, 67, 67, 67, 67, 67, 0, 0, 0, 0, 0, 0, 22	; Riga 13
	DEFB 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22	; Riga 14
	DEFB 22, 70, 70, 70, 70, 70, 70, 70, 66, 66, 66, 66, 66, 66, 70, 70, 70, 70, 70, 66, 66, 66, 66, 66, 66, 70, 70, 70, 70, 70, 70, 22	; Riga 15

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost00_TheForgottenOutpostTile:
	DEFM "     The Forgotten Outpost      "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost00_TheForgottenOutpostBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost00_TheForgottenOutpostFloor:
	DEFB 70, 255,189,189,255,219,219,255,0

Lost00_TheForgottenOutpostCrumblingFloor:
	DEFB 67, 255,129,189,165,129,66,36,0

Lost00_TheForgottenOutpostWall:
	DEFB 22, 255,129,129,255,145,145,145,255

Lost00_TheForgottenOutpostConveyor:
	DEFB 68, 240,102,240,102,0,153,255,0

Lost00_TheForgottenOutpostNasty1:
	DEFB 66, 16,40,40,68,68,130,255,255

Lost00_TheForgottenOutpostNasty2:
	DEFB 71, 255,255,130,68,68,40,40,16

Lost00_TheForgottenOutpostExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost00_TheForgottenOutpostWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost00_TheForgottenOutpostConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28835;30733                            ; Locazione VRAM Spectrum
	DEFB 24                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost00_TheForgottenOutpostBorderColor:
	DEFB 4                                ; Colore bordo MSX

Lost00_TheForgottenOutpostApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost00_TheForgottenOutpostLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 3 Attr (Row 6, Col 20)
	DEFW 23766							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 7, Col 10)
	DEFW 23786							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 13, Col 15)
	DEFW 23922							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost00_TheForgottenOutpostPortal:
	DEFB 71                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost00_TheForgottenOutpostItemGraphic:
	DEFB 56, 68, 68, 56, 16, 24, 16, 24

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost00_TheForgottenOutpostInitialAir:
	DEFB 60                               ; Riserva aria

Lost00_TheForgottenOutpostGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost00_TheForgottenOutpostHorizontalGuardians:
	DEFB 70		    					; Guardiano 1: Attr
	DEFW 23786							; Start AttrAddr: Row 7, Col 10
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 4								; Min Col limit
	DEFB 12								; Max Col limit

	DEFB 70		    					; Guardiano 1: Attr
	DEFW 23660							; Start AttrAddr: Row 7, Col 10
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 12								; Min Col limit
	DEFB 27								; Max Col limit

	;DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0			; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0			; Guardiano 4 (inutilizzato)
	DEFB 255							; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost00_TheForgottenOutpostAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost00_TheForgottenOutpostUnused2:
	DEFB 0                                ; Riserva

Lost00_TheForgottenOutpostVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost00_TheForgottenOutpostUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost00_TheForgottenOutpostGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost00_TheForgottenOutpostGraphicGuardian:
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,48,12,112,14
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,12,48,14,112
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,48,12,112,14
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,12,48,14,112
	DEFB 3,192,7,224,15,240,12,48
	DEFB 31,248,31,248,15,240,7,224
	DEFB 11,208,27,216,59,220,63,252
	DEFB 30,120,24,24,24,24,24,24

	

