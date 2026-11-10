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
	; Riga 0
	DEFB 79,79,79,79,79,79,79,79
	DEFB 71,79,79,79,79,79,71,79
	DEFB 79,79,79,79,71,79,79,79
	DEFB 79,79,79,79,79,79,79,79
	; Riga 1
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 2
	DEFB 79,69,69,69,69,69,0,0
	DEFB 0,0,0,69,69,69,69,69
	DEFB 69,0,0,0,0,0,0,0
	DEFB 0,0,69,69,69,69,69,79
	; Riga 3
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,71,0,0,71
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 4
	DEFB 79,0,0,0,69,69,69,69
	DEFB 69,0,0,0,0,0,0,0
	DEFB 0,0,0,0,69,69,69,69
	DEFB 69,0,0,0,0,0,0,79
	; Riga 5
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 6
	DEFB 79,0,0,0,0,0,69,68
	DEFB 68,68,68,68,68,68,68,68
	DEFB 68,68,68,69,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 7
	DEFB 79,69,69,69,67,67,67,67
	DEFB 67,69,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 8
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 9
	DEFB 79,0,0,0,0,0,0,69
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,0,0,0,0,0,0,79
	; Riga 10
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 11
	DEFB 79,69,69,69,69,69,69,0
	DEFB 0,0,0,0,67,67,67,67
	DEFB 67,67,0,0,0,0,0,69
	DEFB 69,69,69,69,0,0,0,79
	; Riga 12
	DEFB 79,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,79
	; Riga 13
	DEFB 79,69,69,69,69,69,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,69,69,69,69,69,69,79
	; Riga 14
	DEFB 79,69,69,69,69,69,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,69,69,69,69,69,69,79
	; Riga 15
	DEFB 79,69,69,69,69,69,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,70,70,70,70,70,70,70
	DEFB 70,69,69,69,69,69,69,79

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost01_CrystalGrottoTile:
	DEFM "         Crystal Grotto         "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost01_CrystalGrottoBackground:
	DEFB 0, 0,0,0,0,0,0,0,0                 ; Tile 0: Sfondo (Attr 0 Nero)

Lost01_CrystalGrottoFloor:
	DEFB 69, 255,189,219,231,219,189,255,0         ; Tile 1: Pavimento di cristallo (Attr 69 = Cyan brillante)

Lost01_CrystalGrottoCrumblingFloor:
	DEFB 67, 255,219,165,90,165,66,36,0       ; Tile 2: Piattaforma fragile (Attr 67 = Magenta brillante)

Lost01_CrystalGrottoWall:
	DEFB 79, 170,213,186,237,186,87,170,213          ; Tile 3: Parete di geode (Attr 79 = Bianco su Blu scuro)

Lost01_CrystalGrottoConveyor:
	DEFB 68, 231,126,60,24,24,60,126,231      ; Tile 4: Nastro di cristalli (Attr 68 = Verde brillante)

Lost01_CrystalGrottoNasty1:
	DEFB 70, 24,24,60,60,126,126,255,255        ; Tile 5: Stalagmiti aguzze (Attr 70 = Giallo brillante)

Lost01_CrystalGrottoNasty2:
	DEFB 71, 255,255,126,126,60,60,24,24        ; Tile 6: Stalattiti pendenti (Attr 71 = Bianco brillante)

Lost01_CrystalGrottoExtra:
	DEFB 0, 0,0,0,0,0,0,0,0                 ; Tile 7: Extra (Inutilizzato)

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
; Spawn su Row 13, Col 2 (Y=104 pixel, Y*2 = 208)
Lost01_CrystalGrottoWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr: 23552 + (13 * 32) + 2 = 23970
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
; Row 6, Col 7, Lunghezza 12 tile, Direzione 0 (spinge a sinistra verso il ponte)
Lost01_CrystalGrottoConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra
	DEFW 28871                            ; Locazione VRAM Spectrum: Row 6, Col 7
	DEFB 12                               ; Lunghezza: 12 blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost01_CrystalGrottoBorderColor:
	DEFB 4                                ; Colore bordo MSX: 4 (Blu scuro)

Lost01_CrystalGrottoApexPause:
	DEFB 0                                ; Apex Pause standard (0)

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost01_CrystalGrottoLocationColorItems:
	DEFB 69                               ; Item 1: Gemma Cyan alta sinistra (Row 1, Col 4)
	DEFW 23588                            ; AttrAddr: 23552 + 1*32 + 4 = 23588
	DEFB 96, 255

	DEFB 70                               ; Item 2: Gemma Gialla alta destra (Row 1, Col 28)
	DEFW 23612                            ; AttrAddr: 23552 + 1*32 + 28 = 23612
	DEFB 96, 255

	DEFB 67                               ; Item 3: Gemma Magenta sopra il nastro (Row 5, Col 16)
	DEFW 23728                            ; AttrAddr: 23552 + 5*32 + 16 = 23728
	DEFB 96, 255

	DEFB 71                               ; Item 4: Gemma Bianca sul ponte fragile (Row 7, Col 6)
	DEFW 23782                            ; AttrAddr: 23552 + 7*32 + 6 = 23782
	DEFB 96, 255

	DEFB 69                               ; Item 5: Gemma Cyan bassa destra (Row 11, Col 25)
	DEFW 23929                            ; AttrAddr: 23552 + 11*32 + 25 = 23929
	DEFB 96, 255

	DEFB 255                              ; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
; Portale a Row 13, Col 28
Lost01_CrystalGrottoPortal:
	DEFB 71                               ; Attributo colore: Bianco brillante
	DEFB 255,255,146,73,182,219,255,255   ; Frame 0
	DEFB 146,73,182,219,255,255,146,73   ; Frame 1
	DEFB 182,219,255,255,146,73,182,219   ; Frame 2
	DEFB 255,255,146,73,182,219,255,255   ; Frame 3
	DEFW 23996                            ; AttrAddr: 23552 + 13*32 + 28 = 23996
	DEFW 26812                            ; ScrAddr: 24576 + 13*256 + 28 = 26812

; 692..699: Bitmap 8x8 grafica dell'Item (Diamante sfaccettato brillante)
Lost01_CrystalGrottoItemGraphic:
	DEFB 60, 126, 255, 255, 126, 60, 24, 0

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost01_CrystalGrottoInitialAir:
	DEFB 60                               ; Riserva aria: 60 pixel

Lost01_CrystalGrottoGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
; Guardiano di Cristallo su Row 8 (cammina su Row 9, da Col 7 a Col 23)
Lost01_CrystalGrottoHorizontalGuardians:
	DEFB 70                               ; Guardiano 1: Giallo brillante (70), velocità normale
	DEFW 23818                            ; Start AttrAddr: Row 8, Col 10 (23552 + 8*32 + 10 = 23818)
	DEFB 96                               ; Anim mask
	DEFB 0                                ; Frame iniziale: 0 (Destra)
	DEFB 7                                ; Min Col limit: 7
	DEFB 23                               ; Max Col limit: 23

	DEFB 255, 0, 0, 0, 0, 0, 0            ; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0              ; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0              ; Guardiano 4 (inutilizzato)
	DEFB 255                              ; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost01_CrystalGrottoAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost01_CrystalGrottoUnused2:
	DEFB 0                                ; Riserva

Lost01_CrystalGrottoVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost01_CrystalGrottoUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra / Elemento decorativo geode (32 byte)
Lost01_CrystalGrottoGraphicElement:
	DEFB 24, 60, 126, 255, 255, 126, 60, 24
	DEFB 24, 60, 126, 255, 255, 126, 60, 24
	DEFB 0, 24, 60, 126, 126, 60, 24, 0
	DEFB 0, 0, 24, 60, 60, 24, 0, 0

; 768..1023: Sprite del Guardiano di Cristallo (256 byte: 8 frame da 16x16 pixel)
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

