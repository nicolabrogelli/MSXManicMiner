;===========================================================================
; Lost12_ChasmOfDespair.asm
;
; Lost in the Mine - Stanza 12: Chasm of Despair (1024 Bytes totali esatti)
;
; Lost12_ChasmOfDespairLayout            Size 512 Byte, Offset   0
; Lost12_ChasmOfDespairTile              Size  32 Byte, Offset 512
; Lost12_ChasmOfDespairBackground        Size   9 Byte, Offset 544
; Lost12_ChasmOfDespairFloor             Size   9 Byte, Offset 553
; Lost12_ChasmOfDespairCrumblingFloor    Size   9 Byte, Offset 562
; Lost12_ChasmOfDespairWall              Size   9 Byte, Offset 571
; Lost12_ChasmOfDespairConveyor          Size   9 Byte, Offset 580
; Lost12_ChasmOfDespairNasty1            Size   9 Byte, Offset 589
; Lost12_ChasmOfDespairNasty2            Size   9 Byte, Offset 598
; Lost12_ChasmOfDespairExtra             Size   9 Byte, Offset 607
; Lost12_ChasmOfDespairWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost12_ChasmOfDespairConveyorData      Size   4 Byte, Offset 623
; Lost12_ChasmOfDespairBorderColor       Size   1 Byte, Offset 627
; Lost12_ChasmOfDespairApexPause         Size   1 Byte, Offset 628
; Lost12_ChasmOfDespairLocationColorItems Size 26 Byte, Offset 629
; Lost12_ChasmOfDespairPortal            Size  37 Byte, Offset 655
; Lost12_ChasmOfDespairItemGraphic       Size   8 Byte, Offset 692
; Lost12_ChasmOfDespairInitialAir        Size   1 Byte, Offset 700
; Lost12_ChasmOfDespairGameClock         Size   1 Byte, Offset 701
; Lost12_ChasmOfDespairHorizontalGuardians Size 29 Byte, Offset 702
; Lost12_ChasmOfDespairAirSpeed          Size   1 Byte, Offset 731
; Lost12_ChasmOfDespairUnused2           Size   1 Byte, Offset 732
; Lost12_ChasmOfDespairVGuardians        Size   1 Byte, Offset 733
; Lost12_ChasmOfDespairUnused3           Size   2 Byte, Offset 734
; Lost12_ChasmOfDespairGraphicElement    Size  32 Byte, Offset 736
; Lost12_ChasmOfDespairGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost12_ChasmOfDespairLayout:
	; Riga 0
	DEFB 18,18,18,18,18,18,18,18
	DEFB 18,18,18,18,18,18,18,18
	DEFB 18,18,18,18,18,18,18,18
	DEFB 18,18,18,18,18,18,18,18
	; Riga 1
	DEFB 18,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,18
	; Riga 2
	DEFB 18,0,70,70,70,70,70,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,70,70,70,70,70,0,18
	; Riga 3
	DEFB 18,0,0,0,71,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,71,0,0,0,18
	; Riga 4
	DEFB 18,0,70,70,70,70,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,70,70,70,70,0,18
	; Riga 5
	DEFB 18,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,18
	; Riga 6
	DEFB 18,0,0,0,0,0,0,0
	DEFB 0,0,0,70,68,68,68,68
	DEFB 68,68,68,68,68,70,0,0
	DEFB 0,0,0,0,0,0,0,18
	; Riga 7
	DEFB 18,0,70,70,70,70,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,70,70,70,70,0,18
	; Riga 8
	DEFB 18,0,0,0,0,0,0,0
	DEFB 67,67,0,0,0,0,67,67
	DEFB 0,0,0,0,67,67,0,0
	DEFB 0,0,67,67,0,0,0,18
	; Riga 9
	DEFB 18,0,0,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,0,0,18
	; Riga 10
	DEFB 18,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,18
	; Riga 11
	DEFB 18,0,70,70,70,70,0,0
	DEFB 0,0,0,67,67,67,0,0
	DEFB 0,0,0,0,0,0,67,67
	DEFB 67,0,0,70,70,70,70,18
	; Riga 12
	DEFB 18,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,18
	; Riga 13
	DEFB 18,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,18
	; Riga 14
	DEFB 18,0,70,70,70,70,70,70
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 70,70,70,70,70,70,0,18
	; Riga 15
	DEFB 18,0,70,70,70,70,70,70
	DEFB 66,66,66,66,66,66,66,66
	DEFB 66,66,66,66,66,66,66,66
	DEFB 70,70,70,70,70,70,0,18

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost12_ChasmOfDespairTile:
	DEFM "        Chasm of Despair        "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost12_ChasmOfDespairBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost12_ChasmOfDespairFloor:
	DEFB 70, 255,231,129,129,129,231,255,0

Lost12_ChasmOfDespairCrumblingFloor:
	DEFB 67, 255,189,90,36,24,16,0,0

Lost12_ChasmOfDespairWall:
	DEFB 18, 170,85,195,60,170,85,195,60

Lost12_ChasmOfDespairConveyor:
	DEFB 68, 255,129,66,36,36,66,129,255

Lost12_ChasmOfDespairNasty1:
	DEFB 66, 16,40,68,130,68,130,255,255

Lost12_ChasmOfDespairNasty2:
	DEFB 71, 255,255,126,60,24,24,0,0

Lost12_ChasmOfDespairExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost12_ChasmOfDespairWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost12_ChasmOfDespairConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28876                            ; Locazione VRAM Spectrum
	DEFB 9                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost12_ChasmOfDespairBorderColor:
	DEFB 1                                ; Colore bordo MSX

Lost12_ChasmOfDespairApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost12_ChasmOfDespairLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 68								; Item 3 Attr (Row 5, Col 15)
	DEFW 23727							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 12)
	DEFW 23884							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 10, Col 20)
	DEFW 23892							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost12_ChasmOfDespairPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost12_ChasmOfDespairItemGraphic:
	DEFB 24, 60, 126, 255, 255, 126, 60, 24

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost12_ChasmOfDespairInitialAir:
	DEFB 60                               ; Riserva aria

Lost12_ChasmOfDespairGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost12_ChasmOfDespairHorizontalGuardians:
	DEFB 66							; Guardiano 1: Attr
	DEFW 23784							; Start AttrAddr: Row 7, Col 8
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 4								; Min Col limit
	DEFB 26								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost12_ChasmOfDespairAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost12_ChasmOfDespairUnused2:
	DEFB 0                                ; Riserva

Lost12_ChasmOfDespairVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost12_ChasmOfDespairUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost12_ChasmOfDespairGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost12_ChasmOfDespairGraphicGuardian:
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,48,12,96,6,64,2
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,12,48,6,96,2,64
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,48,12,96,6,64,2
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,12,48,6,96,2,64
	DEFB 6,96,15,240,31,248,63,252
	DEFB 125,190,127,254,63,252,31,248
	DEFB 63,252,127,254,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8

