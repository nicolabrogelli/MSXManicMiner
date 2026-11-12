;===========================================================================
; Lost04_AncientDwarvenForge.asm
;
; Lost in the Mine - Stanza 04: Ancient Dwarven Forge (1024 Bytes totali esatti)
;
; Lost04_AncientDwarvenForgeLayout            Size 512 Byte, Offset   0
; Lost04_AncientDwarvenForgeTile              Size  32 Byte, Offset 512
; Lost04_AncientDwarvenForgeBackground        Size   9 Byte, Offset 544
; Lost04_AncientDwarvenForgeFloor             Size   9 Byte, Offset 553
; Lost04_AncientDwarvenForgeCrumblingFloor    Size   9 Byte, Offset 562
; Lost04_AncientDwarvenForgeWall              Size   9 Byte, Offset 571
; Lost04_AncientDwarvenForgeConveyor          Size   9 Byte, Offset 580
; Lost04_AncientDwarvenForgeNasty1            Size   9 Byte, Offset 589
; Lost04_AncientDwarvenForgeNasty2            Size   9 Byte, Offset 598
; Lost04_AncientDwarvenForgeExtra             Size   9 Byte, Offset 607
; Lost04_AncientDwarvenForgeWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost04_AncientDwarvenForgeConveyorData      Size   4 Byte, Offset 623
; Lost04_AncientDwarvenForgeBorderColor       Size   1 Byte, Offset 627
; Lost04_AncientDwarvenForgeApexPause         Size   1 Byte, Offset 628
; Lost04_AncientDwarvenForgeLocationColorItems Size 26 Byte, Offset 629
; Lost04_AncientDwarvenForgePortal            Size  37 Byte, Offset 655
; Lost04_AncientDwarvenForgeItemGraphic       Size   8 Byte, Offset 692
; Lost04_AncientDwarvenForgeInitialAir        Size   1 Byte, Offset 700
; Lost04_AncientDwarvenForgeGameClock         Size   1 Byte, Offset 701
; Lost04_AncientDwarvenForgeHorizontalGuardians Size 29 Byte, Offset 702
; Lost04_AncientDwarvenForgeAirSpeed          Size   1 Byte, Offset 731
; Lost04_AncientDwarvenForgeUnused2           Size   1 Byte, Offset 732
; Lost04_AncientDwarvenForgeVGuardians        Size   1 Byte, Offset 733
; Lost04_AncientDwarvenForgeUnused3           Size   2 Byte, Offset 734
; Lost04_AncientDwarvenForgeGraphicElement    Size  32 Byte, Offset 736
; Lost04_AncientDwarvenForgeGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost04_AncientDwarvenForgeLayout:
	DEFB 50, 7, 0, 0, 5, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 5, 0, 0, 0, 5, 0, 0, 0, 0, 0	; Riga 0
	DEFB 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0	; Riga 1
	DEFB 50, 0, 0, 0, 0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 66, 66, 50, 50, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0	; Riga 2
	DEFB 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0, 5, 0, 0, 66, 66, 68, 68, 68, 66, 66, 66, 2, 2, 2, 66	; Riga 3
	DEFB 50, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50	; Riga 4
	DEFB 50, 0, 0, 0, 66, 50, 50, 50, 50, 50, 50, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50	; Riga 5
	DEFB 50, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 50, 50	; Riga 6
	DEFB 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 2, 66, 2, 2, 0, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 0, 0, 50	; Riga 7
	DEFB 50, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50	; Riga 8
	DEFB 50, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 50, 50, 50, 50, 50, 50, 66, 66, 66, 66, 50, 0, 0, 0, 0, 0, 66, 66, 50	; Riga 9
	DEFB 50, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50	; Riga 10
	DEFB 50, 66, 66, 66, 0, 0, 0, 0, 0, 2, 66, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 50, 50, 50, 50	; Riga 11
	DEFB 50, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0	; Riga 12
	DEFB 50, 66, 66, 0, 0, 0, 0, 0, 0, 0, 0, 66, 66, 66, 50, 0, 0, 66, 66, 66, 50, 2, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0	; Riga 13
	DEFB 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 50, 0, 0, 66, 0, 0, 50, 4, 0, 0, 0, 50, 4, 0, 0, 0, 0, 0	; Riga 14
	DEFB 50, 50, 50, 50, 50, 50, 2, 2, 2, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 2, 2, 66	; Riga 15

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost04_AncientDwarvenForgeTile:
	DEFM "     Ancient Dwarven Forge      "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost04_AncientDwarvenForgeBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost04_AncientDwarvenForgeFloor:
	DEFB 66, 255,255,219,110,197,64,0,0

Lost04_AncientDwarvenForgeCrumblingFloor:
	DEFB 2, 255,219,165,36,82,32,8,0

Lost04_AncientDwarvenForgeWall:
	DEFB 50, 34,255,136,255,34,255,136,255

Lost04_AncientDwarvenForgeConveyor:
	DEFB 68, 240,102,240,170,0,0,0,0

Lost04_AncientDwarvenForgeNasty1:
	DEFB 4, 68,40,148,81,53,214,88,16

Lost04_AncientDwarvenForgeNasty2:
	DEFB 5, 126,60,28,24,24,8,8,8

Lost04_AncientDwarvenForgeExtra:
	DEFB 7, 255,129,129,66,60,16,96,96

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost04_AncientDwarvenForgeWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr (Row 13, Col 2)
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost04_AncientDwarvenForgeConveyorData:
	DEFB 1                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28790                            ; Locazione VRAM Spectrum: Row 3, Col 22
	DEFB 3                                ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost04_AncientDwarvenForgeBorderColor:
	DEFB 2                                ; Colore bordo MSX (Rosso)

Lost04_AncientDwarvenForgeApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: 5 item da 5 byte + terminatore $FF)
Lost04_AncientDwarvenForgeLocationColorItems:
	DEFB 3								; Item 1 Attr (Row 2, Col 13)
	DEFW 23629							; AttrAddr
	DEFB 96, 255
	DEFB 4								; Item 2 Attr (Row 6, Col 14)
	DEFW 23758							; AttrAddr
	DEFB 96, 255
	DEFB 5								; Item 3 Attr (Row 8, Col 2)
	DEFW 23810							; AttrAddr
	DEFB 104, 255
	DEFB 6								; Item 4 Attr (Row 13, Col 29)
	DEFW 23997							; AttrAddr
	DEFB 104, 255
	DEFB 7								; Item 5 Attr (Row 2, Col 30)
	DEFW 23646							; AttrAddr
	DEFB 96, 255
	DEFB 255							; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost04_AncientDwarvenForgePortal:
	DEFB 14                               ; Attributo colore (Blu su Giallo)
	DEFB 255,255,128,1,192,3,160,5        ; Dati grafici portale
	DEFB 144,9,200,19,164,37,146,73
	DEFB 201,147,164,37,146,73,201,147
	DEFB 164,37,201,147,146,73,255,255
	DEFW 23983                            ; AttrAddr: Row 13, Col 15
	DEFW 26799                            ; ScrAddr: Row 13, Col 15

; 692..699: Bitmap 8x8 grafica dell'Item
Lost04_AncientDwarvenForgeItemGraphic:
	DEFB 128, 192, 236, 114, 40, 84, 138, 135

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost04_AncientDwarvenForgeInitialAir:
	DEFB 63                               ; Riserva aria

Lost04_AncientDwarvenForgeGameClock:
	DEFB 128                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost04_AncientDwarvenForgeHorizontalGuardians:
	DEFB 68								; Guardiano 1: Attr (Verde) - Row 13, Col 9
	DEFW 23977							; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB 7								; Frame iniziale
	DEFB 161							; Min Col limit
	DEFB 169							; Max Col limit

	DEFB 195							; Guardiano 2: Attr (Magenta slow) - Row 11, Col 11
	DEFW 23915							; Start AttrAddr
	DEFB 104							; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 107							; Min Col limit
	DEFB 111							; Max Col limit

	DEFB 0, 0, 0, 0, 0, 0, 0			; Guardiano 3 (inutilizzato)

	DEFB 5								; Guardiano 4: Attr (Cyan) - Row 7, Col 18
	DEFW 23794							; Start AttrAddr
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 242							; Min Col limit
	DEFB 245							; Max Col limit

	DEFB 255							; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost04_AncientDwarvenForgeAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost04_AncientDwarvenForgeUnused2:
	DEFB 0                                ; Riserva

Lost04_AncientDwarvenForgeVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost04_AncientDwarvenForgeUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost04_AncientDwarvenForgeGraphicElement:
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
; I frame 0..3 (movimento verso destra) e 4..7 (movimento verso sinistra)
; contengono le 4 fasi di rotazione del telefono rotante (rolling telephone),
; garantendo coerenza di sprite in entrambe le direzioni di marcia.
Lost04_AncientDwarvenForgeGraphicGuardian:
	; Frame 0 (Movimento verso destra - fase 0)
	DEFB 8,0,5,0,8,128,37,0
	DEFB 72,128,33,0,76,0,51,0
	DEFB 68,128,68,128,136,64,132,64
	DEFB 72,128,72,128,51,0,12,0
	; Frame 1 (Movimento verso destra - fase 1)
	DEFB 2,0,17,32,10,64,17,32
	DEFB 10,64,16,32,3,0,12,192
	DEFB 16,32,16,96,34,144,37,16
	DEFB 24,32,16,32,12,192,3,0
	; Frame 2 (Movimento verso destra - fase 2)
	DEFB 0,64,2,32,4,72,2,36
	DEFB 4,72,2,4,0,200,3,48
	DEFB 4,8,4,8,11,68,8,180
	DEFB 4,8,4,8,3,48,0,192
	; Frame 3 (Movimento verso destra - fase 3)
	DEFB 0,68,1,34,2,68,1,34
	DEFB 2,68,1,2,2,48,0,204
	DEFB 1,66,1,34,2,17,2,33
	DEFB 1,18,1,10,0,204,0,48
	; Frame 4 (Movimento verso sinistra - fase 0)
	DEFB 8,0,5,0,8,128,37,0
	DEFB 72,128,33,0,76,0,51,0
	DEFB 68,128,68,128,136,64,132,64
	DEFB 72,128,72,128,51,0,12,0
	; Frame 5 (Movimento verso sinistra - fase 1)
	DEFB 2,0,17,32,10,64,17,32
	DEFB 10,64,16,32,3,0,12,192
	DEFB 16,32,16,96,34,144,37,16
	DEFB 24,32,16,32,12,192,3,0
	; Frame 6 (Movimento verso sinistra - fase 2)
	DEFB 0,64,2,32,4,72,2,36
	DEFB 4,72,2,4,0,200,3,48
	DEFB 4,8,4,8,11,68,8,180
	DEFB 4,8,4,8,3,48,0,192
	; Frame 7 (Movimento verso sinistra - fase 3)
	DEFB 0,68,1,34,2,68,1,34
	DEFB 2,68,1,2,2,48,0,204
	DEFB 1,66,1,34,2,17,2,33
	DEFB 1,18,1,10,0,204,0,48
