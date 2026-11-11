;===========================================================================
; Lost06_CrumblingAqueduct.asm
;
; Lost in the Mine - Stanza 06: Crumbling Aqueduct (1024 Bytes totali esatti)
;
; Lost06_CrumblingAqueductLayout            Size 512 Byte, Offset   0
; Lost06_CrumblingAqueductTile              Size  32 Byte, Offset 512
; Lost06_CrumblingAqueductBackground        Size   9 Byte, Offset 544
; Lost06_CrumblingAqueductFloor             Size   9 Byte, Offset 553
; Lost06_CrumblingAqueductCrumblingFloor    Size   9 Byte, Offset 562
; Lost06_CrumblingAqueductWall              Size   9 Byte, Offset 571
; Lost06_CrumblingAqueductConveyor          Size   9 Byte, Offset 580
; Lost06_CrumblingAqueductNasty1            Size   9 Byte, Offset 589
; Lost06_CrumblingAqueductNasty2            Size   9 Byte, Offset 598
; Lost06_CrumblingAqueductExtra             Size   9 Byte, Offset 607
; Lost06_CrumblingAqueductWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost06_CrumblingAqueductConveyorData      Size   4 Byte, Offset 623
; Lost06_CrumblingAqueductBorderColor       Size   1 Byte, Offset 627
; Lost06_CrumblingAqueductApexPause         Size   1 Byte, Offset 628
; Lost06_CrumblingAqueductLocationColorItems Size 26 Byte, Offset 629
; Lost06_CrumblingAqueductPortal            Size  37 Byte, Offset 655
; Lost06_CrumblingAqueductItemGraphic       Size   8 Byte, Offset 692
; Lost06_CrumblingAqueductInitialAir        Size   1 Byte, Offset 700
; Lost06_CrumblingAqueductGameClock         Size   1 Byte, Offset 701
; Lost06_CrumblingAqueductHorizontalGuardians Size 29 Byte, Offset 702
; Lost06_CrumblingAqueductAirSpeed          Size   1 Byte, Offset 731
; Lost06_CrumblingAqueductUnused2           Size   1 Byte, Offset 732
; Lost06_CrumblingAqueductVGuardians        Size   1 Byte, Offset 733
; Lost06_CrumblingAqueductUnused3           Size   2 Byte, Offset 734
; Lost06_CrumblingAqueductGraphicElement    Size  32 Byte, Offset 736
; Lost06_CrumblingAqueductGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost06_CrumblingAqueductLayout:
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
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,70,70,70,70,0,22
	; Riga 3
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 4
	DEFB 22,0,70,70,67,67,67,67
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,69,67
	DEFB 67,67,67,70,70,0,0,22
	; Riga 5
	DEFB 22,0,0,0,70,70,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,70,70,0,0,0,22
	; Riga 6
	DEFB 22,0,0,0,0,0,70,70
	DEFB 70,70,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,70,70
	DEFB 70,70,0,0,0,0,0,22
	; Riga 7
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 8
	DEFB 22,0,70,70,70,0,0,0
	DEFB 22,22,0,0,0,0,22,22
	DEFB 0,0,0,0,22,22,0,0
	DEFB 0,0,70,70,70,0,0,22
	; Riga 9
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,22,0,70,70,70,70,70
	DEFB 70,22,22,0,22,22,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 10
	DEFB 22,0,70,70,70,70,70,0
	DEFB 22,22,0,70,70,70,70,70
	DEFB 70,22,22,0,22,22,0,0
	DEFB 0,70,70,70,70,70,70,22
	; Riga 11
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,22,22,0,22,22,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 12
	DEFB 22,0,0,0,67,67,67,67
	DEFB 22,22,0,0,67,67,67,67
	DEFB 0,0,22,22,0,22,22,0
	DEFB 67,67,67,67,0,0,0,22
	; Riga 13
	DEFB 22,0,70,70,70,70,70,70
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,22,22,0,22,22,0
	DEFB 70,70,70,70,70,70,0,22
	; Riga 14
	DEFB 22,0,70,70,70,70,70,70
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,22,22,0,22,22,0
	DEFB 70,70,70,70,70,70,0,22
	; Riga 15
	DEFB 22,0,70,70,70,70,70,70
	DEFB 22,22,65,65,65,65,65,65
	DEFB 65,65,22,22,65,22,22,65
	DEFB 70,70,70,70,70,70,0,22

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost06_CrumblingAqueductTile:
	DEFM "       Crumbling Aqueduct       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost06_CrumblingAqueductBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost06_CrumblingAqueductFloor:
	DEFB 70, 255,255,129,129,129,255,255,0

Lost06_CrumblingAqueductCrumblingFloor:
	DEFB 67, 255,219,165,90,66,36,16,0

Lost06_CrumblingAqueductWall:
	DEFB 22, 255,131,131,255,248,248,248,255

Lost06_CrumblingAqueductConveyor:
	DEFB 69, 255,126,60,24,24,60,126,255

Lost06_CrumblingAqueductNasty1:
	DEFB 65, 16,40,68,130,254,255,255,255

Lost06_CrumblingAqueductNasty2:
	DEFB 71, 255,126,90,36,24,0,0,0

Lost06_CrumblingAqueductExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost06_CrumblingAqueductWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost06_CrumblingAqueductConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28808                            ; Locazione VRAM Spectrum
	DEFB 15                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost06_CrumblingAqueductBorderColor:
	DEFB 4                                ; Colore bordo MSX

Lost06_CrumblingAqueductApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost06_CrumblingAqueductLocationColorItems:
	DEFB 70								; Item 1 Attr (Row 1, Col 3)
	DEFW 23587							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 2 Attr (Row 1, Col 28)
	DEFW 23612							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 3 Attr (Row 3, Col 16)
	DEFW 23664							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 11, Col 13)
	DEFW 23917							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 5 Attr (Row 11, Col 26)
	DEFW 23930							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost06_CrumblingAqueductPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost06_CrumblingAqueductItemGraphic:
	DEFB 60, 126, 153, 165, 165, 153, 126, 60

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost06_CrumblingAqueductInitialAir:
	DEFB 60                               ; Riserva aria

Lost06_CrumblingAqueductGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost06_CrumblingAqueductHorizontalGuardians:
	DEFB 70							; Guardiano 1: Attr
	DEFW 23787							; Start AttrAddr: Row 7, Col 11
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 11								; Min Col limit
	DEFB 16								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost06_CrumblingAqueductAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost06_CrumblingAqueductUnused2:
	DEFB 0                                ; Riserva

Lost06_CrumblingAqueductVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost06_CrumblingAqueductUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost06_CrumblingAqueductGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost06_CrumblingAqueductGraphicGuardian:
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,48,12,96,6,64,2
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,12,48,6,96,2,64
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,48,12,96,6,64,2
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,12,48,6,96,2,64
	DEFB 6,96,15,240,31,248,59,220
	DEFB 63,252,127,254,127,254,63,252
	DEFB 31,248,63,252,126,126,60,60
	DEFB 24,24,24,24,24,24,16,8

