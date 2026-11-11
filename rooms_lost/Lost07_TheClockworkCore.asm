;===========================================================================
; Lost07_TheClockworkCore.asm
;
; Lost in the Mine - Stanza 07: The Clockwork Core (1024 Bytes totali esatti)
;
; Lost07_TheClockworkCoreLayout            Size 512 Byte, Offset   0
; Lost07_TheClockworkCoreTile              Size  32 Byte, Offset 512
; Lost07_TheClockworkCoreBackground        Size   9 Byte, Offset 544
; Lost07_TheClockworkCoreFloor             Size   9 Byte, Offset 553
; Lost07_TheClockworkCoreCrumblingFloor    Size   9 Byte, Offset 562
; Lost07_TheClockworkCoreWall              Size   9 Byte, Offset 571
; Lost07_TheClockworkCoreConveyor          Size   9 Byte, Offset 580
; Lost07_TheClockworkCoreNasty1            Size   9 Byte, Offset 589
; Lost07_TheClockworkCoreNasty2            Size   9 Byte, Offset 598
; Lost07_TheClockworkCoreExtra             Size   9 Byte, Offset 607
; Lost07_TheClockworkCoreWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost07_TheClockworkCoreConveyorData      Size   4 Byte, Offset 623
; Lost07_TheClockworkCoreBorderColor       Size   1 Byte, Offset 627
; Lost07_TheClockworkCoreApexPause         Size   1 Byte, Offset 628
; Lost07_TheClockworkCoreLocationColorItems Size 26 Byte, Offset 629
; Lost07_TheClockworkCorePortal            Size  37 Byte, Offset 655
; Lost07_TheClockworkCoreItemGraphic       Size   8 Byte, Offset 692
; Lost07_TheClockworkCoreInitialAir        Size   1 Byte, Offset 700
; Lost07_TheClockworkCoreGameClock         Size   1 Byte, Offset 701
; Lost07_TheClockworkCoreHorizontalGuardians Size 29 Byte, Offset 702
; Lost07_TheClockworkCoreAirSpeed          Size   1 Byte, Offset 731
; Lost07_TheClockworkCoreUnused2           Size   1 Byte, Offset 732
; Lost07_TheClockworkCoreVGuardians        Size   1 Byte, Offset 733
; Lost07_TheClockworkCoreUnused3           Size   2 Byte, Offset 734
; Lost07_TheClockworkCoreGraphicElement    Size  32 Byte, Offset 736
; Lost07_TheClockworkCoreGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost07_TheClockworkCoreLayout:
	; Riga 0
	DEFB 19,19,19,19,19,19,19,19
	DEFB 19,19,19,19,19,19,19,19
	DEFB 19,19,19,19,19,19,19,19
	DEFB 19,19,19,19,19,19,19,19
	; Riga 1
	DEFB 19,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 2
	DEFB 19,0,0,0,70,70,70,0
	DEFB 0,0,0,0,0,0,0,70
	DEFB 70,70,70,0,0,0,0,0
	DEFB 0,0,0,70,70,70,0,19
	; Riga 3
	DEFB 19,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,71
	DEFB 0,0,71,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 4
	DEFB 19,0,70,70,70,0,0,0
	DEFB 0,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,0,0,0,0,70,70,19
	; Riga 5
	DEFB 19,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 6
	DEFB 19,0,0,0,0,0,0,70
	DEFB 68,68,68,68,68,68,68,68
	DEFB 68,68,68,68,68,68,70,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 7
	DEFB 19,0,0,70,70,70,70,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,70,70,70,70,19
	; Riga 8
	DEFB 19,0,0,0,0,0,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,0,0,0,19
	; Riga 9
	DEFB 19,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 10
	DEFB 19,0,70,70,70,0,0,0
	DEFB 0,0,0,67,67,67,67,0
	DEFB 0,0,0,67,67,67,67,0
	DEFB 0,0,0,0,0,70,70,19
	; Riga 11
	DEFB 19,0,0,0,0,70,70,70
	DEFB 70,70,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,0,0,19
	; Riga 12
	DEFB 19,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,19
	; Riga 13
	DEFB 19,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,19
	; Riga 14
	DEFB 19,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,19
	; Riga 15
	DEFB 19,0,70,70,70,70,70,70
	DEFB 66,66,66,66,66,66,66,66
	DEFB 66,66,66,66,66,66,66,66
	DEFB 70,70,70,70,70,70,0,19

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost07_TheClockworkCoreTile:
	DEFM "       The Clockwork Core       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost07_TheClockworkCoreBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost07_TheClockworkCoreFloor:
	DEFB 70, 255,195,195,255,231,231,255,0

Lost07_TheClockworkCoreCrumblingFloor:
	DEFB 67, 255,129,189,165,90,36,24,0

Lost07_TheClockworkCoreWall:
	DEFB 19, 255,129,165,129,129,165,129,255

Lost07_TheClockworkCoreConveyor:
	DEFB 68, 255,0,255,0,255,0,255,0

Lost07_TheClockworkCoreNasty1:
	DEFB 66, 129,66,36,24,24,36,66,129

Lost07_TheClockworkCoreNasty2:
	DEFB 71, 255,126,60,24,24,60,126,255

Lost07_TheClockworkCoreExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost07_TheClockworkCoreWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost07_TheClockworkCoreConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28872                            ; Locazione VRAM Spectrum
	DEFB 13                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost07_TheClockworkCoreBorderColor:
	DEFB 1                                ; Colore bordo MSX

Lost07_TheClockworkCoreApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost07_TheClockworkCoreLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 4)
	DEFW 23588							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 27)
	DEFW 23611							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 9, Col 12)
	DEFW 23852							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 9, Col 20)
	DEFW 23860							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost07_TheClockworkCorePortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost07_TheClockworkCoreItemGraphic:
	DEFB 60, 126, 219, 255, 219, 126, 60, 0

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost07_TheClockworkCoreInitialAir:
	DEFB 60                               ; Riserva aria

Lost07_TheClockworkCoreGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost07_TheClockworkCoreHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23754							; Start AttrAddr: Row 6, Col 10
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 6								; Min Col limit
	DEFB 26								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost07_TheClockworkCoreAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost07_TheClockworkCoreUnused2:
	DEFB 0                                ; Riserva

Lost07_TheClockworkCoreVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost07_TheClockworkCoreUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost07_TheClockworkCoreGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost07_TheClockworkCoreGraphicGuardian:
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,48,12,112,14
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,12,48,14,112
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,48,12,112,14
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,24,24,24,24
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,12,48,14,112
	DEFB 7,224,15,240,24,24,27,216
	DEFB 27,216,31,248,15,240,63,252
	DEFB 127,254,123,222,123,222,63,252
	DEFB 30,120,24,24,24,24,24,24

