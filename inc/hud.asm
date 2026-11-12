;===========================================================================
; hud.asm - Heads-Up Display, Room Name, Score & Willy Lives for Manic Miner MSX1
;===========================================================================

status_line_template:
    db "High score 000000   Score 000000"

;---------------------------------------------------------------------------
; InitHUD
; Inizializza l'HUD
;---------------------------------------------------------------------------
InitHUD:
    push hl
    push de
    push bc

    call Gfx_PrintRoomName
    call Gfx_UpdateScoreDisplay
    call Gfx_PrintWillyLives

    pop  bc
    pop  de
    pop  hl
    ret

;---------------------------------------------------------------------------
; Gfx_PrintRoomName
; Stampa il nome della stanza (32 caratteri) alla riga 16
;---------------------------------------------------------------------------
Gfx_PrintRoomName:
    push hl
    push de
    push bc

    ld   hl, (room_ptr)
    ld   de, OFFSET_ROOM_NAME
    add  hl, de

    ld   b, 16                 ; Row 16
    ld   c, 0                  ; Col 0
    ld   e, 32                 ; 32 caratteri
    ld   d, $71                ; Cyan brillante su Nero MSX
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .name_col_ok
    ld   d, $F1                ; Bianco su Nero in B/N
.name_col_ok:
    call VDP_PrintString

    ; Aggiorna anche punteggio e vite
    call Gfx_UpdateScoreDisplay
    call Gfx_PrintWillyLives

    pop  bc
    pop  de
    pop  hl
    ret

;---------------------------------------------------------------------------
; Gfx_UpdateScoreDisplay
; Formatta e visualizza High Score e Score a Riga 19
;---------------------------------------------------------------------------
Gfx_UpdateScoreDisplay:
    push af
    push bc
    push de
    push hl
    push ix

    ; 0. Copia template statico in RAM
    ld   hl, status_line_template
    ld   de, status_line_buffer
    ld   bc, 32
    ldir

    ; 1. Formatta High Score (6 cifre a status_line_buffer + 11)
    ld   ix, high_score
    ld   hl, status_line_buffer + 11
    call Gfx_FormatBCD6

    ; 2. Formatta Player Score (6 cifre a status_line_buffer + 26)
    ld   ix, player_score
    ld   hl, status_line_buffer + 26
    call Gfx_FormatBCD6

    ; 3. Stampa la stringa formattata a Riga 19 (Giallo su Nero MSX = $B1)
    ld   hl, status_line_buffer
    ld   b, 19
    ld   c, 0
    ld   e, 32
    ld   d, $B1
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER_BW
    jr   nz, .score_col_ok
    ld   d, $F1                ; Bianco su Nero in B/N
.score_col_ok:
    call VDP_PrintString

    pop  ix
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; Gfx_FormatBCD6
; Converte 3 byte BCD (puntati da IX) in 6 caratteri ASCII (scritti in HL).
; IX+2 = cifre alte (centinaia di migliaia, decine di migliaia)
; IX+1 = cifre medie (migliaia, centinaia)
; IX+0 = cifre basse (decine, unità)
;---------------------------------------------------------------------------
Gfx_FormatBCD6:
    ; Cifra 0 (centinaia di migliaia)
    ld   a, (ix+2)
    rrca : rrca : rrca : rrca
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl

    ; Cifra 1 (decine di migliaia)
    ld   a, (ix+2)
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl

    ; Cifra 2 (migliaia)
    ld   a, (ix+1)
    rrca : rrca : rrca : rrca
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl

    ; Cifra 3 (centinaia)
    ld   a, (ix+1)
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl

    ; Cifra 4 (decine)
    ld   a, (ix+0)
    rrca : rrca : rrca : rrca
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl

    ; Cifra 5 (unità)
    ld   a, (ix+0)
    and  $0F
    add  a, '0'
    ld   (hl), a
    inc  hl
    ret

;---------------------------------------------------------------------------
; Gfx_PrintWillyLives
; Disegna le icone delle vite rimanenti di Willy a Riga 21/22
;---------------------------------------------------------------------------
Gfx_PrintWillyLives:
    push af
    push bc
    push de
    push hl

    ; Vita 1 (Col 0) - Giallo MSX ($B1)
    ld   a, (willy_lives)
    cp   1
    ld   c, 0
    jr   c, .erase_1
    ld   a, $B1
    call Gfx_DrawWillyLifeIcon
    jr   .check_2
.erase_1:
    call Gfx_EraseWillyLifeIcon

.check_2:
    ; Vita 2 (Col 2) - Cyan MSX ($71)
    ld   a, (willy_lives)
    cp   2
    ld   c, 2
    jr   c, .erase_2
    ld   a, $71
    call Gfx_DrawWillyLifeIcon
    jr   .check_3
.erase_2:
    call Gfx_EraseWillyLifeIcon

.check_3:
    ; Vita 3 (Col 4) - Verde MSX ($31)
    ld   a, (willy_lives)
    cp   3
    ld   c, 4
    jr   c, .erase_3
    ld   a, $31
    call Gfx_DrawWillyLifeIcon
    jr   .check_4
.erase_3:
    call Gfx_EraseWillyLifeIcon

.check_4:
    ; Vita 4 (Col 6) - Magenta MSX ($D1)
    ld   a, (willy_lives)
    cp   4
    ld   c, 6
    jr   c, .erase_4
    ld   a, $D1
    call Gfx_DrawWillyLifeIcon
    jr   .check_5
.erase_4:
    call Gfx_EraseWillyLifeIcon

.check_5:
    ; Vita 5 (Col 8) - Rosso MSX ($91)
    ld   a, (willy_lives)
    cp   5
    ld   c, 8
    jr   c, .erase_5
    ld   a, $91
    call Gfx_DrawWillyLifeIcon
    jr   .check_6
.erase_5:
    call Gfx_EraseWillyLifeIcon

.check_6:
    ; Vita 6 (Col 10) - Blu MSX ($51)
    ld   a, (willy_lives)
    cp   6
    ld   c, 10
    jr   c, .erase_6
    ld   a, $51
    call Gfx_DrawWillyLifeIcon
    jr   .check_7
.erase_6:
    call Gfx_EraseWillyLifeIcon

.check_7:
    ; Vita 7 (Col 12) - Bianco MSX ($F1)
    ld   a, (willy_lives)
    cp   7
    ld   c, 12
    jr   c, .erase_7
    ld   a, $F1
    call Gfx_DrawWillyLifeIcon
    jr   .done
.erase_7:
    call Gfx_EraseWillyLifeIcon

.done:
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret
