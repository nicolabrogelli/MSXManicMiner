;===========================================================================
; Lost03_TheFloodedGallery.asm
;
; Lost in the Mine - Stanza 03: The Flooded Gallery (1024 Bytes totali esatti)
;
; Lost03_TheFloodedGalleryLayout            Size 512 Byte, Offset   0
; Lost03_TheFloodedGalleryTile              Size  32 Byte, Offset 512
; Lost03_TheFloodedGalleryBackground        Size   9 Byte, Offset 544
; Lost03_TheFloodedGalleryFloor             Size   9 Byte, Offset 553
; Lost03_TheFloodedGalleryCrumblingFloor    Size   9 Byte, Offset 562
; Lost03_TheFloodedGalleryWall              Size   9 Byte, Offset 571
; Lost03_TheFloodedGalleryConveyor          Size   9 Byte, Offset 580
; Lost03_TheFloodedGalleryNasty1            Size   9 Byte, Offset 589
; Lost03_TheFloodedGalleryNasty2            Size   9 Byte, Offset 598
; Lost03_TheFloodedGalleryExtra             Size   9 Byte, Offset 607
; Lost03_TheFloodedGalleryWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost03_TheFloodedGalleryConveyorData      Size   4 Byte, Offset 623
; Lost03_TheFloodedGalleryBorderColor       Size   1 Byte, Offset 627
; Lost03_TheFloodedGalleryApexPause         Size   1 Byte, Offset 628
; Lost03_TheFloodedGalleryLocationColorItems Size 26 Byte, Offset 629
; Lost03_TheFloodedGalleryPortal            Size  37 Byte, Offset 655
; Lost03_TheFloodedGalleryItemGraphic       Size   8 Byte, Offset 692
; Lost03_TheFloodedGalleryInitialAir        Size   1 Byte, Offset 700
; Lost03_TheFloodedGalleryGameClock         Size   1 Byte, Offset 701
; Lost03_TheFloodedGalleryHorizontalGuardians Size 29 Byte, Offset 702
; Lost03_TheFloodedGalleryAirSpeed          Size   1 Byte, Offset 731
; Lost03_TheFloodedGalleryUnused2           Size   1 Byte, Offset 732
; Lost03_TheFloodedGalleryVGuardians        Size   1 Byte, Offset 733
; Lost03_TheFloodedGalleryUnused3           Size   2 Byte, Offset 734
; Lost03_TheFloodedGalleryGraphicElement    Size  32 Byte, Offset 736
; Lost03_TheFloodedGalleryGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost03_TheFloodedGalleryLayout:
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
	DEFB 21,0,71,71,71,71,0,0
	DEFB 0,0,0,0,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 0,0,0,0,0,0,71,21
	; Riga 3
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,70,0,0,0
	DEFB 0,0,0,0,0,0,0,70
	DEFB 0,0,0,0,0,0,0,21
	; Riga 4
	DEFB 21,0,0,0,0,71,71,71
	DEFB 71,71,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,71,71,71,71,0,21
	; Riga 5
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 6
	DEFB 21,0,0,0,0,0,0,71
	DEFB 69,69,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,71,0
	DEFB 0,0,0,0,0,0,0,21
	; Riga 7
	DEFB 21,0,71,71,71,71,67,67
	DEFB 67,67,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,67,67,67,67,71,21
	; Riga 8
	DEFB 21,0,0,0,0,0,0,0
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	DEFB 0,0,0,0,0,0,0,21
	; Riga 9
	DEFB 21,0,0,0,71,71,71,71
	DEFB 21,71,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,21
	DEFB 71,71,71,71,0,0,0,21
	; Riga 10
	DEFB 21,0,0,0,0,0,0,0
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	DEFB 0,0,0,0,0,0,0,21
	; Riga 11
	DEFB 21,0,71,71,71,71,0,0
	DEFB 21,0,0,0,67,67,67,67
	DEFB 0,67,67,67,67,0,0,21
	DEFB 0,0,71,71,71,71,71,21
	; Riga 12
	DEFB 21,0,0,0,0,0,0,0
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	DEFB 0,0,0,0,0,0,0,21
	; Riga 13
	DEFB 21,0,71,71,71,71,71,0
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	DEFB 0,71,71,71,71,71,71,21
	; Riga 14
	DEFB 21,0,71,71,71,71,71,0
	DEFB 21,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,21
	DEFB 0,71,71,71,71,71,71,21
	; Riga 15
	DEFB 21,0,71,71,71,71,71,65
	DEFB 21,65,65,65,65,65,65,65
	DEFB 65,65,65,65,65,65,65,21
	DEFB 65,71,71,71,71,71,71,21

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost03_TheFloodedGalleryTile:
	DEFM "      The Flooded Gallery       "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost03_TheFloodedGalleryBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost03_TheFloodedGalleryFloor:
	DEFB 71, 255,129,189,189,189,129,255,0

Lost03_TheFloodedGalleryCrumblingFloor:
	DEFB 67, 255,129,66,36,24,16,0,0

Lost03_TheFloodedGalleryWall:
	DEFB 21, 219,219,219,219,219,219,219,219

Lost03_TheFloodedGalleryConveyor:
	DEFB 69, 240,102,240,102,0,153,255,0

Lost03_TheFloodedGalleryNasty1:
	DEFB 65, 0,66,165,129,66,165,255,255

Lost03_TheFloodedGalleryNasty2:
	DEFB 70, 24,60,126,126,60,24,24,0

Lost03_TheFloodedGalleryExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost03_TheFloodedGalleryWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost03_TheFloodedGalleryConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28872                            ; Locazione VRAM Spectrum
	DEFB 13                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost03_TheFloodedGalleryBorderColor:
	DEFB 5                                ; Colore bordo MSX

Lost03_TheFloodedGalleryApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost03_TheFloodedGalleryLocationColorItems:
	DEFB 71								; Item 1 Attr (Row 1, Col 2)
	DEFW 23586							; AttrAddr
	DEFB 96, 255
	DEFB 71								; Item 2 Attr (Row 1, Col 29)
	DEFW 23613							; AttrAddr
	DEFB 96, 255
	DEFB 69								; Item 3 Attr (Row 5, Col 16)
	DEFW 23728							; AttrAddr
	DEFB 96, 255
	DEFB 67								; Item 4 Attr (Row 10, Col 12)
	DEFW 23884							; AttrAddr
	DEFB 96, 255
	DEFB 70								; Item 5 Attr (Row 10, Col 19)
	DEFW 23891							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost03_TheFloodedGalleryPortal:
	DEFB 71                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost03_TheFloodedGalleryItemGraphic:
	DEFB 24, 60, 90, 126, 126, 60, 60, 126

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost03_TheFloodedGalleryInitialAir:
	DEFB 60                               ; Riserva aria

Lost03_TheFloodedGalleryGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost03_TheFloodedGalleryHorizontalGuardians:
	DEFB 69							; Guardiano 1: Attr
	DEFW 23787							; Start AttrAddr: Row 7, Col 11
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 9								; Min Col limit
	DEFB 22								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost03_TheFloodedGalleryAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost03_TheFloodedGalleryUnused2:
	DEFB 0                                ; Riserva

Lost03_TheFloodedGalleryVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost03_TheFloodedGalleryUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost03_TheFloodedGalleryGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost03_TheFloodedGalleryGraphicGuardian:
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,56,28,112,14
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,14,112,7,224
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,56,28,112,14
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,14,112,7,224
	DEFB 3,192,7,224,15,240,28,56
	DEFB 28,56,15,240,7,224,11,208
	DEFB 31,248,63,252,63,252,31,248
	DEFB 14,112,28,56,28,56,28,56

