;===========================================================================
; items.asm - Item management, collision, animation & scoring for MSX1
;===========================================================================

; -------------------------------------------------------------------
; DetermineCurrentRoomID
; Determina l'ID della stanza corrente confrontando room_ptr con RoomsListTable
; Output: A = ID della stanza (0..NUM_ROOMS-1), (current_room) = A
; -------------------------------------------------------------------
DetermineCurrentRoomID:
    push hl
    push de
    push bc

    ld   a, (current_bank_page2)
    cp   2
    jr   z, .bank2

    ld   hl, RoomsListTable
    ld   b, 16
    ld   c, 0
    jr   .start_search

.bank2:
    ld   hl, RoomsListTable + (16 * 2)
    ld   b, NUM_ROOMS - 16
    ld   c, 16

.start_search:
    ld   de, (room_ptr)

.loop:
    ld   a, (hl)
    cp   e
    jr   nz, .no_match
    inc  hl
    ld   a, (hl)
    cp   d
    jr   z, .found
    dec  hl

.no_match:
    inc  hl
    inc  hl
    inc  c
    djnz .loop
    ld   c, 0

.found:
    ld   a, c
    ld   (current_room), a

    pop  bc
    pop  de
    pop  hl
    ret

; -------------------------------------------------------------------
; ResetItemsTable / Items_ResetCurrentRoomItems
; Ripristina tutti gli item della stanza (nessuno raccolto)
; -------------------------------------------------------------------
ResetItemsTable:
Items_ResetCurrentRoomItems:
    push hl
    push de
    push bc
    ld   hl, item_collected_room
    ld   (hl), 0
    ld   de, item_collected_room + 1
    ld   bc, 7
    ldir
    pop  bc
    pop  de
    pop  hl
    ret

; -------------------------------------------------------------------
; Items_DrawRoom
; Disegna tutti gli item attivi della stanza corrente
; -------------------------------------------------------------------
Items_DrawRoom:
    push hl
    push de
    push bc
    push ix
    push iy

    ; 1. Azzera items_grid (512 byte)
    ld   hl, items_grid
    ld   de, items_grid + 1
    ld   (hl), 0
    ld   bc, 511
    ldir

    ; 2. Nessun item attivo inizialmente nella cache
    xor  a
    ld   (num_room_items), a

    ld   iy, current_room_items

    ; 3. IX = Bitmap dell'item (8 byte)
    ld   hl, (room_ptr)
    ld   de, OFFSET_ITEM_GRAPHIC
    add  hl, de
    push hl
    pop  ix

    ; 4. HL = Inizio lista item nella stanza
    ld   hl, (room_ptr)
    ld   de, OFFSET_ITEMS
    add  hl, de

    ld   d, 0                  ; D = item index (0..4)

.loop:
    ld   a, (hl)               ; Byte 0: Color
    cp   $FF
    jr   z, .done
    or   a
    jr   z, .done

    ld   e, a                  ; E = Color Spectrum
    inc  hl
    ld   c, (hl)               ; C = AttrAddr Low
    inc  hl
    ld   b, (hl)               ; B = AttrAddr High
    inc  hl                    ; Salta Anim Byte
    inc  hl                    ; HL punta a Byte 4

    ; Controlla se questo item è già stato raccolto in RAM
    push hl
    ld   hl, item_collected_room
    push de
    ld   e, d
    ld   d, 0
    add  hl, de
    ld   a, (hl)               ; 0 = non raccolto, 1 = raccolto
    pop  de
    pop  hl
    or   a
    jr   nz, .next_item        ; Già raccolto -> salta

    ; Calcola Row e Col da BC: Offset = BC - 23552
    push hl
    ld   h, b
    ld   l, c
    ld   bc, -23552
    add  hl, bc

    ld   a, l
    and  31
    ld   c, a                  ; C = Col (0..31)

    srl  h : rr l : srl h : rr l : srl h : rr l : srl h : rr l : srl h : rr l
    ld   a, l
    ld   b, a                  ; B = Row (0..15)

    ; Disegna l'item sullo schermo MSX
    push ix
    pop  hl                    ; HL = puntatore bitmap
    call DrawItemGraphic

    ; Aggiorna items_grid: Row * 32 + Col
    push de
    ld   h, 0
    ld   l, b
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, c
    ld   d, 0
    add  hl, de
    ld   de, items_grid
    add  hl, de
    pop  de                    ; E = Color Spectrum
    ld   (hl), e

    pop  hl

    ; Salva nella cache current_room_items: Col, Row, Color, ItemIndex
    ld   (iy+0), c
    ld   (iy+1), b
    ld   (iy+2), e
    ld   (iy+3), d             ; ItemIndex (0..4)
    ld   (iy+4), 0

    ld   bc, 5
    add  iy, bc

    ld   a, (num_room_items)
    inc  a
    ld   (num_room_items), a

.next_item:
    inc  hl                    ; Avanza al prossimo item
    inc  d                     ; Prossimo item index
    jr   .loop

.done:
    ld   (iy+2), $FF           ; Terminatore

    ld   a, (num_room_items)
    or   a
    jr   nz, .room_has_items
    ld   a, 1
    ld   (game_objective_completed), a
    jr   .pop_and_ret
.room_has_items:
    xor  a
    ld   (game_objective_completed), a
.pop_and_ret:
    pop  iy
    pop  ix
    pop  bc
    pop  de
    pop  hl
    ret

; -------------------------------------------------------------------
; DrawItemGraphic
; Disegna l'oggetto 8x8 in VRAM (PGT e PCT) a (Row B, Col C)
; Input: B = Row, C = Col, HL = Bitmap 8B, E = Color Spectrum
; -------------------------------------------------------------------
DrawItemGraphic:
    push bc
    push de
    push hl
    push ix

    push hl
    pop  ix                    ; IX = bitmap pointer (8 byte)

    ; 1. PGT Address: H = B, L = C * 8
    ld   a, c
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    call VDP_SetWriteAddress

    ; 2. Converti colore Spectrum in colore MSX
    ld   a, e
    call VDP_SpectrumAttrToMSXColor
    ld   d, a                  ; D = colore MSX

    ; 3. Aggiorna room_cell_colors in RAM: Row * 32 + Col
    push hl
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
    ld   (hl), d               ; Salva colore MSX nella cache RAM
    pop  hl

    ; 4. Scrivi 8 byte bitmap a VRAM PGT da IX
    ld   c, VDP_DATA
    ld   b, 8
.bmp_loop:
    ld   a, (ix+0)
    out  (c), a
    inc  ix
    nop : nop                  ; VDP timing safe
    djnz .bmp_loop

    ; 5. PCT Address: H = B | $20, L = C * 8
    set  5, h
    call VDP_SetWriteAddress

    ; 6. Scrivi 8 byte colore a VRAM PCT (D = colore MSX)
    ld   c, VDP_DATA
    ld   b, 8
.col_loop:
    out  (c), d
    nop : nop                  ; VDP timing safe
    djnz .col_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

; -------------------------------------------------------------------
; RestoreBackgroundCell
; Ridisegna la cella di sfondo a (Row B, Col C)
; -------------------------------------------------------------------
RestoreBackgroundCell:
    push iy
    push bc
    push de
    push hl
    push ix

    push bc
    pop  iy

    ld   a, b
    call GetCellFromUnpacked       ; A = tile index (0..7)

    ld   l, a
    ld   h, 0
    ld   e, a
    ld   d, 0
    add  hl, hl : add hl, hl : add hl, hl ; *8
    add  hl, de                           ; *9
    ld   de, OFFSET_TILES
    add  hl, de
    ld   de, (room_ptr)
    add  hl, de
    push hl
    pop  ix

    push iy
    pop  bc
    call VDP_DrawTile

    pop  ix
    pop  hl
    pop  de
    pop  bc
    pop  iy
    ret

; -------------------------------------------------------------------
; CheckWillyItemCollision
; Bounding box tra Willy (16x8) e Item (8x8)
; Input: A = Item Col (0..31), H = Item Row (0..15)
; Output: Carry Set se collisione
; -------------------------------------------------------------------
CheckWillyItemCollision:
    push de
    push hl
    push bc

    ld   bc, (PlayerPos)       ; C = PlayerX, B = PlayerY

    ; ItemX = Col * 8
    add  a, a : add a, a : add a, a
    ld   e, a                  ; E = ItemX

    ; ItemY = Row * 8
    ld   a, h
    add  a, a : add a, a : add a, a
    ld   d, a                  ; D = ItemY

    ; Controllo X: PlayerX nel range [ItemX - 7 .. ItemX + 7]
    ld   a, c
    sub  e
    jr   nc, .pos_x
    neg
.pos_x:
    cp   8
    jr   nc, .no_collision

    ; Controllo Y: PlayerY nel range [ItemY - 15 .. ItemY + 7]
    ld   a, b
    sub  d
    jr   nc, .player_below

    ; Player è sopra l'item (PlayerY < ItemY): |DeltaY| < 16
    neg
    cp   16
    jr   nc, .no_collision
    jr   .collided

.player_below:
    ; Player è sotto l'item (PlayerY >= ItemY): DeltaY < 8
    cp   8
    jr   nc, .no_collision

.collided:
    pop  bc
    pop  hl
    pop  de
    scf
    ret

.no_collision:
    pop  bc
    pop  hl
    pop  de
    or   a
    ret

; -------------------------------------------------------------------
; Items_CheckCollision
; Controlla la collisione con tutti gli item attivi
; -------------------------------------------------------------------
Items_CheckCollision:
    push hl
    push de
    push bc
    push iy

    ld   a, (num_room_items)
    or   a
    jr   z, .done

    ld   iy, current_room_items

.loop:
    ld   a, (iy+2)
    cp   $FF
    jr   z, .done
    or   a
    jr   z, .next_item

    ld   c, (iy+0)             ; Col
    ld   h, (iy+1)             ; Row

    ld   a, c
    call CheckWillyItemCollision
    jr   nc, .next_item

    ; --- ITEM RACCOLTO ---
    ; 1. Segna come raccolto in item_collected_room
    ld   e, (iy+3)             ; ItemIndex (0..4)
    ld   d, 0
    ld   hl, item_collected_room
    add  hl, de
    ld   (hl), 1

    ; 2. Rimuovi da items_grid
    ld   c, (iy+0)
    ld   b, (iy+1)
    push bc
    ld   h, 0
    ld   l, b
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, c
    ld   d, 0
    add  hl, de
    ld   de, items_grid
    add  hl, de
    ld   (hl), 0
    pop  bc

    ; 3. Disattiva slot in current_room_items
    ld   (iy+2), 0

    ; 4. Decrementa conteggio item rimanenti
    ld   hl, num_room_items
    ld   a, (hl)
    or   a
    jr   z, .no_dec_room
    dec  (hl)
    jr   nz, .no_dec_room
    ld   a, 1
    ld   (game_objective_completed), a
.no_dec_room:

    ld   a, (items_collected)
    inc  a
    ld   (items_collected), a

    ; 5. Punteggio: +100 punti
    call Score_AddItemPoints

    ; 6. Ripristina lo sfondo
    call RestoreBackgroundCell

    ; 7. Effetto sonoro PSG
    call Audio_PlayCollectSound

.next_item:
    ld   de, 5
    add  iy, de
    jr   .loop

.done:
    pop  iy
    pop  bc
    pop  de
    pop  hl
    ret

; -------------------------------------------------------------------
; CheckActiveItemAtCell
; Input: B = Row (0..15), C = Col (0..31)
; Output: Carry Set = Item presente, Carry Clear = Nessun item
; -------------------------------------------------------------------
CheckActiveItemAtCell:
    push de
    push hl

    ld   h, 0
    ld   l, b
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, c
    ld   d, 0
    add  hl, de
    ld   de, items_grid
    add  hl, de
    ld   a, (hl)
    or   a
    jr   z, .not_active

    pop  hl
    pop  de
    scf
    ret

.not_active:
    pop  hl
    pop  de
    or   a
    ret

; -------------------------------------------------------------------
; Score_Add1Point
; Aggiunge 1 punto BCD allo score
; -------------------------------------------------------------------
Score_Add1Point:
    push af
    push bc
    push de
    push hl

    ld   a, (player_score + 0)
    add  a, $01
    daa
    ld   (player_score + 0), a

    ld   a, (player_score + 1)
    adc  a, 0
    daa
    ld   (player_score + 1), a

    ld   a, (player_score + 2)
    adc  a, 0
    daa
    ld   (player_score + 2), a

    call Score_CheckAndUpdateHighScore
    call Gfx_UpdateScoreDisplay

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

; -------------------------------------------------------------------
; Score_AddItemPoints
; Aggiunge 100 punti BCD allo score
; -------------------------------------------------------------------
Score_AddItemPoints:
    push af
    push bc
    push de
    push hl

    ld   a, (player_score + 1)
    add  a, $01
    daa
    ld   (player_score + 1), a

    ld   a, (player_score + 2)
    adc  a, 0
    daa
    ld   (player_score + 2), a

    call Score_CheckAndUpdateHighScore
    call Gfx_UpdateScoreDisplay

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

; -------------------------------------------------------------------
; Score_ResetGameScore
; Resetta lo score a 0
; -------------------------------------------------------------------
Score_ResetGameScore:
    xor  a
    ld   (player_score + 0), a
    ld   (player_score + 1), a
    ld   (player_score + 2), a
    call Gfx_UpdateScoreDisplay
    ret

; -------------------------------------------------------------------
; Score_CheckAndUpdateHighScore
; -------------------------------------------------------------------
Score_CheckAndUpdateHighScore:
    push af
    push hl
    push de

    ld   a, (player_score + 2)
    ld   hl, high_score + 2
    cp   (hl)
    jr   c, .done
    jr   nz, .update

    ld   a, (player_score + 1)
    dec  hl
    cp   (hl)
    jr   c, .done
    jr   nz, .update

    ld   a, (player_score + 0)
    dec  hl
    cp   (hl)
    jr   c, .done
    jr   nz, .update
    jr   .done

.update:
    ld   hl, player_score
    ld   de, high_score
    ld   bc, 3
    ldir

.done:
    pop  de
    pop  hl
    pop  af
    ret

; -------------------------------------------------------------------
; CheckAllItemsCollected
; Output: Carry Set se tutti gli item sono stati raccolti
; -------------------------------------------------------------------
CheckAllItemsCollected:
    ld   a, (game_objective_completed)
    or   a
    jr   z, .not_completed
    scf
    ret
.not_completed:
    or   a
    ret

; -------------------------------------------------------------------
; Items_Animate
; Cicla l'animazione dei colori degli item su MSX VRAM PCT
; Esegue la formula originale Spectrum: Magenta (3) -> Giallo (6) -> Ciano (5) -> Verde (4)
; con frame divider a ~12.5Hz (ogni 4 frame)
; -------------------------------------------------------------------
Items_Animate:
    ld   a, (counter)
    and  3                     ; Anima ogni 4 frame (~12.5Hz, velocita' classica)
    ret  nz

    push hl
    push de
    push bc
    push iy

    ld   a, (num_room_items)
    or   a
    jr   z, .anim_done

    ld   iy, current_room_items

.anim_loop:
    ld   a, (iy+2)
    cp   $FF
    jr   z, .anim_done
    or   a
    jr   z, .next_anim_item

    ; Formula originale Spectrum (SkoolKit $8F63):
    ; B = (Paper & $F8) | 3, A = (iy+2) & 3 + B
    ; Cicla esattamente: 3 (Magenta) -> 6 (Yellow) -> 5 (Cyan) -> 4 (Green) -> 3
    and  $F8                   ; Preserva Paper e Bright
    or   $03                   ; Base Ink = 3
    ld   b, a                  ; B = (Paper & $F8) | 3
    ld   a, (iy+2)
    and  $03                   ; Isola offset rotazione
    add  a, b                  ; A = Nuovo attributo
    ld   (iy+2), a             ; Salva nella cache

    ; Converti in colore MSX
    call VDP_SpectrumAttrToMSXColor
    ld   d, a                  ; D = Colore MSX

    ; Aggiorna room_cell_colors per la cella (Row = iy+1, Col = iy+0)
    push de
    ld   l, (iy+1)             ; Row
    ld   h, 0
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl : add hl, hl
    ld   e, (iy+0)             ; Col
    ld   d, 0
    add  hl, de
    ld   de, room_cell_colors
    add  hl, de
    pop  de
    ld   (hl), d               ; Aggiorna colore corrente in RAM

    ; Aggiorna VRAM PCT per la cella (Row = iy+1, Col = iy+0)
    ld   b, (iy+1)             ; Row
    ld   a, (iy+0)             ; Col
    rlca : rlca : rlca
    and  $F8
    ld   l, a
    ld   h, b
    set  5, h                  ; PCT
    call VDP_SetWriteAddress

    ld   c, VDP_DATA
    ld   b, 8
.col_write:
    out  (c), d
    nop : nop                  ; VDP timing safe
    djnz .col_write

.next_anim_item:
    ld   bc, 5
    add  iy, bc
    jr   .anim_loop

.anim_done:
    pop  iy
    pop  bc
    pop  de
    pop  hl
    ret
