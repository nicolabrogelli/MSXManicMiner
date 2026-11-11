;===========================================================================
; Lost14_ForgottenTrainStation.asm
;
; Lost in the Mine - Stanza 14: Forgotten Train Station (1024 Bytes totali esatti)
;
; Lost14_ForgottenTrainStationLayout            Size 512 Byte, Offset   0
; Lost14_ForgottenTrainStationTile              Size  32 Byte, Offset 512
; Lost14_ForgottenTrainStationBackground        Size   9 Byte, Offset 544
; Lost14_ForgottenTrainStationFloor             Size   9 Byte, Offset 553
; Lost14_ForgottenTrainStationCrumblingFloor    Size   9 Byte, Offset 562
; Lost14_ForgottenTrainStationWall              Size   9 Byte, Offset 571
; Lost14_ForgottenTrainStationConveyor          Size   9 Byte, Offset 580
; Lost14_ForgottenTrainStationNasty1            Size   9 Byte, Offset 589
; Lost14_ForgottenTrainStationNasty2            Size   9 Byte, Offset 598
; Lost14_ForgottenTrainStationExtra             Size   9 Byte, Offset 607
; Lost14_ForgottenTrainStationWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost14_ForgottenTrainStationConveyorData      Size   4 Byte, Offset 623
; Lost14_ForgottenTrainStationBorderColor       Size   1 Byte, Offset 627
; Lost14_ForgottenTrainStationApexPause         Size   1 Byte, Offset 628
; Lost14_ForgottenTrainStationLocationColorItems Size 26 Byte, Offset 629
; Lost14_ForgottenTrainStationPortal            Size  37 Byte, Offset 655
; Lost14_ForgottenTrainStationItemGraphic       Size   8 Byte, Offset 692
; Lost14_ForgottenTrainStationInitialAir        Size   1 Byte, Offset 700
; Lost14_ForgottenTrainStationGameClock         Size   1 Byte, Offset 701
; Lost14_ForgottenTrainStationHorizontalGuardians Size 29 Byte, Offset 702
; Lost14_ForgottenTrainStationAirSpeed          Size   1 Byte, Offset 731
; Lost14_ForgottenTrainStationUnused2           Size   1 Byte, Offset 732
; Lost14_ForgottenTrainStationVGuardians        Size   1 Byte, Offset 733
; Lost14_ForgottenTrainStationUnused3           Size   2 Byte, Offset 734
; Lost14_ForgottenTrainStationGraphicElement    Size  32 Byte, Offset 736
; Lost14_ForgottenTrainStationGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost14_ForgottenTrainStationLayout:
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
	DEFB 22,0,70,70,70,70,0,0
	DEFB 0,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,0
	DEFB 0,0,70,70,70,70,0,22
	; Riga 3
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,66,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,66,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 4
	DEFB 22,0,0,0,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,0,0,0,22
	; Riga 5
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 6
	DEFB 22,0,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,22
	; Riga 7
	DEFB 22,0,0,0,0,0,0,0
	DEFB 67,67,67,67,0,0,0,0
	DEFB 0,0,0,0,67,67,67,67
	DEFB 0,0,0,0,0,0,0,22
	; Riga 8
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 9
	DEFB 22,0,70,70,70,70,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,70,70,70,70,0,22
	; Riga 10
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	DEFB 0,0,0,0,0,0,0,22
	; Riga 11
	DEFB 22,0,70,70,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 71,71,71,71,70,70,0,22
	; Riga 12
	DEFB 22,0,70,70,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,70,70,0,22
	; Riga 13
	DEFB 22,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,22
	; Riga 14
	DEFB 22,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,22
	; Riga 15
	DEFB 22,0,70,70,70,70,70,70
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,69,69
	DEFB 70,70,70,70,70,70,0,22

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost14_ForgottenTrainStationTile:
	DEFM "    Forgotten Train Station     "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost14_ForgottenTrainStationBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost14_ForgottenTrainStationFloor:
	DEFB 70, 255,255,189,189,189,255,255,0

Lost14_ForgottenTrainStationCrumblingFloor:
	DEFB 67, 255,129,165,90,66,36,24,0

Lost14_ForgottenTrainStationWall:
	DEFB 22, 255,130,130,255,244,244,244,255

Lost14_ForgottenTrainStationConveyor:
	DEFB 71, 255,0,255,126,126,255,0,255

Lost14_ForgottenTrainStationNasty1:
	DEFB 69, 129,66,36,24,24,36,66,255

Lost14_ForgottenTrainStationNasty2:
	DEFB 66, 255,60,126,153,153,126,60,24

Lost14_ForgottenTrainStationExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost14_ForgottenTrainStationWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost14_ForgottenTrainStationConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 30820                            ; Locazione VRAM Spectrum
	DEFB 24                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost14_ForgottenTrainStationBorderColor:
	DEFB 2                                ; Colore bordo MSX

Lost14_ForgottenTrainStationApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost14_ForgottenTrainStationLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 3 Attr (Row 5, Col 16)
	DEFW 23728							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 12)
	DEFW 23884							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 5 Attr (Row 10, Col 20)
	DEFW 23892							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost14_ForgottenTrainStationPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost14_ForgottenTrainStationItemGraphic:
	DEFB 60, 126, 157, 185, 185, 157, 126, 60

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost14_ForgottenTrainStationInitialAir:
	DEFB 60                               ; Riserva aria

Lost14_ForgottenTrainStationGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost14_ForgottenTrainStationHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23690							; Start AttrAddr: Row 4, Col 10
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 4								; Min Col limit
	DEFB 26								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost14_ForgottenTrainStationAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost14_ForgottenTrainStationUnused2:
	DEFB 0                                ; Riserva

Lost14_ForgottenTrainStationVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost14_ForgottenTrainStationUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost14_ForgottenTrainStationGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost14_ForgottenTrainStationGraphicGuardian:
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,56,28,112,14
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,14,112,7,224
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,56,28,112,14
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,14,112,7,224
	DEFB 7,224,15,240,31,248,28,56
	DEFB 31,248,15,240,7,224,15,240
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56

