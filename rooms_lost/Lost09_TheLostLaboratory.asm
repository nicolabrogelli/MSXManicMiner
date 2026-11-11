;===========================================================================
; Lost09_TheLostLaboratory.asm
;
; Lost in the Mine - Stanza 09: The Lost Laboratory (1024 Bytes totali esatti)
;
; Lost09_TheLostLaboratoryLayout            Size 512 Byte, Offset   0
; Lost09_TheLostLaboratoryTile              Size  32 Byte, Offset 512
; Lost09_TheLostLaboratoryBackground        Size   9 Byte, Offset 544
; Lost09_TheLostLaboratoryFloor             Size   9 Byte, Offset 553
; Lost09_TheLostLaboratoryCrumblingFloor    Size   9 Byte, Offset 562
; Lost09_TheLostLaboratoryWall              Size   9 Byte, Offset 571
; Lost09_TheLostLaboratoryConveyor          Size   9 Byte, Offset 580
; Lost09_TheLostLaboratoryNasty1            Size   9 Byte, Offset 589
; Lost09_TheLostLaboratoryNasty2            Size   9 Byte, Offset 598
; Lost09_TheLostLaboratoryExtra             Size   9 Byte, Offset 607
; Lost09_TheLostLaboratoryWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost09_TheLostLaboratoryConveyorData      Size   4 Byte, Offset 623
; Lost09_TheLostLaboratoryBorderColor       Size   1 Byte, Offset 627
; Lost09_TheLostLaboratoryApexPause         Size   1 Byte, Offset 628
; Lost09_TheLostLaboratoryLocationColorItems Size 26 Byte, Offset 629
; Lost09_TheLostLaboratoryPortal            Size  37 Byte, Offset 655
; Lost09_TheLostLaboratoryItemGraphic       Size   8 Byte, Offset 692
; Lost09_TheLostLaboratoryInitialAir        Size   1 Byte, Offset 700
; Lost09_TheLostLaboratoryGameClock         Size   1 Byte, Offset 701
; Lost09_TheLostLaboratoryHorizontalGuardians Size 29 Byte, Offset 702
; Lost09_TheLostLaboratoryAirSpeed          Size   1 Byte, Offset 731
; Lost09_TheLostLaboratoryUnused2           Size   1 Byte, Offset 732
; Lost09_TheLostLaboratoryVGuardians        Size   1 Byte, Offset 733
; Lost09_TheLostLaboratoryUnused3           Size   2 Byte, Offset 734
; Lost09_TheLostLaboratoryGraphicElement    Size  32 Byte, Offset 736
; Lost09_TheLostLaboratoryGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost09_TheLostLaboratoryLayout:
	; Riga 0
	DEFB 21,21,21,21,21,21,21,21
	DEFB 21,21,21,21,21,21,21,21
	DEFB 21,21,21,21,21,21,21,21
	DEFB 21,21,21,21,21,21,21,21
	; Riga 1
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 2
	DEFB 21,0,69,69,69,69,69,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,69,69,69,69,69,0,21
	; Riga 3
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,70,0,0,0,0,0,21
	; Riga 4
	DEFB 21,0,0,0,69,69,69,69
	DEFB 69,0,0,0,0,0,21,0
	DEFB 0,21,0,0,0,0,0,69
	DEFB 69,69,69,69,0,0,0,21
	; Riga 5
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,21,0
	DEFB 0,21,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 6
	DEFB 21,0,0,0,0,0,0,0
	DEFB 69,68,68,68,68,68,21,0
	DEFB 0,21,68,68,68,68,68,69
	DEFB 0,0,0,0,0,0,0,21
	; Riga 7
	DEFB 21,0,69,69,69,69,0,0
	DEFB 0,0,0,21,0,0,0,0
	DEFB 0,0,0,0,21,0,0,0
	DEFB 0,0,69,69,69,69,0,21
	; Riga 8
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,21,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,21,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 9
	DEFB 21,0,0,0,69,69,69,69
	DEFB 69,21,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,21,69
	DEFB 69,69,69,69,0,0,0,21
	; Riga 10
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 11
	DEFB 21,0,69,69,69,69,69,0
	DEFB 0,0,0,67,67,67,67,0
	DEFB 0,67,67,67,67,0,0,0
	DEFB 0,69,69,69,69,69,0,21
	; Riga 12
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 13
	DEFB 21,0,69,69,69,69,69,69
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 69,69,69,69,69,69,0,21
	; Riga 14
	DEFB 21,0,69,69,69,69,69,69
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 69,69,69,69,69,69,0,21
	; Riga 15
	DEFB 21,0,69,69,69,69,69,69
	DEFB 66,66,66,66,66,66,66,66
	DEFB 66,66,66,66,66,66,66,66
	DEFB 69,69,69,69,69,69,0,21

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost09_TheLostLaboratoryTile:
	DEFM "      The Lost Laboratory       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost09_TheLostLaboratoryBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost09_TheLostLaboratoryFloor:
	DEFB 69, 255,255,195,195,195,255,255,0

Lost09_TheLostLaboratoryCrumblingFloor:
	DEFB 67, 255,165,165,90,90,36,24,0

Lost09_TheLostLaboratoryWall:
	DEFB 21, 255,137,137,255,145,145,145,255

Lost09_TheLostLaboratoryConveyor:
	DEFB 68, 240,102,240,102,0,153,255,0

Lost09_TheLostLaboratoryNasty1:
	DEFB 66, 0,36,90,189,126,255,255,255

Lost09_TheLostLaboratoryNasty2:
	DEFB 70, 24,24,60,60,24,24,0,24

Lost09_TheLostLaboratoryExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost09_TheLostLaboratoryWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost09_TheLostLaboratoryConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28873                            ; Locazione VRAM Spectrum
	DEFB 5                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost09_TheLostLaboratoryBorderColor:
	DEFB 5                                ; Colore bordo MSX

Lost09_TheLostLaboratoryApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost09_TheLostLaboratoryLocationColorItems:
	DEFB 69								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 7, Col 15)
	DEFW 23791							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 12)
	DEFW 23884							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 5 Attr (Row 10, Col 19)
	DEFW 23891							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost09_TheLostLaboratoryPortal:
	DEFB 69                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost09_TheLostLaboratoryItemGraphic:
	DEFB 24, 24, 60, 60, 126, 255, 255, 126

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost09_TheLostLaboratoryInitialAir:
	DEFB 60                               ; Riserva aria

Lost09_TheLostLaboratoryGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost09_TheLostLaboratoryHorizontalGuardians:
	DEFB 68							; Guardiano 1: Attr
	DEFW 23787							; Start AttrAddr: Row 7, Col 11
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 10								; Min Col limit
	DEFB 21								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost09_TheLostLaboratoryAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost09_TheLostLaboratoryUnused2:
	DEFB 0                                ; Riserva

Lost09_TheLostLaboratoryVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost09_TheLostLaboratoryUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost09_TheLostLaboratoryGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost09_TheLostLaboratoryGraphicGuardian:
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,66,66,66,129,129,66
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,36,36,24,24,24,24
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,66,66,129,66,66,129
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,36,36,24,24,24,24
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,66,66,129,66,66,129
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,36,36,24,24,24,24
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,66,66,66,129,129,66
	DEFB 3,192,7,224,15,240,30,120
	DEFB 26,88,31,248,15,240,63,252
	DEFB 127,254,127,254,63,252,30,120
	DEFB 36,36,36,36,24,24,24,24

