;===========================================================================
; Lost10_ToxicSteamVents.asm
;
; Lost in the Mine - Stanza 10: Toxic Steam Vents (1024 Bytes totali esatti)
;
; Lost10_ToxicSteamVentsLayout            Size 512 Byte, Offset   0
; Lost10_ToxicSteamVentsTile              Size  32 Byte, Offset 512
; Lost10_ToxicSteamVentsBackground        Size   9 Byte, Offset 544
; Lost10_ToxicSteamVentsFloor             Size   9 Byte, Offset 553
; Lost10_ToxicSteamVentsCrumblingFloor    Size   9 Byte, Offset 562
; Lost10_ToxicSteamVentsWall              Size   9 Byte, Offset 571
; Lost10_ToxicSteamVentsConveyor          Size   9 Byte, Offset 580
; Lost10_ToxicSteamVentsNasty1            Size   9 Byte, Offset 589
; Lost10_ToxicSteamVentsNasty2            Size   9 Byte, Offset 598
; Lost10_ToxicSteamVentsExtra             Size   9 Byte, Offset 607
; Lost10_ToxicSteamVentsWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost10_ToxicSteamVentsConveyorData      Size   4 Byte, Offset 623
; Lost10_ToxicSteamVentsBorderColor       Size   1 Byte, Offset 627
; Lost10_ToxicSteamVentsApexPause         Size   1 Byte, Offset 628
; Lost10_ToxicSteamVentsLocationColorItems Size 26 Byte, Offset 629
; Lost10_ToxicSteamVentsPortal            Size  37 Byte, Offset 655
; Lost10_ToxicSteamVentsItemGraphic       Size   8 Byte, Offset 692
; Lost10_ToxicSteamVentsInitialAir        Size   1 Byte, Offset 700
; Lost10_ToxicSteamVentsGameClock         Size   1 Byte, Offset 701
; Lost10_ToxicSteamVentsHorizontalGuardians Size 29 Byte, Offset 702
; Lost10_ToxicSteamVentsAirSpeed          Size   1 Byte, Offset 731
; Lost10_ToxicSteamVentsUnused2           Size   1 Byte, Offset 732
; Lost10_ToxicSteamVentsVGuardians        Size   1 Byte, Offset 733
; Lost10_ToxicSteamVentsUnused3           Size   2 Byte, Offset 734
; Lost10_ToxicSteamVentsGraphicElement    Size  32 Byte, Offset 736
; Lost10_ToxicSteamVentsGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost10_ToxicSteamVentsLayout:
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
	DEFB 19,0,70,70,70,70,0,0
	DEFB 0,0,0,0,0,70,70,70
	DEFB 70,70,70,70,70,0,0,0
	DEFB 0,0,0,0,70,70,70,19
	; Riga 3
	DEFB 19,0,0,0,0,0,0,0
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 71,0,0,0,0,0,0,19
	; Riga 4
	DEFB 19,0,0,0,70,70,70,70
	DEFB 19,19,0,0,0,70,70,70
	DEFB 70,70,70,70,70,0,0,0
	DEFB 19,19,70,70,70,70,0,19
	; Riga 5
	DEFB 19,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,19
	; Riga 6
	DEFB 19,0,0,0,0,0,0,0
	DEFB 19,19,0,0,70,68,68,68
	DEFB 68,68,68,68,70,0,0,0
	DEFB 19,19,0,0,0,0,0,19
	; Riga 7
	DEFB 19,0,70,70,70,70,0,0
	DEFB 19,19,0,0,67,67,67,67
	DEFB 0,67,67,67,67,0,0,0
	DEFB 19,19,0,70,70,70,70,19
	; Riga 8
	DEFB 19,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,19
	; Riga 9
	DEFB 19,0,0,0,70,70,70,70
	DEFB 19,19,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 19,19,70,70,70,70,0,19
	; Riga 10
	DEFB 19,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 19,19,0,0,0,0,0,19
	; Riga 11
	DEFB 19,0,70,70,70,70,0,0
	DEFB 19,19,0,0,0,67,67,67
	DEFB 67,67,67,67,67,67,0,0
	DEFB 19,19,0,70,70,70,70,19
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
Lost10_ToxicSteamVentsTile:
	DEFM "       Toxic Steam Vents        "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost10_ToxicSteamVentsBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost10_ToxicSteamVentsFloor:
	DEFB 70, 255,170,255,85,255,170,255,0

Lost10_ToxicSteamVentsCrumblingFloor:
	DEFB 67, 255,129,165,90,66,36,24,0

Lost10_ToxicSteamVentsWall:
	DEFB 19, 219,219,255,219,219,255,219,219

Lost10_ToxicSteamVentsConveyor:
	DEFB 68, 255,126,60,24,24,60,126,255

Lost10_ToxicSteamVentsNasty1:
	DEFB 66, 36,90,165,255,126,255,255,255

Lost10_ToxicSteamVentsNasty2:
	DEFB 71, 126,255,219,126,60,24,0,0

Lost10_ToxicSteamVentsExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost10_ToxicSteamVentsWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost10_ToxicSteamVentsConveyorData:
	DEFB 1                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28877                            ; Locazione VRAM Spectrum
	DEFB 7                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost10_ToxicSteamVentsBorderColor:
	DEFB 3                                ; Colore bordo MSX

Lost10_ToxicSteamVentsApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost10_ToxicSteamVentsLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 5, Col 16)
	DEFW 23728							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 15)
	DEFW 23887							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 11, Col 27)
	DEFW 23931							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost10_ToxicSteamVentsPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost10_ToxicSteamVentsItemGraphic:
	DEFB 60, 126, 157, 185, 185, 157, 126, 60

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost10_ToxicSteamVentsInitialAir:
	DEFB 60                               ; Riserva aria

Lost10_ToxicSteamVentsGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost10_ToxicSteamVentsHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23788							; Start AttrAddr: Row 7, Col 12
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 9								; Min Col limit
	DEFB 20								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost10_ToxicSteamVentsAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost10_ToxicSteamVentsUnused2:
	DEFB 0                                ; Riserva

Lost10_ToxicSteamVentsVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost10_ToxicSteamVentsUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost10_ToxicSteamVentsGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost10_ToxicSteamVentsGraphicGuardian:
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,48,12,96,6,64,2
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,24,24,24,24,16,8
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,12,48,6,96,2,64
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,24,24,24,24,16,8
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,48,12,96,6,64,2
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,24,24,24,24,16,8
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,12,48,6,96,2,64
	DEFB 3,192,7,224,14,112,28,56
	DEFB 56,28,120,30,126,126,127,254
	DEFB 63,252,31,248,63,252,126,126
	DEFB 120,30,24,24,24,24,16,8

