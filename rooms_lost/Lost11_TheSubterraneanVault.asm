;===========================================================================
; Lost11_TheSubterraneanVault.asm
;
; Lost in the Mine - Stanza 11: The Subterranean Vault (1024 Bytes totali esatti)
;
; Lost11_TheSubterraneanVaultLayout            Size 512 Byte, Offset   0
; Lost11_TheSubterraneanVaultTile              Size  32 Byte, Offset 512
; Lost11_TheSubterraneanVaultBackground        Size   9 Byte, Offset 544
; Lost11_TheSubterraneanVaultFloor             Size   9 Byte, Offset 553
; Lost11_TheSubterraneanVaultCrumblingFloor    Size   9 Byte, Offset 562
; Lost11_TheSubterraneanVaultWall              Size   9 Byte, Offset 571
; Lost11_TheSubterraneanVaultConveyor          Size   9 Byte, Offset 580
; Lost11_TheSubterraneanVaultNasty1            Size   9 Byte, Offset 589
; Lost11_TheSubterraneanVaultNasty2            Size   9 Byte, Offset 598
; Lost11_TheSubterraneanVaultExtra             Size   9 Byte, Offset 607
; Lost11_TheSubterraneanVaultWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost11_TheSubterraneanVaultConveyorData      Size   4 Byte, Offset 623
; Lost11_TheSubterraneanVaultBorderColor       Size   1 Byte, Offset 627
; Lost11_TheSubterraneanVaultApexPause         Size   1 Byte, Offset 628
; Lost11_TheSubterraneanVaultLocationColorItems Size 26 Byte, Offset 629
; Lost11_TheSubterraneanVaultPortal            Size  37 Byte, Offset 655
; Lost11_TheSubterraneanVaultItemGraphic       Size   8 Byte, Offset 692
; Lost11_TheSubterraneanVaultInitialAir        Size   1 Byte, Offset 700
; Lost11_TheSubterraneanVaultGameClock         Size   1 Byte, Offset 701
; Lost11_TheSubterraneanVaultHorizontalGuardians Size 29 Byte, Offset 702
; Lost11_TheSubterraneanVaultAirSpeed          Size   1 Byte, Offset 731
; Lost11_TheSubterraneanVaultUnused2           Size   1 Byte, Offset 732
; Lost11_TheSubterraneanVaultVGuardians        Size   1 Byte, Offset 733
; Lost11_TheSubterraneanVaultUnused3           Size   2 Byte, Offset 734
; Lost11_TheSubterraneanVaultGraphicElement    Size  32 Byte, Offset 736
; Lost11_TheSubterraneanVaultGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

	; Matrice di Layout 16x32 (512 Byte)
Lost11_TheSubterraneanVaultLayout:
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
	DEFB 22,0,71,71,71,71,71,0
	DEFB 0,0,0,0,0,71,71,71
	DEFB 71,71,71,71,71,0,0,0
	DEFB 0,0,0,71,71,71,71,22
	; Riga 3
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,66,0,0
	DEFB 0,0,0,0,66,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 4
	DEFB 22,0,0,0,71,71,71,71
	DEFB 71,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,71,71,71,71,71,0,22
	; Riga 5
	DEFB 22,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,22
	; Riga 6
	DEFB 22,0,0,0,0,0,0,0
	DEFB 71,68,68,68,68,68,68,68
	DEFB 68,68,68,68,68,68,68,71
	DEFB 0,0,0,0,0,0,0,22
	; Riga 7
	DEFB 22,0,71,71,71,71,0,0
	DEFB 0,0,0,0,0,67,67,67
	DEFB 67,67,67,67,67,0,0,0
	DEFB 0,0,0,71,71,71,71,22
	; Riga 8
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,22
	; Riga 9
	DEFB 22,0,0,0,71,71,71,71
	DEFB 22,22,71,71,71,71,71,71
	DEFB 71,71,71,71,71,71,71,71
	DEFB 22,22,71,71,71,71,0,22
	; Riga 10
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,22
	; Riga 11
	DEFB 22,0,71,71,71,71,0,0
	DEFB 22,22,0,0,0,67,67,67
	DEFB 67,0,67,67,67,67,0,0
	DEFB 22,22,0,71,71,71,71,22
	; Riga 12
	DEFB 22,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 22,22,0,0,0,0,0,22
	; Riga 13
	DEFB 22,0,71,71,71,71,71,71
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 22,22,0,71,71,71,71,22
	; Riga 14
	DEFB 22,0,71,71,71,71,71,71
	DEFB 22,22,0,0,0,0,0,0
	DEFB 0,0,0,0,0,0,0,0
	DEFB 22,22,0,71,71,71,71,22
	; Riga 15
	DEFB 22,0,71,71,71,71,71,71
	DEFB 22,22,69,69,69,69,69,69
	DEFB 69,69,69,69,69,69,69,69
	DEFB 22,22,69,71,71,71,71,22

; 512..543: Nome della stanza (32 caratteri ASCII)
Lost11_TheSubterraneanVaultTile:
	DEFM "     The Subterranean Vault     "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost11_TheSubterraneanVaultBackground:
	DEFB 0, 0,0,0,0,0,0,0,0

Lost11_TheSubterraneanVaultFloor:
	DEFB 71, 255,255,219,219,219,255,255,0

Lost11_TheSubterraneanVaultCrumblingFloor:
	DEFB 67, 255,129,66,36,24,16,8,0

Lost11_TheSubterraneanVaultWall:
	DEFB 22, 255,129,165,165,165,165,129,255

Lost11_TheSubterraneanVaultConveyor:
	DEFB 68, 255,153,153,255,153,153,255,0

Lost11_TheSubterraneanVaultNasty1:
	DEFB 69, 66,165,90,36,90,165,255,255

Lost11_TheSubterraneanVaultNasty2:
	DEFB 66, 255,255,24,24,24,24,24,24

Lost11_TheSubterraneanVaultExtra:
	DEFB 0, 0,0,0,0,0,0,0,0

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
Lost11_TheSubterraneanVaultWillyAppearanceAndPosition:
	DEFB 208                              ; Y pixel * 2
	DEFB 0                                ; Animation frame (0)
	DEFB 0                                ; Direction: 0 = Destra, 1 = Sinistra
	DEFB 0                                ; Airborne status: 0 = a terra
	DEFW 23970                            ; AttrAddr
	DEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
Lost11_TheSubterraneanVaultConveyorData:
	DEFB 0                                ; Direzione: 0 = Sinistra, 1 = Destra
	DEFW 28873                            ; Locazione VRAM Spectrum
	DEFB 14                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost11_TheSubterraneanVaultBorderColor:
	DEFB 4                                ; Colore bordo MSX

Lost11_TheSubterraneanVaultApexPause:
	DEFB 0                                ; Apex Pause standard

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost11_TheSubterraneanVaultLocationColorItems:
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
	DEFB 71								; Item 5 Attr (Row 10, Col 19)
	DEFW 23891							; AttrAddr
	DEFB 96, 255
	DEFB 255								; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
Lost11_TheSubterraneanVaultPortal:
	DEFB 70                               ; Attributo colore
	DEFB 255,255,146,73,182,219,255,255
	DEFB 146,73,182,219,255,255,146,73
	DEFB 182,219,255,255,146,73,182,219
	DEFB 255,255,146,73,182,219,255,255
	DEFW 23996                            ; AttrAddr
	DEFW 27932                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
Lost11_TheSubterraneanVaultItemGraphic:
	DEFB 126, 255, 219, 255, 126, 255, 219, 255

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost11_TheSubterraneanVaultInitialAir:
	DEFB 60                               ; Riserva aria

Lost11_TheSubterraneanVaultGameClock:
	DEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
Lost11_TheSubterraneanVaultHorizontalGuardians:
	DEFB 71							; Guardiano 1: Attr
	DEFW 23788							; Start AttrAddr: Row 7, Col 12
	DEFB 96								; Anim mask
	DEFB 0								; Frame iniziale
	DEFB 10								; Min Col limit
	DEFB 21								; Max Col limit
	DEFB 255, 0, 0, 0, 0, 0, 0			; Guardiano 2 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 3 (inutilizzato)
	DEFB 0, 0, 0, 0, 0, 0, 0				; Guardiano 4 (inutilizzato)
	DEFB 255								; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost11_TheSubterraneanVaultAirSpeed:
	DEFB 0                                ; Air speed preset standard

Lost11_TheSubterraneanVaultUnused2:
	DEFB 0                                ; Riserva

Lost11_TheSubterraneanVaultVGuardians:
	DEFB 255                              ; Terminatore: nessun guardiano verticale

Lost11_TheSubterraneanVaultUnused3:
	DEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
Lost11_TheSubterraneanVaultGraphicElement:
	DEFB 24,60,126,255,255,126,60,24
	DEFB 24,60,126,255,255,126,60,24
	DEFB 0,24,60,126,126,60,24,0
	DEFB 0,0,24,60,60,24,0,0

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
Lost11_TheSubterraneanVaultGraphicGuardian:
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,66,66,129,129,129,129
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,36,36,66,66,66,66
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,66,66,36,36,24,24
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,36,36,66,66,66,66
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,66,66,129,129,129,129
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,36,36,66,66,66,66
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,66,66,36,36,24,24
	DEFB 15,240,31,248,63,252,127,254
	DEFB 113,142,127,254,127,254,63,252
	DEFB 31,248,15,240,63,252,127,254
	DEFB 102,102,36,36,66,66,66,66

