;===========================================================================
; vdp.asm - TMS9918A VDP Driver for Manic Miner MSX1
; SCREEN 2 (Graphics Mode 2) Bitmapped Rendering
;===========================================================================

;---------------------------------------------------------------------------
; VDP_SetScreen2
; Inizializza il VDP in SCREEN 2 (256x192)
; Configura la Name Table per un mapping bitmapped lineare 1:1
;---------------------------------------------------------------------------
VDP_SetScreen2:
    di
    ld   a, 2
    call CHGMOD                ; Imposta SCREEN 2 tramite BIOS

    ; R#4 (PGT) e R#3 (PCT) abilitano tutti e 3 i banchi (Graphics 2)
    ld   b, $03
    ld   c, 4
    call WRTVDP                ; R#4 = $03 (3 banchi da 256 char per PGT)

    ld   b, $FF
    ld   c, 3
    call WRTVDP                ; R#3 = $FF (3 banchi da 256 char per PCT)

    ; Nascondi gli sprite hardware (impostando Y=208 al primo sprite)
    ld   hl, VRAM_SAT
    ld   a, 208
    call WRTVRM

    ; Configura la Name Table ($1800-$1AFF, 768 byte) in modo lineare 1:1:
    ; Banco 0 (Righe 0..7):   caratteri 0..255
    ; Banco 1 (Righe 8..15):  caratteri 0..255
    ; Banco 2 (Righe 16..23): caratteri 0..255
    ld   hl, VRAM_PNT
    call VDP_SetWriteAddress
    ld   c, VDP_DATA
    ld   d, 3                  ; 3 banchi verticali
.bank_loop:
    xor  a                     ; Primo carattere = 0
.char_loop:
    out  (c), a
    inc  a
    jr   nz, .char_loop
    dec  d
    jr   nz, .bank_loop

    ; Pulisci schermo a nero
    call VDP_ClearScreenBlack

    ei
    ret

;---------------------------------------------------------------------------
; VDP_SetWriteAddress
; Imposta l'indirizzo di scrittura VRAM nel VDP in modo atomico
; Input: HL = indirizzo VRAM (0x0000..0x3FFF)
;---------------------------------------------------------------------------
VDP_SetWriteAddress:
    ld   a, l
    di
    out  (VDP_CMD), a
    ld   a, h
    or   $40                   ; Bit 6 = 1 per scrittura
    out  (VDP_CMD), a
    ei
    ret

;---------------------------------------------------------------------------
; VDP_SetReadAddress
; Imposta l'indirizzo di lettura VRAM nel VDP in modo atomico
; Input: HL = indirizzo VRAM
;---------------------------------------------------------------------------
VDP_SetReadAddress:
    ld   a, l
    di
    out  (VDP_CMD), a
    ld   a, h
    and  $3F                   ; Bit 6 = 0 per lettura
    out  (VDP_CMD), a
    ei
    ret

;---------------------------------------------------------------------------
; VDP_ClearScreenBlack
; Pulisce completamente lo schermo SCREEN 2 a nero
;---------------------------------------------------------------------------
VDP_ClearScreenBlack:
    push af
    push bc
    push de
    push hl
    ; 1. Pulisci PGT (6144 byte da $0000)
    ld   hl, VRAM_PGT
    ld   bc, $1800
    xor  a
    call FILVRM

    ; 2. Pulisci PCT (6144 byte da $2000) con colore nero su nero ($11)
    ld   hl, VRAM_PCT
    ld   bc, $1800
    ld   a, $11
    call FILVRM

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; VDP_SetBorderColor
; Imposta il colore del bordo hardware (VDP Registro 7)
; Input: A = colore Spectrum (0..7)
;---------------------------------------------------------------------------
VDP_SetBorderColor:
    ld   b, a
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .not_bw_bdr
    xor  a
    ld   b, a
.not_bw_bdr:
    ld   a, b
    and  7
    ld   e, a
    ld   d, 0
    ld   hl, SpectrumToMSXColorTable + 8
    add  hl, de
    ld   a, (hl)               ; A = colore MSX (0..15)
    ld   (room_border_color), a
    ld   (BDRCLR), a
    ld   b, a
    ld   c, 7
    call WRTVDP
    ret

;---------------------------------------------------------------------------
; VDP_SpectrumAttrToMSXColor
; Converte attributo Spectrum (Flash, Bright, Paper, Ink) in colore SCREEN 2 MSX
; Input:  A = attributo Spectrum
; Output: A = colore SCREEN 2 MSX (Ink MSX nel nibble alto, Paper MSX nel nibble basso)
;---------------------------------------------------------------------------
VDP_SpectrumAttrToMSXColor:
    push bc
    push de
    push hl
    
    ld   c, a                  ; C = attributo Spectrum originale
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   z, .bw_color_convert

    bit  6, c
    ld   b, 0
    jr   z, .no_bright
    ld   b, 8
.no_bright:

    ; 1. Ink: C & 7
    ld   a, c
    and  7
    add  a, b
    ld   e, a
    ld   d, 0
    ld   hl, SpectrumToMSXColorTable
    add  hl, de
    ld   a, (hl)               ; A = Ink MSX (0..15)
    rlca
    rlca
    rlca
    rlca
    push af                    ; Salva Ink nei bit 7..4

    ; 2. Paper: (C >> 3) & 7
    ld   a, c
    rrca
    rrca
    rrca
    and  7
    add  a, b
    ld   e, a
    ld   hl, SpectrumToMSXColorTable
    add  hl, de
    ld   a, (hl)               ; A = Paper MSX (0..15)
    and  $0F
    pop  de
    or   d                     ; Combina Ink e Paper
    
    pop  hl
    pop  de
    pop  bc
    ret

.bw_color_convert:
    ; Modalità Bianco e Nero (MSX SCREEN 2):
    ; Se l'attributo è 0 (Black on Black) -> Sfondo nero ($11)
    ld   a, c
    and  $3F
    jr   nz, .bw_not_zero
    ld   a, $11
    jr   .bw_ret

.bw_not_zero:
    ld   a, c
    and  7                     ; Ink
    jr   z, .bw_ink_is_zero
    ; Ink è colorato -> Bianco ($F), Paper nero ($1)
    ld   a, $F1
    jr   .bw_ret

.bw_ink_is_zero:
    ; Ink è zero ma Paper è colorato -> Nero su Bianco ($1F)
    ld   a, $1F

.bw_ret:
    pop  hl
    pop  de
    pop  bc
    ret

SpectrumToMSXColorTable:
    ; Normal (Bright 0)
    db MSX_BLACK          ; 0: Black
    db MSX_DARK_BLUE      ; 1: Blue
    db MSX_DARK_RED       ; 2: Red
    db MSX_MAGENTA        ; 3: Magenta
    db MSX_DARK_GREEN     ; 4: Green
    db MSX_CYAN           ; 5: Cyan
    db MSX_DARK_YELLOW    ; 6: Yellow
    db MSX_GRAY           ; 7: White (grigio standard)

    ; Bright (Bright 1)
    db MSX_BLACK          ; 0: Black
    db MSX_LIGHT_BLUE     ; 1: Blue
    db MSX_MEDIUM_RED     ; 2: Red
    db MSX_MAGENTA        ; 3: Magenta
    db MSX_MEDIUM_GREEN   ; 4: Green
    db MSX_CYAN           ; 5: Cyan
    db MSX_LIGHT_YELLOW   ; 6: Yellow
    db MSX_WHITE          ; 7: White (bianco brillante)

;---------------------------------------------------------------------------
; VDP_DrawTile
; Disegna un tile 8x8 in una specifica cella
; Input:
;   B = Row (0..23)
;   C = Col (0..31)
;   IX = Puntatore dati Tile (9 byte: 1 byte attributo + 8 byte bitmap)
;---------------------------------------------------------------------------
VDP_DrawTile:
    push bc
    push de
    push hl
    push ix

    ; 1. Indirizzo PGT: H = B, L = C * 8
    ld   a, c
    rlca
    rlca
    rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    ; 2. Converti attributo Spectrum in colore MSX SCREEN 2
    ; Controlla se IX punta a Tile 0 (Sfondo)
    push hl
    push de
    ld   hl, (room_ptr)
    ld   de, OFFSET_TILES
    add  hl, de
    push ix
    pop  de
    or   a
    sbc  hl, de
    pop  de
    pop  hl
    jr   nz, .chk_crumble_tile

    ; È Tile 0 (Sfondo): forza Ink a Bianco Brillante (MSX_WHITE) e salva in room_bg_color
    ld   a, (ix+0)
    and  $F8                   ; Preserva Paper e Bright dello sfondo
    or   WHITE | 64            ; Ink = Bianco Brillante (ZX 7 + Bright 64 -> MSX_WHITE)
    call VDP_SpectrumAttrToMSXColor
    ld   (room_bg_color), a    ; Aggiorna room_bg_color
    ld   d, a                  ; D = byte colore MSX
    jr   .have_tile_color

.chk_crumble_tile:
    ld   a, (ix+0)
    call VDP_SpectrumAttrToMSXColor ; A = byte colore MSX (High nibble = Ink, Low nibble = Paper)

    ; Controlla se IX punta a Tile 2 (Crumbling Floor)
    push hl
    push de
    ld   hl, (room_ptr)
    ld   de, OFFSET_CRUMBLING
    add  hl, de
    push ix
    pop  de
    or   a
    sbc  hl, de
    pop  de
    pop  hl
    jr   nz, .not_crumble_tile

    ; È Crumbling Floor (Tile 2):
    push af
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .not_bw_crumble
    pop  af
    ld   d, $E1                ; Grigio su Nero MSX per Crumbling Floor in B/N
    jr   .have_tile_color
.not_bw_crumble:
    pop  af
    ; Nelle stanze dove non è presente lo sfondo nero, Paper deve avere lo sfondo della stanza
    push bc
    ld   b, a                  ; B = colore MSX base di Tile 2
    ld   a, (room_bg_color)
    and  $0F                   ; A = Paper dello sfondo della stanza
    cp   MSX_BLACK
    jr   z, .crumble_done_color ; Se lo sfondo stanza è nero, non modificare Paper
    ; Sfondo stanza non è nero: Paper deve avere lo sfondo della stanza
    ld   c, a                  ; C = Paper sfondo stanza
    ld   a, b
    and  $F0                   ; Mantieni Ink originale di Tile 2
    or   c                     ; Applica Paper dello sfondo stanza
    ld   b, a
.crumble_done_color:
    ld   a, b
    pop  bc

.not_crumble_tile:
    ld   d, a                  ; D = byte colore MSX

.have_tile_color:

    ; Salva nella cache colori RAM se nell'area di gioco (B < 16)
    ld   a, b
    cp   16
    jr   nc, .skip_cache_color
    push hl
    push de
    ld   l, b
    ld   h, 0
    add  hl, hl
    add  hl, hl
    add  hl, hl
    add  hl, hl
    add  hl, hl                ; Row * 32
    ld   e, c
    ld   d, 0
    add  hl, de                ; Row * 32 + Col
    ld   de, room_cell_colors
    add  hl, de
    pop  de
    ld   (hl), d               ; Salva colore MSX
    pop  hl
.skip_cache_color:

    ; 3. Invia gli 8 byte di bitmap a VRAM PGT (porta $98)
    push hl
    inc  ix                    ; Salta l'attributo, vai al bitmap
    ld   c, VDP_DATA
    ld   b, 8
.pat_loop:
    ld   a, (ix+0)
    out  (c), a
    inc  ix
    djnz .pat_loop
    pop  hl

    ; 4. Indirizzo PCT: set 5, h (aggiunge $2000)
    set  5, h
    call VDP_SetWriteAddress

    ; 5. Invia gli 8 byte di colore a VRAM PCT (porta $98)
    ld   c, VDP_DATA
    ld   b, 8
.col_loop:
    out  (c), d
    djnz .col_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; VDP_DrawRoom
; Decodifica ed effettua il rendering completo dell'area di gioco (righe 0..15)
;---------------------------------------------------------------------------
VDP_DrawRoom:
    push hl
    push de
    push bc
    push ix

    ; Inizializza room_bg_color calcolando il colore MSX di Tile 0 (Sfondo)
    ld   hl, (room_ptr)
    ld   de, OFFSET_BG
    add  hl, de
    ld   a, (hl)               ; Attributo Spectrum di Tile 0
    and  $F8                   ; Preserva Paper e Bright
    or   WHITE | 64            ; Ink = Bianco Brillante (MSX_WHITE)
    call VDP_SpectrumAttrToMSXColor
    ld   (room_bg_color), a    ; Salva colore MSX di sfondo stanza

    ; 1. Se Stanza 19 (The Final Barrier), copia il paesaggio nelle prime 8 righe
    ld   a, (current_room)
    cp   19
    jr   nz, .unpack_and_draw

    ; Copia 2048 byte di bitmap a VRAM PGT ($0000..$07FF)
    ld   hl, LandscapeGraphicData
    ld   de, VRAM_PGT
    ld   bc, $0800
    call LDIRVM

    ; Copia 256 byte di attributi colore convertiti a VRAM PCT ($2000..$27FF)
    ld   hl, TheFinalBarrierLayout
    ld   iy, room_cell_colors
    ld   b, 0                  ; B = Row (0..7)
.fb_row_loop:
    ld   c, 0                  ; C = Col (0..31)
.fb_col_loop:
    ld   a, (hl)
    or   a
    jr   nz, .fb_not_bg
    ; Attributo 0: Cella sfondo caverna (Tile 0)
    ld   a, (room_bg_color)
    ld   d, a                  ; D = $F1 (MSX_WHITE su MSX_BLACK)
    jr   .fb_have_col
.fb_not_bg:
    call VDP_SpectrumAttrToMSXColor
    ld   d, a                  ; D = colore MSX
.fb_have_col:
    ld   (iy+0), d             ; Aggiorna cache colore in RAM
    inc  iy
    push hl
    push de
    push bc

    ; Indirizzo PCT per (Row B, Col C): H = B + $20, L = C * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    set  5, h
    call VDP_SetWriteAddress

    ; Scrivi 8 byte di colore
    ld   c, VDP_DATA
    ld   b, 8
.fb_col_write:
    out  (c), d
    djnz .fb_col_write

    pop  bc
    pop  de
    pop  hl
    inc  hl
    inc  c
    ld   a, c
    cp   32
    jr   c, .fb_col_loop
    inc  b
    ld   a, b
    cp   8
    jr   c, .fb_row_loop

.unpack_and_draw:
    call UnpackRoomLayout

    ld   hl, unpacked_layout
    ld   b, 0                  ; B = Row (0..15)
.row_loop:
    ld   c, 0                  ; C = Col (0..31)
.col_loop:
    ld   a, (hl)               ; A = tile index (0..7)
    inc  hl

    ; Se Stanza 19 nelle prime 8 righe, salta Tile 0 (Background)
    ld   d, a
    ld   a, (current_room)
    cp   19
    jr   nz, .draw_current_tile
    ld   a, b
    cp   8
    jr   nc, .draw_current_tile
    ld   a, d
    or   a
    jr   z, .skip_tile_draw

.draw_current_tile:
    ld   a, d                  ; A = tile index (0..7)
    push hl
    ld   l, a
    ld   h, 0
    ld   e, a
    ld   d, 0
    add  hl, hl                ; *2
    add  hl, hl                ; *4
    add  hl, hl                ; *8
    add  hl, de                ; *9
    ld   de, OFFSET_TILES
    add  hl, de
    ld   de, (room_ptr)
    add  hl, de
    push hl
    pop  ix                    ; IX = puntatore al tile (9 byte)

    call VDP_DrawTile
    pop  hl

.skip_tile_draw:
    inc  c
    ld   a, c
    cp   32
    jr   c, .col_loop
    inc  b
    ld   a, b
    cp   16
    jr   c, .row_loop

    ; Disegna il portale della stanza (PGT bitmap e PCT colore)
    call VDP_DrawPortal

    pop  ix
    pop  bc
    pop  de
    pop  hl
    ret

;---------------------------------------------------------------------------
; UnpackRoomLayout
; Decodifica i 512 byte attributo della stanza in unpacked_layout (0..7)
;---------------------------------------------------------------------------
UnpackRoomLayout:
    push hl
    push de
    push bc
    push ix

    ld   ix, (room_ptr)
    ld   de, OFFSET_TILES
    add  ix, de                ; IX = room_ptr + OFFSET_TILES (544)

    ld   hl, (room_ptr)        ; HL = inizio layout (512 byte)
    ld   de, unpacked_layout   ; DE = buffer RAM (512 byte)
    ld   bc, 512

.byte_loop:
    ld   a, (hl)               ; Leggi byte attributo
    inc  hl

    ; Confronta con le 8 definizioni di tile:
    cp   (ix + 0*9)
    jr   z, .is_bg
    cp   (ix + 3*9)
    jr   z, .is_wall
    cp   (ix + 1*9)
    jr   z, .is_floor
    cp   (ix + 2*9)
    jr   z, .is_crumbling
    cp   (ix + 4*9)
    jr   z, .is_conveyor
    cp   (ix + 5*9)
    jr   z, .is_nasty1
    cp   (ix + 6*9)
    jr   z, .is_nasty2
    cp   (ix + 7*9)
    jr   z, .is_extra

.is_bg:
    xor  a
    jr   .store_cell
.is_floor:
    ld   a, 1
    jr   .store_cell
.is_crumbling:
    ld   a, 2
    jr   .store_cell
.is_wall:
    ld   a, 3
    jr   .store_cell
.is_conveyor:
    ld   a, 4
    jr   .store_cell
.is_nasty1:
    ld   a, 5
    jr   .store_cell
.is_nasty2:
    ld   a, 6
    jr   .store_cell
.is_extra:
    ld   a, 7

.store_cell:
    ld   (de), a
    inc  de
    dec  bc
    ld   a, b
    or   c
    jr   nz, .byte_loop

    pop  ix
    pop  bc
    pop  de
    pop  hl
    ret

;---------------------------------------------------------------------------
; VDP_PrintChar
; Stampa un carattere ASCII a schermo usando il CGROM del BIOS MSX
; Input:
;   A = Codice ASCII (32..127)
;   B = Row (0..23)
;   C = Col (0..31)
;   D = Colore MSX (Nibble alto Ink, Nibble basso Paper)
;---------------------------------------------------------------------------
VDP_PrintChar:
    push bc
    push de
    push hl
    push de
    push bc

    ; Recupera il pattern dal BIOS MSX via CGTABL a $0004
    ld   l, a
    ld   h, 0
    add  hl, hl
    add  hl, hl
    add  hl, hl
    ld   de, ($0004)
    add  hl, de
    push hl

    ; Indirizzo PGT: H = B, L = C * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    pop  hl
    ld   c, VDP_DATA
    ld   b, 8
.char_pat_loop:
    ld   a, (hl)
    out  (c), a
    inc  hl
    djnz .char_pat_loop

    pop  bc
    pop  de

    ; Indirizzo PCT: H = B + $20, L = C * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    set  5, h
    call VDP_SetWriteAddress

    ld   c, VDP_DATA
    ld   b, 8
.char_col_loop:
    out  (c), d
    djnz .char_col_loop

    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; VDP_PrintString
; Stampa una stringa ASCII di lunghezza prefissata
; Input:
;   HL = puntatore alla stringa
;   B  = Row (0..23)
;   C  = Col (0..31)
;   E  = Lunghezza
;   D  = Colore MSX
;---------------------------------------------------------------------------
VDP_PrintString:
    push bc
    push de
    push hl
.print_str_loop:
    ld   a, (hl)
    call VDP_PrintChar
    inc  hl
    inc  c
    dec  e
    jr   nz, .print_str_loop
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; VDP_WritePixelByte
; Scrive un byte nella PGT per il pixel (X in E, Y in D)
; Input: E = X (0..255), D = Y (0..191), A = valore
;---------------------------------------------------------------------------
VDP_WritePixelByte:
    push af
    push hl

    ; H = D / 8 (Row 0..23)
    ld   a, d
    rrca : rrca : rrca
    and  $1F
    ld   h, a

    ; L = (E & $F8) | (D & 7)
    ld   a, e
    and  $F8
    ld   l, a
    ld   a, d
    and  7
    or   l
    ld   l, a

    ; Imposta indirizzo VRAM PGT in modo atomico
    ld   a, l
    di
    out  (VDP_CMD), a
    ld   a, h
    or   $40
    out  (VDP_CMD), a
    ei

    pop  hl
    pop  af
    out  (VDP_DATA), a
    ret

;---------------------------------------------------------------------------
; Gfx_GetBackgroundByte
; Restituisce il byte di sfondo pulito alle coordinate pixel
; Input: A = X pixel (0, 8, 16...), D = Y pixel (0..127)
; Output: A = byte di sfondo
;---------------------------------------------------------------------------
Gfx_GetBackgroundByte:
    push bc
    push de
    push hl

    ld   b, a                  ; B = X (pixel)
    ld   a, d
    cp   128
    jp   nc, .quick_zero

    ld   a, (game_over_active)
    or   a
    jp   nz, .quick_zero

    ld   a, (room_ptr + 1)
    or   a
    jp   z, .quick_zero

    ; Scanline C = D & 7
    ld   a, d
    and  7
    ld   c, a                  ; C = Scanline (0..7)

    ; Calcola CellIndex in HL = (Y / 8) * 32 + (X / 8)
    ld   a, d
    and  $F8
    ld   l, a
    ld   h, 0
    add  hl, hl                ; Row * 16
    add  hl, hl                ; Row * 32
    ld   a, b                  ; X pixel
    rrca : rrca : rrca
    and  $1F                   ; Col (0..31)
    add  a, l
    ld   l, a
    jr   nc, .bg_no_c_col
    inc  h
.bg_no_c_col:

    ; 1. Controlla se c'è un Item attivo in questa cella
    push hl
    push de
    ld   de, items_grid
    add  hl, de
    ld   a, (hl)
    pop  de
    pop  hl
    or   a
    jr   z, .chk_portal

    ; È un item attivo!
    ld   hl, (room_ptr)
    ld   de, OFFSET_ITEM_GRAPHIC
    add  hl, de
    ld   a, c
    add  a, l
    ld   l, a
    jr   nc, .item_no_c
    inc  h
.item_no_c:
    ld   a, (hl)
    pop  hl
    pop  de
    pop  bc
    ret

.chk_portal:
    ; 2. Controlla se appartiene al Portale (16x16)
    ld   a, d
    rrca : rrca : rrca
    and  $1F                   ; Row (0..15)
    ld   e, a
    ld   a, (portal_row)
    sub  e
    neg                        ; A = Row - portal_row
    cp   2
    jr   nc, .chk_tiles        ; Row non nel portale: HL intatto!

    push af                    ; Salva DeltaRow (0 o 1) nello stack

    ld   a, b
    rrca : rrca : rrca
    and  $1F                   ; Col (0..31)
    ld   e, a
    ld   a, (portal_col)
    sub  e
    neg                        ; A = Col - portal_col
    cp   2
    jr   nc, .portal_col_fail  ; Col non nel portale: rimuovi DeltaRow e continua su .chk_tiles

    ; Pixel appartenente al portale: A = DeltaCol (0 o 1)
    ld   e, a                  ; E = DeltaCol (0 o 1)
    pop  af                    ; A = DeltaRow (0 o 1)

    ; Portale: offset = 1 + (DeltaRow * 16) + (Scanline * 2) + DeltaCol
    rlca : rlca : rlca : rlca  ; DeltaRow * 16
    add  a, e                  ; + DeltaCol
    ld   e, a                  ; E = DeltaRow * 16 + DeltaCol
    ld   a, c                  ; Scanline (0..7)
    add  a, a                  ; Scanline * 2
    add  a, e                  ; DeltaRow * 16 + Scanline * 2 + DeltaCol
    inc  a                     ; + 1 (salta attributo)
    ld   e, a
    ld   d, 0
    ld   hl, (room_ptr)
    ld   bc, OFFSET_PORTAL
    add  hl, bc
    add  hl, de
    ld   a, (hl)
    pop  hl
    pop  de
    pop  bc
    ret

.portal_col_fail:
    pop  af                    ; Rimuovi DeltaRow dallo stack (HL ancora intatto!)
    ; continua su .chk_tiles

.chk_tiles:
    ; 3. Normale tile da unpacked_layout
    push hl
    push de
    ld   de, unpacked_layout
    add  hl, de
    ld   a, (hl)               ; A = tile index (0..7)
    pop  de
    pop  hl

    ; Se Crumbling Floor (Tile 2)
    cp   2
    jr   nz, .not_crumbling

    push hl
    push de
    ld   de, crumbling_grid
    add  hl, de
    ld   a, (hl)               ; Stage (0..8)
    pop  de
    pop  hl
    or   a
    jr   z, .crumble_intact

    ; Cella in fase di sgretolamento
    ld   e, a                  ; E = Stage
    ld   a, c                  ; A = Scanline (0..7)
    sub  e                     ; A = Scanline - Stage
    jr   c, .quick_zero_clean  ; Cancellata -> 0

    ; Linea visibile traslata
    ld   c, a                  ; C = nuova scanline da leggere

.crumble_intact:
    ld   a, 2                  ; Tile 2: Crumbling Floor

.not_crumbling:
    ; Se Stanza 19 nelle prime 8 righe e Tile 0 (Background):
    ld   e, a                  ; E = tile index
    ld   a, (current_room)
    cp   19
    jr   nz, .read_tile_bmp
    ld   a, d
    cp   64                    ; Y < 64 (righe 0..7)
    jr   nc, .read_tile_bmp
    ld   a, e
    or   a
    jr   nz, .read_tile_bmp

    ; Leggi da LandscapeGraphicData: Row * 256 + Col * 8 + Scanline
    push hl
    ld   a, d
    and  $F8                   ; Row * 8
    rlca : rlca : rlca : rlca : rlca ; Row * 256
    ld   h, a
    ld   l, 0
    ld   a, b
    and  $F8                   ; Col * 8
    or   c                     ; + Scanline
    ld   e, a
    ld   d, 0
    add  hl, de
    ld   de, LandscapeGraphicData
    add  hl, de
    ld   a, (hl)
    pop  hl
    pop  hl
    pop  de
    pop  bc
    ret

.read_tile_bmp:
    ; Tile standard: room_tile_table[E] + C
    ld   a, e
    add  a, a                  ; E * 2
    ld   e, a
    ld   d, 0
    ld   hl, room_tile_table
    add  hl, de
    ld   a, (hl)
    inc  hl
    ld   h, (hl)
    ld   l, a                  ; HL = bitmap address
    ld   e, c                  ; Scanline
    add  hl, de
    ld   a, (hl)
    pop  hl
    pop  de
    pop  bc
    ret


.quick_zero_clean:
.quick_zero:
    pop  hl
    pop  de
    pop  bc
    xor  a
    ret

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Gfx_GetCell8Bytes
; Riempie il buffer puntato da DE (8 byte) con i pixel di sfondo della cella (Row B, Col C)
; Input: B = Row (0..15), C = Col (0..31), DE = puntatore buffer destinazione (8 byte)
;---------------------------------------------------------------------------
Gfx_GetCell8Bytes:
    push bc
    push de
    push hl

    ; Se Row >= 16 o Game Over o room_ptr non valido, riempi a 0
    ld   a, b
    cp   16
    jp   nc, .c8_zero

    ld   a, (game_over_active)
    or   a
    jp   nz, .c8_zero

    ld   a, (room_ptr + 1)
    or   a
    jp   z, .c8_zero

    ; Calcola CellIndex in HL = B * 32 + C
    ld   a, b
    and  15
    ld   l, a
    ld   h, 0
    add  hl, hl                ; *2
    add  hl, hl                ; *4
    add  hl, hl                ; *8
    add  hl, hl                ; *16
    add  hl, hl                ; *32
    ld   a, c
    and  31
    add  a, l
    ld   l, a
    jr   nc, .c8_idx_ok
    inc  h
.c8_idx_ok:

    ; 1. Controlla items_grid
    push hl
    push de
    ld   de, items_grid
    add  hl, de
    ld   a, (hl)
    pop  de
    pop  hl
    or   a
    jr   z, .c8_chk_portal

    ; È un item attivo! Copia 8 byte da room_ptr + OFFSET_ITEM_GRAPHIC
    push de
    ld   hl, (room_ptr)
    ld   de, OFFSET_ITEM_GRAPHIC
    add  hl, de
    pop  de
    jp   .c8_copy8

.c8_chk_portal:
    ; 2. Controlla portale 16x16: Row in [portal_row..portal_row+1], Col in [portal_col..portal_col+1]
    ld   a, (portal_row)
    cp   b
    jr   z, .c8_p_row_0
    inc  a
    cp   b
    jr   nz, .c8_chk_tile
    ld   a, 1                  ; DeltaRow = 1
    jr   .c8_p_got_row
.c8_p_row_0:
    xor  a                     ; DeltaRow = 0
.c8_p_got_row:
    push af                    ; Salva DeltaRow nello stack

    ld   a, (portal_col)
    cp   c
    jr   z, .c8_p_col_0
    inc  a
    cp   c
    jr   nz, .c8_p_col_fail
    ld   a, 1                  ; DeltaCol = 1
    jr   .c8_p_got_col
.c8_p_col_0:
    xor  a                     ; DeltaCol = 0
.c8_p_got_col:
    ld   l, a                  ; L = DeltaCol (0 o 1)
    pop  af                    ; A = DeltaRow (0 o 1)
    rlca : rlca : rlca : rlca  ; A = DeltaRow * 16
    add  a, l                  ; A = DeltaRow * 16 + DeltaCol
    inc  a                     ; + 1 (salta attributo)
    ld   l, a
    ld   h, 0                  ; HL = Offset da OFFSET_PORTAL
    push de
    ld   de, (room_ptr)
    add  hl, de
    ld   de, OFFSET_PORTAL
    add  hl, de                ; HL = puntatore a scanline 0 nel buffer stanza
    pop  de                    ; DE = buffer destinazione (8 byte)

    ; Copia 8 scanline distanziate di 2 byte in DE
    ld   b, 8
.c8_portal_loop:
    ld   a, (hl)
    ld   (de), a
    inc  de
    inc  hl
    inc  hl
    djnz .c8_portal_loop
    jp   .c8_done

.c8_p_col_fail:
    pop  af                    ; Rimuovi DeltaRow dallo stack
    jr   .c8_chk_tile

.c8_chk_tile:
    ; 3. Normale tile da unpacked_layout
    push hl
    push de
    ld   de, unpacked_layout
    add  hl, de
    ld   a, (hl)               ; A = tile index (0..7)
    pop  de
    pop  hl

    cp   2
    jr   nz, .c8_not_crumble

    ; Crumbling floor
    push hl
    push de
    ld   de, crumbling_grid
    add  hl, de
    ld   a, (hl)               ; Stage (0..8)
    pop  de
    pop  hl
    or   a
    jr   z, .c8_crumble_intact

    cp   8
    jp   nc, .c8_zero          ; Se Stage >= 8, riempi a 0 (8 byte)

    ; Stage è 1..7:
    ; Le prime Stage scanline sono vuote (0), le rimanenti (8 - Stage)
    ; scanline contengono i primi (8 - Stage) byte del bitmap di Tile 2.
    ld   b, a                  ; B = Stage (numero di scanline cancellate)
    neg                        ; A = -Stage
    add  a, 8                  ; A = 8 - Stage (numero di scanline da copiare)
    ld   c, a                  ; C = 8 - Stage
    ld   hl, (room_tile_table + 4) ; HL = puntatore bitmap Tile 2
    xor  a
.c8_crumb_zeros:
    ld   (de), a
    inc  de
    djnz .c8_crumb_zeros

    ld   b, c                  ; B = 8 - Stage
.c8_crumb_copy:
    ld   a, (hl)
    ld   (de), a
    inc  hl
    inc  de
    djnz .c8_crumb_copy
    jp   .c8_done

.c8_crumble_intact:
    ld   a, 2

.c8_not_crumble:
    ; Se Stanza 19 e Row < 8 e Tile 0:
    push af                    ; Salva tile index
    ld   a, (current_room)
    cp   19
    jr   nz, .c8_std_tile
    ld   a, b
    cp   8
    jr   nc, .c8_std_tile
    pop  af
    or   a
    jr   nz, .c8_std_tile_no_pop

    ; Stanza 19 Landscape: Row * 256 + Col * 8
    push de
    ld   h, b
    ld   l, 0
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    or   l
    ld   l, a
    ld   bc, LandscapeGraphicData
    add  hl, bc
    pop  de
    jp   .c8_copy8

.c8_std_tile:
    pop  af                    ; A = tile index (0..7)
.c8_std_tile_no_pop:
    add  a, a                  ; *2
    push de
    ld   e, a
    ld   d, 0
    ld   hl, room_tile_table
    add  hl, de
    ld   a, (hl)
    inc  hl
    ld   h, (hl)
    ld   l, a                  ; HL = bitmap address
    pop  de

.c8_copy8:
    ldi : ldi : ldi : ldi : ldi : ldi : ldi : ldi
    jr   .c8_done

.c8_zero:
    xor  a
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a : inc de
    ld   (de), a

.c8_done:
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; VDP_WriteCell8Bytes
; Scrive un buffer di 8 byte in VRAM PGT all'indirizzo Row B, Col C
; Input: B = Row (0..15), C = Col (0..31), HL = buffer puntatore (8 byte)
; Nota: Preserva BC, DE
;---------------------------------------------------------------------------
VDP_WriteCell8Bytes:
    push bc
    push de
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    di
    out  (VDP_CMD), a
    ld   a, b
    or   $40                   ; Bit 6 = 1 per scrittura VRAM
    out  (VDP_CMD), a
    ei

    ; Scrittura di 8 byte a VRAM_DATA ($98) con timing sicuro TMS9918A
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a : inc hl : nop : nop : nop
    ld   a, (hl) : out (VDP_DATA), a
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_RestoreCell8x8
; Ripristina l'intera cella di sfondo 8x8 a video in VRAM PGT
; Input: B = Row (0..15), C = Col (0..31)
; Nota: Preserva BC, DE, HL
;---------------------------------------------------------------------------
Gfx_RestoreCell8x8:
    push bc
    push de
    push hl
    ld   de, cell_temp_buffer
    call Gfx_GetCell8Bytes
    ld   hl, cell_temp_buffer
    call VDP_WriteCell8Bytes
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_DrawPixelSprite8x8
; Disegna uno sprite software 8x8 in OR trasparente sullo sfondo
; Input: C = X pixel, B = Y pixel, IX = puntatore bitmap (8 byte)
;---------------------------------------------------------------------------
Gfx_DrawPixelSprite8x8:
    ld   a, b
    and  7
    jp   nz, .draw8_unaligned  ; Se Y non è multiplo di 8, usa il codice generico

    ; --- PATH VELOCE ALLINEATO (Y multiplo di 8) ---
    push bc
    push de
    push hl
    push ix

    ld   a, b
    rrca : rrca : rrca
    and  15
    ld   b, a                  ; B = Row (0..15)

    ld   a, c
    and  7
    ld   (sprite_shift), a     ; sprite_shift = C & 7

    ld   a, c
    rrca : rrca : rrca
    and  31
    ld   c, a                  ; C = Col (0..31)

    ; Carica sfondo colonna sinistra in draw_temp_buf0
    push bc
    ld   de, draw_temp_buf0
    call Gfx_GetCell8Bytes
    pop  bc

    ld   a, (sprite_shift)
    or   a
    jr   nz, .draw8_fast_shift

    ; --- SHIFT == 0: Colonna singola ---
    ld   hl, draw_temp_buf0
    push bc
    ld   b, 8
.draw8_or_noshift:
    ld   a, (ix+0)
    or   (hl)
    ld   (hl), a
    inc  hl
    inc  ix
    djnz .draw8_or_noshift
    pop  bc

    ; Scrivi draw_temp_buf0 a VRAM (Row B, Col C)
    ld   hl, draw_temp_buf0
    call VDP_WriteCell8Bytes
    jp   .draw8_fast_done

.draw8_fast_shift:
    ; --- SHIFT > 0: Due colonne (Col C e Col C + 1) ---
    push bc
    inc  c
    ld   de, draw_temp_buf1
    call Gfx_GetCell8Bytes     ; draw_temp_buf1 ha lo sfondo di Col C + 1
    pop  bc

    push bc
    ld   hl, draw_temp_buf0
    ld   de, draw_temp_buf1
    ld   b, 8
.draw8_sh_loop:
    push bc
    ld   a, (ix+0)
    ld   b, a                  ; B = sprite byte
    ld   c, 0                  ; C = 0
    ld   a, (sprite_shift)
.draw8_sh_bits:
    srl  b
    rr   c
    dec  a
    jr   nz, .draw8_sh_bits

    ld   a, (hl)
    or   b
    ld   (hl), a

    ld   a, (de)
    or   c
    ld   (de), a

    inc  hl
    inc  de
    inc  ix
    pop  bc
    djnz .draw8_sh_loop
    pop  bc

    ; 1. Scrivi colonna sinistra a VRAM (Row B, Col C)
    push bc
    ld   hl, draw_temp_buf0
    call VDP_WriteCell8Bytes
    pop  bc

    ; 2. Scrivi colonna destra a VRAM (Row B, Col C + 1)
    inc  c
    ld   a, c
    cp   32
    jr   nc, .draw8_fast_done
    ld   hl, draw_temp_buf1
    call VDP_WriteCell8Bytes

.draw8_fast_done:
    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

.draw8_unaligned:
    push bc
    push de
    push hl
    push ix

    ld   a, c
    and  7
    ld   (sprite_shift), a

    ld   d, b                  ; D = Y pixel
    ld   a, c
    and  $F8
    ld   e, a                  ; E = X pixel primo blocco

    ld   b, 8                  ; 8 linee
.draw8_loop:
    ld   a, (ix+0)
    ld   h, a
    ld   l, 0

    ld   a, (sprite_shift)
    or   a
    jr   z, .draw8_no_shift

.draw8_shift_loop:
    srl  h
    rr   l
    dec  a
    jr   nz, .draw8_shift_loop

.draw8_no_shift:
    push de

    ; Colonna 0 (X = E):
    ld   a, e
    call Gfx_GetBackgroundByte
    or   h
    call VDP_WritePixelByte

    ; Colonna 1 (X = E + 8):
    ld   a, (sprite_shift)
    or   a
    jr   z, .draw8_done

    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    or   l
    call VDP_WritePixelByte

.draw8_done:
    pop  de
    inc  d
    inc  ix
    djnz .draw8_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_ErasePixelSprite8x8
; Cancella uno sprite 8x8 ripristinando il background originale
; Input: C = X pixel, B = Y pixel
;---------------------------------------------------------------------------
Gfx_ErasePixelSprite8x8:
    ld   a, b
    and  7
    jr   nz, .erase8_unaligned ; Se Y non è multiplo di 8, usa il codice classico

    ; --- PATH VELOCE ALLINEATO (Y multiplo di 8) ---
    push bc
    push de
    push hl

    ld   a, b
    rrca : rrca : rrca
    and  15
    ld   b, a                  ; B = Row (0..15)

    ld   a, c
    and  7
    ld   (sprite_shift), a     ; sprite_shift = C & 7

    ld   a, c
    rrca : rrca : rrca
    and  31
    ld   c, a                  ; C = Col (0..31)

    ; Ripristina colonna sinistra (Row B, Col C)
    push bc
    call Gfx_RestoreCell8x8
    pop  bc

    ; Se shift != 0, ripristina colonna destra (Row B, Col C + 1)
    ld   a, (sprite_shift)
    or   a
    jr   z, .erase8_fast_done

    inc  c
    call Gfx_RestoreCell8x8

.erase8_fast_done:
    pop  hl
    pop  de
    pop  bc
    ret

.erase8_unaligned:
    push bc
    push de
    push hl

    ld   d, b                  ; D = Y pixel
    ld   a, c
    and  $F8
    ld   e, a                  ; E = X primo blocco

    ld   a, c
    and  7
    ld   (sprite_shift), a

    ld   b, 8
.erase8_loop:
    push bc
    push de

    ld   a, e
    call Gfx_GetBackgroundByte
    call VDP_WritePixelByte

    ld   a, (sprite_shift)
    or   a
    jr   z, .erase8_done

    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    call VDP_WritePixelByte

.erase8_done:
    pop  de
    pop  bc
    inc  d
    djnz .erase8_loop

    pop  hl
    pop  de
    pop  bc
    ret


;---------------------------------------------------------------------------
; Gfx_DrawPixelSprite16x16
; Disegna uno sprite software 16x16 in OR trasparente sullo sfondo
; Input: C = X pixel, B = Y pixel, IX = puntatore bitmap (32 byte)
;---------------------------------------------------------------------------
Gfx_DrawPixelSprite16x16:
    ld   a, b
    and  7
    jp   nz, .draw16_unaligned ; Se Y non è multiplo di 8, usa il codice generico

    ; --- PATH VELOCE ALLINEATO (Y multiplo di 8) ---
    push bc
    push de
    push hl
    push ix

    ld   a, b
    rrca : rrca : rrca
    and  15
    ld   b, a                  ; B = Row (0..15)

    ld   a, c
    and  7
    ld   (sprite_shift), a     ; sprite_shift = C & 7

    ld   a, c
    rrca : rrca : rrca
    and  31
    ld   c, a                  ; C = Col (0..31)

    ; 1. Disegna riga superiore (Row B, prima metà bitmap IX: scanline 0..7)
    call .draw16_render_row

    ; 2. Riga inferiore (Row B+1, seconda metà bitmap IX: scanline 8..15)
    inc  b
    ld   a, b
    cp   16
    jr   nc, .draw16_fast_done
    call .draw16_render_row

.draw16_fast_done:
    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

.draw16_render_row:
    ld   a, (sprite_shift)
    or   a
    jp   nz, .draw16_row_shift

    ; --- Caso Shift == 0 (2 colonne: Col C e Col C+1) ---
    push bc
    ld   de, draw_temp_buf0
    call Gfx_GetCell8Bytes
    pop  bc

    push bc
    inc  c
    ld   de, draw_temp_buf1
    call Gfx_GetCell8Bytes
    pop  bc

    ld   hl, draw_temp_buf0
    ld   de, draw_temp_buf1

    ld   a, (hl) : or (ix+0) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+1) : ld (de), a : inc de
    ld   a, (hl) : or (ix+2) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+3) : ld (de), a : inc de
    ld   a, (hl) : or (ix+4) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+5) : ld (de), a : inc de
    ld   a, (hl) : or (ix+6) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+7) : ld (de), a : inc de
    ld   a, (hl) : or (ix+8) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+9) : ld (de), a : inc de
    ld   a, (hl) : or (ix+10) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+11) : ld (de), a : inc de
    ld   a, (hl) : or (ix+12) : ld (hl), a : inc hl
    ld   a, (de) : or (ix+13) : ld (de), a : inc de
    ld   a, (hl) : or (ix+14) : ld (hl), a
    ld   a, (de) : or (ix+15) : ld (de), a

    ; Scrivi buf0 a VRAM (Row B, Col C)
    push bc
    ld   hl, draw_temp_buf0
    call VDP_WriteCell8Bytes
    pop  bc

    ; Scrivi buf1 a VRAM (Row B, Col C+1)
    push bc
    inc  c
    ld   a, c
    cp   32
    jr   nc, .d16_skip_noshift_c1
    ld   hl, draw_temp_buf1
    call VDP_WriteCell8Bytes
.d16_skip_noshift_c1:
    pop  bc

    ; Avanza IX di 16 byte per la riga successiva
    ld   de, 16
    add  ix, de
    ret

.draw16_row_shift:
    ; --- Caso Shift > 0 (3 colonne: Col C, Col C+1, Col C+2) ---
    push bc
    ld   de, draw_temp_buf0
    call Gfx_GetCell8Bytes
    pop  bc

    push bc
    inc  c
    ld   de, draw_temp_buf1
    call Gfx_GetCell8Bytes
    pop  bc

    push bc
    inc  c : inc c
    ld   de, draw_temp_buf2
    call Gfx_GetCell8Bytes
    pop  bc

    push bc                    ; Salva (Row B, Col C) sullo stack
    ld   hl, draw_temp_buf0
    ld   de, draw_temp_buf1
    ld   bc, draw_temp_buf2
    ld   a, 8
    ld   (draw_shift_counter), a

.d16_sh_loop:
    push hl                    ; [1] Salva puntatore buf0
    push de                    ; [2] Salva puntatore buf1
    push bc                    ; [3] Salva puntatore buf2

    ld   h, (ix+0)             ; H = sprite byte 0
    ld   l, (ix+1)             ; L = sprite byte 1
    ld   c, 0                  ; C = 0 (colonna 2)

    ld   a, (sprite_shift)
.d16_sh_rot:
    srl  h
    rr   l
    rr   c
    dec  a
    jr   nz, .d16_sh_rot

    ; Applica ai 3 buffer:
    pop  de                    ; DE = puntatore buf2
    ld   a, (de)
    or   c
    ld   (de), a
    inc  de
    ld   b, d
    ld   c, e                  ; BC = puntatore buf2 avanzato

    pop  de                    ; DE = puntatore buf1
    ld   a, (de)
    or   l
    ld   (de), a
    inc  de                    ; DE = puntatore buf1 avanzato

    pop  hl                    ; HL = puntatore buf0
    ld   a, (hl)
    or   h
    ld   (hl), a
    inc  hl                    ; HL = puntatore buf0 avanzato

    inc  ix : inc ix           ; Prossima scanline sprite

    ld   a, (draw_shift_counter)
    dec  a
    ld   (draw_shift_counter), a
    jr   nz, .d16_sh_loop

    ; Loop terminato, ripristina (Row B, Col C)
    pop  bc

    ; Scrivi buf0 a VRAM (Row B, Col C)
    push bc
    ld   hl, draw_temp_buf0
    call VDP_WriteCell8Bytes
    pop  bc

    ; Scrivi buf1 a VRAM (Row B, Col C+1)
    push bc
    inc  c
    ld   a, c
    cp   32
    jr   nc, .d16_skip_shift_c1
    ld   hl, draw_temp_buf1
    call VDP_WriteCell8Bytes
.d16_skip_shift_c1:
    pop  bc

    ; Scrivi buf2 a VRAM (Row B, Col C+2)
    inc  c : inc c
    ld   a, c
    cp   32
    ret  nc
    ld   hl, draw_temp_buf2
    call VDP_WriteCell8Bytes
    ret

.draw16_unaligned:
    push bc
    push de
    push hl
    push ix

    ld   a, c
    and  7
    ld   (sprite_shift), a

    ld   d, b                  ; D = Y pixel
    ld   a, c
    and  $F8
    ld   e, a                  ; E = X primo blocco

    ld   b, 16                 ; 16 linee
.draw16_loop:
    ld   h, (ix+0)
    ld   l, (ix+1)
    ld   c, 0

    ld   a, (sprite_shift)
    or   a
    jr   z, .draw16_no_shift

.draw16_shift_loop:
    srl  h
    rr   l
    rr   c
    dec  a
    jr   nz, .draw16_shift_loop

.draw16_no_shift:
    push de

    ; Colonna 0:
    ld   a, e
    call Gfx_GetBackgroundByte
    or   h
    call VDP_WritePixelByte

    ; Colonna 1:
    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    or   l
    call VDP_WritePixelByte

    ; Colonna 2 (se c'è shift):
    ld   a, (sprite_shift)
    or   a
    jr   z, .draw16_done

    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    or   c
    call VDP_WritePixelByte

.draw16_done:
    pop  de
    inc  d
    inc  ix
    inc  ix
    djnz .draw16_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_ErasePixelSprite16x16
; Cancella uno sprite 16x16 ripristinando il background originale
; Input: C = X pixel, B = Y pixel
;---------------------------------------------------------------------------
Gfx_ErasePixelSprite16x16:
    ld   a, b
    and  7
    jp   nz, .erase16_unaligned ; Se Y non è multiplo di 8, usa il percorso generico

    ; --- PATH VELOCE ALLINEATO (Y multiplo di 8) ---
    push bc
    push de
    push hl

    ld   a, b
    rrca : rrca : rrca
    and  15
    ld   b, a                  ; B = Row (0..15)

    ld   a, c
    and  7
    ld   (sprite_shift), a     ; sprite_shift = C & 7

    ld   a, c
    rrca : rrca : rrca
    and  31
    ld   c, a                  ; C = Col (0..31)

    ; --- 1. RIGA SUPERIORE (Row B) ---
    push bc
    call Gfx_RestoreCell8x8    ; (Row B, Col C)
    pop  bc

    push bc
    inc  c
    ld   a, c
    cp   32
    jr   nc, .e16_skip_r0_c1
    call Gfx_RestoreCell8x8    ; (Row B, Col C+1)
.e16_skip_r0_c1:
    pop  bc

    ld   a, (sprite_shift)
    or   a
    jr   z, .erase16_fast_row1

    push bc
    inc  c : inc c
    ld   a, c
    cp   32
    jr   nc, .e16_skip_r0_c2
    call Gfx_RestoreCell8x8    ; (Row B, Col C+2)
.e16_skip_r0_c2:
    pop  bc

.erase16_fast_row1:
    ; --- 2. RIGA INFERIORE (Row B+1) ---
    inc  b
    ld   a, b
    cp   16
    jr   nc, .erase16_fast_done

    push bc
    call Gfx_RestoreCell8x8    ; (Row B+1, Col C)
    pop  bc

    push bc
    inc  c
    ld   a, c
    cp   32
    jr   nc, .e16_skip_r1_c1
    call Gfx_RestoreCell8x8    ; (Row B+1, Col C+1)
.e16_skip_r1_c1:
    pop  bc

    ld   a, (sprite_shift)
    or   a
    jr   z, .erase16_fast_done

    inc  c : inc c
    ld   a, c
    cp   32
    jr   nc, .erase16_fast_done
    call Gfx_RestoreCell8x8    ; (Row B+1, Col C+2)

.erase16_fast_done:
    pop  hl
    pop  de
    pop  bc
    ret

.erase16_unaligned:
    push bc
    push de
    push hl

    ld   d, b                  ; D = Y pixel
    ld   a, c
    and  $F8
    ld   e, a                  ; E = X primo blocco

    ld   a, c
    and  7
    ld   (sprite_shift), a

    ld   b, 16
.erase16_loop:
    push bc
    push de

    ; Colonna 0:
    ld   a, e
    call Gfx_GetBackgroundByte
    call VDP_WritePixelByte

    ; Colonna 1:
    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    call VDP_WritePixelByte

    ; Colonna 2:
    ld   a, (sprite_shift)
    or   a
    jr   z, .erase16_done

    ld   a, e
    add  a, 8
    ld   e, a
    call Gfx_GetBackgroundByte
    call VDP_WritePixelByte

.erase16_done:
    pop  de
    pop  bc
    inc  d
    djnz .erase16_loop

    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_Clear16x16_Black
; Pulisce un'area 16x16 a nero (usato in schermate speciali come vittoria)
; Input: C = X pixel, B = Y pixel
;---------------------------------------------------------------------------
Gfx_Clear16x16_Black:
    push bc
    push de
    push hl

    ld   d, b
    ld   a, c
    and  $F8
    ld   e, a
    ld   b, 16
.clr_loop:
    push bc
    push de
    xor  a
    call VDP_WritePixelByte
    ld   a, e
    add  a, 8
    ld   e, a
    xor  a
    call VDP_WritePixelByte
    pop  de
    pop  bc
    inc  d
    djnz .clr_loop

    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_InitAirBar
; Inizializza e disegna la barra dell'aria a Riga 17
;---------------------------------------------------------------------------
Gfx_InitAirBar:
    push af
    push bc
    push de
    push hl

    ld   a, 224
    ld   (air_pixels), a
    xor  a
    ld   (air_timer), a

    ; 1. Disegna "AIR " alle colonne 0..3 di Riga 17 (Bianco su Rosso MSX = $F6)
    ld   hl, air_label_text
    ld   c, 0
.label_loop:
    ld   b, 17
    ld   d, $F6                ; Bianco brillante su Rosso
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .label_col_ok
    ld   d, $F1                ; Bianco su Nero in B/N
.label_col_ok:
    ld   a, (hl)
    call VDP_PrintChar
    inc  hl
    inc  c
    ld   a, c
    cp   4
    jr   c, .label_loop

    ; 2. Inizializza le 28 colonne piene della barra (Cols 4..31)
    ld   c, 4
.bar_init:
    ; PGT riga 17 colonna C: scanline 0 e 7 a 0, scanlines 1..6 a $FF
    ld   d, $FF
    call VDP_WriteAirColPattern

    ; PCT riga 17 colonna C:
    ; Cols 4..13: Rosso MSX ($F6)
    ; Cols 14..31: Verde MSX ($F3)
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 17
    set  5, h                  ; H = Row 17 in PCT ($31)

    di
    ld   a, l
    out  (VDP_CMD), a
    ld   a, h
    or   $40
    out  (VDP_CMD), a

    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .not_bw_bar
    ld   a, c
    cp   14
    ld   a, $E1                ; Grigio su Nero per livello basso
    jr   c, .write_col
    ld   a, $F1                ; Bianco su Nero per livello normale
    jr   .write_col
.not_bw_bar:
    ld   a, c
    cp   14
    ld   a, $F6                ; Bianco su Rosso
    jr   c, .write_col
    ld   a, $F3                ; Bianco su Verde
.write_col:
    ld   b, 8
.col_wr:
    out  (VDP_DATA), a
    nop : nop : nop : nop : nop
    djnz .col_wr
    ei

    inc  c
    ld   a, c
    cp   32
    jr   c, .bar_init

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; VDP_WriteAirColPattern
; Scrive un pattern (D per scanline 1..6, 0 per scanline 0 e 7) nella colonna video C
; Input: C = colonna video (4..31), D = maschera scanlines 1..6
;---------------------------------------------------------------------------
VDP_WriteAirColPattern:
    push bc
    push de
    push hl

    ; Indirizzo VRAM PGT: Row 17 ($11), Col C ($1100 + C * 8)
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 17                 ; Row 17 PGT ($1100)

    di
    ld   a, l
    out  (VDP_CMD), a
    ld   a, h
    or   $40                   ; Bit 6 = 1 per scrittura VRAM
    out  (VDP_CMD), a

    ; Scrivi 8 byte con timing sicuro hardware (>= 29 T-states tra out)
    xor  a
    out  (VDP_DATA), a         ; scanline 0 = 0
    nop : nop : nop : nop : nop
    ld   a, d
    out  (VDP_DATA), a         ; scanline 1 = D
    nop : nop : nop : nop : nop
    out  (VDP_DATA), a         ; scanline 2 = D
    nop : nop : nop : nop : nop
    out  (VDP_DATA), a         ; scanline 3 = D
    nop : nop : nop : nop : nop
    out  (VDP_DATA), a         ; scanline 4 = D
    nop : nop : nop : nop : nop
    out  (VDP_DATA), a         ; scanline 5 = D
    nop : nop : nop : nop : nop
    out  (VDP_DATA), a         ; scanline 6 = D
    nop : nop : nop : nop : nop
    xor  a
    out  (VDP_DATA), a         ; scanline 7 = 0
    ei

    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_UpdateAirBar
; Aggiorna la barra dell'aria in base ad air_pixels (0..224)
; Aggiorna solo la colonna attiva al bordo, eliminando tearing e glitch VDP.
;---------------------------------------------------------------------------
Gfx_UpdateAirBar:
    push af
    push bc
    push de
    push hl

    ld   a, (air_pixels)
    cp   224
    jr   nc, .update_done      ; Se air_pixels >= 224, la barra è piena al 100%

    ; Calcola colonna barra (0..27) = air_pixels / 8
    ld   c, a
    srl  c : srl  c : srl  c   ; C = air_pixels >> 3 (0..27)

    ; Calcola maschera bit (0..7) = air_pixels & 7
    and  7
    ld   e, a
    ld   d, 0
    ld   hl, air_bar_masks
    add  hl, de
    ld   d, (hl)               ; D = maschera scanlines 1..6

    ; Disegna colonna attiva (Colonna video a schermo = C + 4)
    ld   a, c
    add  a, 4
    ld   c, a                  ; C = colonna video (4..31)
    call VDP_WriteAirColPattern

    ; Se non siamo all'estrema destra della barra, assicurati che la colonna
    ; successiva a destra (C + 1) sia pulita/svuotata (D = 0)
    ld   a, c
    cp   31
    jr   nc, .update_done

    inc  c
    ld   d, 0
    call VDP_WriteAirColPattern

.update_done:
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

air_label_text:
    db "AIR "

air_bar_masks:
    db %00000000
    db %10000000
    db %11000000
    db %11100000
    db %11110000
    db %11111000
    db %11111100
    db %11111110
    db %11111111

;---------------------------------------------------------------------------
; Gfx_DrawCrumblingTile
; Disegna una tile Crumbling Floor a (Row B, Col C) nello stadio E (0..8)
;---------------------------------------------------------------------------
Gfx_DrawCrumblingTile:
    push bc
    push de
    push hl
    push ix

    ; Indirizzo PGT: H = B, L = C * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    ; IX = room_ptr + OFFSET_CRUMBLING + 1 (bitmap 8 byte)
    ld   hl, (room_ptr)
    ld   bc, OFFSET_CRUMBLING + 1
    add  hl, bc
    push hl
    pop  ix

    ld   d, 0                  ; line = 0..7
.crumb_loop:
    ld   a, d
    sub  e                     ; line - stage
    jr   c, .erase_crumb_line

    push de
    push ix
    ld   e, a
    ld   d, 0
    add  ix, de
    ld   a, (ix+0)
    pop  ix
    pop  de
    out  (VDP_DATA), a
    jr   .next_crumb_line

.erase_crumb_line:
    xor  a
    out  (VDP_DATA), a

.next_crumb_line:
    inc  d
    ld   a, d
    cp   8
    jr   c, .crumb_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; VDP_DrawPortal
; Disegna graficamente il portale della stanza (16x16 pixel, 2x2 celle 8x8)
; Scrive la bitmap in VRAM PGT ($0000..$17FF) e i colori in VRAM PCT ($2000..$37FF)
; e memorizza portal_row, portal_col e portal_static_color.
;---------------------------------------------------------------------------
VDP_DrawPortal:
    push hl
    push de
    push bc
    push ix

    ; 1. Calcola coordinate portale da OFFSET_PORTAL + 33 (AttrAddr)
    ld   hl, (room_ptr)
    ld   de, OFFSET_PORTAL + 33
    add  hl, de
    ld   c, (hl)
    inc  hl
    ld   b, (hl)               ; BC = AttrAddr Spectrum (23552 + Row * 32 + Col)
    ld   h, b
    ld   l, c
    ld   bc, -23552
    add  hl, bc                ; HL = AttrOffset (0..511)

    ld   a, l
    and  31
    ld   (portal_col), a       ; portal_col = Col (0..31)

    srl  h : rr l : srl h : rr l : srl h : rr l : srl h : rr l : srl h : rr l
    ld   a, l
    ld   (portal_row), a       ; portal_row = Row (0..15)

    ; 2. Determina il colore MSX statico originale
    ld   hl, (room_ptr)
    ld   de, OFFSET_PORTAL
    add  hl, de
    ld   a, (hl)
    call VDP_SpectrumAttrToMSXColor
    ld   (portal_static_color), a
    ld   d, a                  ; D = byte colore MSX

    ; 3. Disegna le 4 celle del portale (2x2)
    ; HL base dei dati grafici = room_ptr + OFFSET_PORTAL + 1
    ld   hl, (room_ptr)
    ld   bc, OFFSET_PORTAL + 1
    add  hl, bc
    push hl
    pop  ix                    ; IX = puntatore a 32 byte di bitmap del portale

    ; Cella (0, 0): Row = portal_row, Col = portal_col, Offset = IX + 0
    ld   a, (portal_row)
    ld   b, a
    ld   a, (portal_col)
    ld   c, a
    push ix
    pop  hl                    ; HL = IX + 0
    call .draw_portal_cell

    ; Cella (0, 1): Row = portal_row, Col = portal_col + 1, Offset = IX + 1
    ld   a, (portal_row)
    ld   b, a
    ld   a, (portal_col)
    inc  a
    ld   c, a
    push ix
    pop  hl
    inc  hl                    ; HL = IX + 1
    call .draw_portal_cell

    ; Cella (1, 0): Row = portal_row + 1, Col = portal_col, Offset = IX + 16
    push ix
    pop  hl
    push de
    ld   de, 16
    add  hl, de
    pop  de                    ; HL = IX + 16 (DE preservato)
    ld   a, (portal_row)
    inc  a
    ld   b, a                  ; B = portal_row + 1
    ld   a, (portal_col)
    ld   c, a                  ; C = portal_col
    call .draw_portal_cell

    ; Cella (1, 1): Row = portal_row + 1, Col = portal_col + 1, Offset = IX + 17
    push ix
    pop  hl
    push de
    ld   de, 17
    add  hl, de
    pop  de                    ; HL = IX + 17 (DE preservato)
    ld   a, (portal_row)
    inc  a
    ld   b, a                  ; B = portal_row + 1
    ld   a, (portal_col)
    inc  a
    ld   c, a                  ; C = portal_col + 1
    call .draw_portal_cell

    pop  ix
    pop  bc
    pop  de
    pop  hl
    ret

; Subroutine per disegnare una cella 8x8 del portale
; Input:
;   B = Row (0..15)
;   C = Col (0..31)
;   D = Colore MSX (Ink alto, Paper basso)
;   HL = Puntatore al primo byte scanline (stride 2)
.draw_portal_cell:
    push bc
    push de
    push hl

    ; 1. VRAM PGT: Indirizzo = Row * 256 + Col * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    pop  hl                    ; HL = puntatore dati bitmap
    push hl
    ld   c, VDP_DATA
    ld   b, 8
.dpc_pgt_loop:
    ld   a, (hl)
    out  (c), a
    inc  hl
    inc  hl
    nop
    djnz .dpc_pgt_loop

    ; 2. VRAM PCT: Indirizzo = (Row | $20) * 256 + Col * 8
    pop  hl
    pop  de                    ; D = colore MSX
    pop  bc                    ; B = Row, C = Col
    push bc
    push de

    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    set  5, h                  ; H = B | $20 (VRAM_PCT)
    call VDP_SetWriteAddress

    ld   c, VDP_DATA
    ld   b, 8
.dpc_pct_loop:
    out  (c), d
    nop : nop : nop : nop : nop
    djnz .dpc_pct_loop

    ; 3. Aggiorna room_cell_colors in RAM: B * 32 + C
    ld   l, b
    ld   h, 0
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, c
    ld   d, 0
    add  hl, de
    ld   de, room_cell_colors
    add  hl, de
    pop  de                    ; D = colore MSX
    ld   (hl), d
    pop  bc                    ; B = Row, C = Col
    ret

;---------------------------------------------------------------------------
; Gfx_AnimatePortal
; Aggiorna il colore del portale (16x16, 2x2 celle) in VRAM PCT
; Esegue l'effetto FLASH originale Spectrum quando game_objective_completed = 1
;---------------------------------------------------------------------------
Gfx_AnimatePortal:
    push hl
    push de
    push bc

    ; 1. Determina colore MSX base (da byte 0 di OFFSET_PORTAL)
    ld   hl, (room_ptr)
    ld   de, OFFSET_PORTAL
    add  hl, de
    ld   a, (hl)
    call VDP_SpectrumAttrToMSXColor
    ld   d, a                  ; D = colore normale

    ; 2. Se obiettivo completato, applica lampeggio FLASH come ZX Spectrum
    ld   a, (game_objective_completed)
    or   a
    jr   z, .gap_check_color

    ; FLASH: il bit 4 di counter commuta ogni 16 frame (~320ms, periodo 32 frame = 640ms)
    ld   a, (counter)
    and  16
    jr   z, .gap_check_color
    ; Fase invertita: scambia Ink e Paper (inversione dei nibble)
    ld   a, d
    rlca : rlca : rlca : rlca
    ld   d, a

.gap_check_color:
    ; Se il colore corrente coincide con quello gia' applicato, non riscrivere VRAM
    ld   a, (portal_static_color)
    cp   d
    jr   z, .gap_done

    ld   a, d
    ld   (portal_static_color), a ; Salva nuovo colore attivo

    ; 3. Applica il colore alle 4 celle del portale (2x2):
    ; (Row B, Col C), (Row B, Col C+1), (Row B+1, Col C), (Row B+1, Col C+1)
    ld   a, (portal_row)
    ld   b, a
    ld   a, (portal_col)
    ld   c, a

    call .write_portal_cell_col
    inc  c
    call .write_portal_cell_col
    dec  c
    inc  b
    call .write_portal_cell_col
    inc  c
    call .write_portal_cell_col

.gap_done:
    pop  bc
    pop  de
    pop  hl
    ret

.write_portal_cell_col:
    push bc
    push de
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    set  5, h                  ; H = B | $20 (VRAM_PCT)
    call VDP_SetWriteAddress
    ld   c, VDP_DATA
    ld   b, 8
.pcol_w:
    out  (c), d
    nop : nop : nop : nop : nop
    djnz .pcol_w

    ; Aggiorna room_cell_colors in RAM: B * 32 + C
    pop  de                    ; D = colore
    pop  bc                    ; B = Row, C = Col
    push bc
    push de
    ld   l, b
    ld   h, 0
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, c
    ld   d, 0
    add  hl, de
    ld   de, room_cell_colors
    add  hl, de
    pop  de
    ld   (hl), d
    pop  bc
    ret

;---------------------------------------------------------------------------
; Gfx_DrawConveyorsAndRamps
; Inizializza i dati del nastro trasportatore (Conveyor) della stanza
;---------------------------------------------------------------------------
Gfx_DrawConveyorsAndRamps:
    push hl
    push de
    push bc

    ld   hl, (room_ptr)
    ld   de, OFFSET_CONVEYOR_DATA
    add  hl, de

    ld   a, (hl)               ; Direction (0=Left, 1=Right)
    ld   (conveyor_dir), a
    inc  hl
    ld   e, (hl)
    inc  hl
    ld   d, (hl)               ; DE = Location
    inc  hl
    ld   a, (hl)               ; Length
    ld   (conveyor_len), a

    ; Col = DE & 31
    ld   a, e
    and  31
    ld   (conveyor_col), a

    ; Row = (D & 8) | ((E >> 5) & 7)
    ld   a, e
    and  %11100000
    rrca : rrca : rrca : rrca : rrca
    ld   b, a
    ld   a, d
    and  %00001000
    or   b
    ld   (conveyor_row), a

    ; Inizializza conveyor_tile_ram con il bitmap originale del tile Conveyor
    ld   a, (conveyor_len)
    or   a
    jr   z, .no_conveyor_init

    ld   hl, (room_ptr)
    ld   de, OFFSET_CONVEYOR + 1
    add  hl, de                ; HL punta ai dati bitmap di Tile 4 (Conveyor)
    ld   de, conveyor_tile_ram
    ld   bc, 8
    ldir

    ; Reindirizza il puntatore di Tile 4 in room_tile_table a conveyor_tile_ram
    ld   hl, conveyor_tile_ram
    ld   (room_tile_table + 8), hl

.no_conveyor_init:
    pop  bc
    pop  de
    pop  hl
    ret

;---------------------------------------------------------------------------
; Gfx_AnimateConveyor
; Anima il nastro trasportatore della stanza corrente (routine Spectrum 37125)
; Ruota scanline 0 di 2 bit nella direzione del nastro,
; e scanline 2 di 2 bit nella direzione opposta.
; Aggiorna conveyor_tile_ram e scrive scanline 0, 1 e 2 nella VRAM PGT
; per tutte le celle del nastro (da conveyor_col a conveyor_col + conveyor_len - 1).
;---------------------------------------------------------------------------
Gfx_AnimateConveyor:
    ld   a, (conveyor_len)
    or   a
    ret  z                     ; Nessun nastro attivo nella stanza

    push bc
    push de
    push hl

    ; 1. Leggi scanline 0, 1 e 2 attuali dal buffer RAM
    ld   hl, conveyor_tile_ram
    ld   a, (hl)               ; A = scanline 0
    inc  hl
    ld   d, (hl)               ; D = scanline 1 (statico)
    inc  hl
    ld   e, (hl)               ; E = scanline 2

    ; 2. Ruota scanline 0 e 2 in base a conveyor_dir (0 = Left, 1 = Right)
    ld   b, a                  ; B = scanline 0
    ld   a, (conveyor_dir)
    or   a
    jr   nz, .conv_anim_right

    ; Nastro a Sinistra:
    ; scanline 0 ruota a sinistra di 2 bit
    ld   a, b
    rlca
    rlca
    ld   b, a                  ; B = nuovo scanline 0
    ; scanline 2 ruota a destra di 2 bit
    ld   a, e
    rrca
    rrca
    ld   e, a                  ; E = nuovo scanline 2
    jr   .conv_save_ram

.conv_anim_right:
    ; Nastro a Destra:
    ; scanline 0 ruota a destra di 2 bit
    ld   a, b
    rrca
    rrca
    ld   b, a                  ; B = nuovo scanline 0
    ; scanline 2 ruota a sinistra di 2 bit
    ld   a, e
    rlca
    rlca
    ld   e, a                  ; E = nuovo scanline 2

.conv_save_ram:
    ; Salva nel buffer RAM conveyor_tile_ram
    ld   hl, conveyor_tile_ram
    ld   (hl), b               ; scanline 0 = B
    inc  hl
    inc  hl
    ld   (hl), e               ; scanline 2 = E

    ; 3. Aggiorna VRAM PGT per tutte le celle del nastro
    ; B = scanline 0, D = scanline 1, E = scanline 2
    ld   a, (conveyor_len)
    ld   c, a                  ; C = contatore celle rimanenti
    ld   a, (conveyor_col)     ; A = colonna corrente (0..31)

.conv_vram_loop:
    push af                    ; Salva colonna corrente
    push bc                    ; Salva B (scanline 0) e C (contatore)
    push de                    ; Salva D (scanline 1) ed E (scanline 2)

    ; Calcola indirizzo PGT: H = conveyor_row, L = Col * 8
    rlca
    rlca
    rlca
    and  $F8
    ld   l, a
    ld   a, (conveyor_row)
    ld   h, a
    call VDP_SetWriteAddress   ; Imposta puntatore VRAM a scanline 0 della cella

    ; Invia scanline 0, 1 e 2 alla porta dati VDP
    ld   a, b                  ; scanline 0
    out  (VDP_DATA), a
    nop : nop : nop : nop : nop
    ld   a, d                  ; scanline 1
    out  (VDP_DATA), a
    nop : nop : nop : nop : nop
    ld   a, e                  ; scanline 2
    out  (VDP_DATA), a

    pop  de                    ; Ripristina D (scanline 1) ed E (scanline 2)
    pop  bc                    ; Ripristina B (scanline 0) e C (contatore)
    pop  af                    ; Ripristina colonna corrente
    inc  a                     ; Prossima colonna
    dec  c                     ; Decrementa contatore celle
    jr   nz, .conv_vram_loop

    pop  hl
    pop  de
    pop  bc
    ret

; Stubs di compatibilità
Gfx_SetEnemyColorAttributes:
Gfx_RestoreEnemyColorAttributes:
    ret

;---------------------------------------------------------------------------
; Gfx_DrawWillyLifeIcon
; Disegna una vita di Willy alle coordinate HUD (Row 21 per testa, Row 22 per corpo)
; Input: C = Colonna (0..31), A = colore MSX
;---------------------------------------------------------------------------
Gfx_DrawWillyLifeIcon:
    push af
    push bc
    push de
    push hl

    ld   d, a                  ; D = Colore MSX
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .not_bw_life
    ld   d, $F1                ; Bianco su Nero MSX in B/N
.not_bw_life:
    push de

    ; 1. Testa a Row 21, Col C (HEAD_GRAPH_RIGHT)
    ld   b, 21
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    ld   hl, Willy + (0 * 8)
    ld   b, 8
.life_head_pat:
    ld   a, (hl)
    out  (VDP_DATA), a
    inc  hl
    djnz .life_head_pat

    pop  de
    push de
    ; PCT Testa
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 21
    set  5, h
    call VDP_SetWriteAddress
    ld   a, d
    ld   b, 8
.life_head_col:
    out  (VDP_DATA), a
    djnz .life_head_col

    ; 2. Corpo a Row 22, Col C (Body right frame 0)
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 22
    call VDP_SetWriteAddress

    ld   hl, Willy + (1 * 8)
    ld   b, 8
.life_body_pat:
    ld   a, (hl)
    out  (VDP_DATA), a
    inc  hl
    djnz .life_body_pat

    pop  de
    ; PCT Corpo
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 22
    set  5, h
    call VDP_SetWriteAddress
    ld   a, d
    ld   b, 8
.life_body_col:
    out  (VDP_DATA), a
    djnz .life_body_col

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; Gfx_EraseWillyLifeIcon
; Cancella l'icona della vita (Row 21 e 22, Col C)
;---------------------------------------------------------------------------
Gfx_EraseWillyLifeIcon:
    push bc
    push de
    push hl

    ; Row 21
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 21
    call VDP_SetWriteAddress
    xor  a
    ld   b, 8
.e_h_p:
    out  (VDP_DATA), a
    djnz .e_h_p

    ; Row 22
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, 22
    call VDP_SetWriteAddress
    xor  a
    ld   b, 8
.e_b_p:
    out  (VDP_DATA), a
    djnz .e_b_p

    pop  hl
    pop  de
    pop  bc
    ret
