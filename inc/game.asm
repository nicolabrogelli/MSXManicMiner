;===========================================================================
; game.asm - Main Game Loop, Screens, Life/Death, Transitions for MSX1
;===========================================================================

title_str_1:        db "   MANIC MINER      "
title_str_2:        db " THE MSX MINING ADVENTURE  "
title_str_sep:      db "----------------------------"
title_str_goal:     db "COLLECT ALL KEYS IN CAVERNS "
title_str_mode_lost:  db "  MODE: < LOST IN THE MINE >"
title_str_mode_manic: db "  MODE: <   MANIC MINER    >"
title_str_mode_bw:    db "  MODE: < MANIC MINER B/N  >"
title_str_start:    db "> > PRESS ENTER TO START < <"
title_str_ctrl_hdr: db "         CONTROLS:          "
title_str_ctrl_1:   db " ARROWS: MOVE   SPACE: JUMP "
title_str_ctrl_2:   db "      ENTER: START GAME     "
title_str_credit:   db " 2026 8BIT SOFTWARE PROJECT "

game_over_str:      db "       G A M E   O V E R    "
victory_str_1:      db "      CONGRATULATIONS!      "
victory_str_2:      db "WILLY HAS ESCAPED THE MINES!"
victory_str_3:      db "      YOU HAVE WON!         "

;---------------------------------------------------------------------------
; ShowTitleScreen
; Schermata del titolo per MSX1
;---------------------------------------------------------------------------
ShowTitleScreen:
    call VDP_ClearScreenBlack

    ; Bordo a nero
    xor  a
    ld   (title_mode_debounce), a
    call VDP_SetBorderColor

    ; Stampa banner titolo
    ld   hl, title_str_1
    ld   b, 1
    ld   c, 6
    ld   e, 20
    ld   d, $B1                ; Giallo MSX
    call VDP_PrintString

    ld   hl, title_str_2
    ld   b, 3
    ld   c, 2
    ld   e, 27
    ld   d, $71                ; Cyan MSX
    call VDP_PrintString

    ld   hl, title_str_sep
    ld   b, 4
    ld   c, 2
    ld   e, 28
    ld   d, $51                ; Blu MSX
    call VDP_PrintString

    ; Disegna Willy al centro (X=104, Y=56)
    ld   bc, $3868             ; B = Y = 56, C = X = 104
    ld   ix, Willy + (0 * 8)
    call Gfx_DrawPixelSprite8x8
    ld   bc, $4068             ; B = Y = 64, C = X = 104
    ld   ix, Willy + (1 * 8)
    call Gfx_DrawPixelSprite8x8

    ; Disegna un guardiano o item a fianco (X=136, Y=56)
    ld   bc, $3888
    ld   ix, Willy + (4 * 8)   ; Willy facing left
    call Gfx_DrawPixelSprite8x8
    ld   bc, $4088
    ld   ix, Willy + (5 * 8)
    call Gfx_DrawPixelSprite8x8

    ; Testi informativi
    ld   hl, title_str_goal
    ld   b, 10
    ld   c, 2
    ld   e, 28
    ld   d, $31                ; Verde MSX
    call VDP_PrintString

    ; Mostra modalità di gioco iniziale (riga 12)
    call Title_DrawGameMode

    ld   hl, title_str_start
    ld   b, 14
    ld   c, 2
    ld   e, 28
    ld   d, $B1                ; Giallo MSX
    call VDP_PrintString

    ld   hl, title_str_sep
    ld   b, 15
    ld   c, 2
    ld   e, 28
    ld   d, $51
    call VDP_PrintString

    ld   hl, title_str_ctrl_hdr
    ld   b, 16
    ld   c, 2
    ld   e, 28
    ld   d, $F1                ; Bianco MSX
    call VDP_PrintString

    ld   hl, title_str_ctrl_1
    ld   b, 17
    ld   c, 2
    ld   e, 28
    ld   d, $B1
    call VDP_PrintString

    ld   hl, title_str_ctrl_2
    ld   b, 18
    ld   c, 2
    ld   e, 28
    ld   d, $B1
    call VDP_PrintString

    ld   hl, title_str_sep
    ld   b, 19
    ld   c, 2
    ld   e, 28
    ld   d, $51
    call VDP_PrintString

    ld   hl, title_str_credit
    ld   b, 21
    ld   c, 2
    ld   e, 28
    ld   d, $71
    call VDP_PrintString

    ; Attende rilascio ENTER (Row 7, bit 7 = 0)
.wait_enter_rel:
    halt
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .wait_enter_rel

    ; Loop con animazione ciclica colori per "PRESS ENTER TO START"
    ld   c, 0
.title_loop:
    halt
    inc  c
    ld   a, c
    srl  a : srl  a : srl  a
    and  7
    add  a, 8                  ; Bright colors
    ld   e, a
    ld   d, 0
    ld   hl, SpectrumToMSXColorTable
    add  hl, de
    ld   a, (hl)
    rlca : rlca : rlca : rlca
    or   MSX_BLACK             ; Ink su Paper Nero
    ld   d, a

    ; Ridisegna la stringa col nuovo colore
    push bc
    ld   hl, title_str_start
    ld   b, 14
    ld   c, 2
    ld   e, 28
    call VDP_PrintString
    pop  bc

    ; Controlla tasti freccia per selezione modalità di gioco
    call Title_CheckGameModeInput

    ; Controlla se ENTER è premuto (Row 7, Bit 7 = 0)
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   nz, .title_loop

    ; Attende rilascio ENTER
.wait_enter_after:
    halt
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .wait_enter_after

    ; Pulisci schermo e avvia gioco
    call VDP_ClearScreenBlack
    call ResetFullGameState
    jp   LoadRoomAndRestart

;---------------------------------------------------------------------------
; Title_DrawGameMode
; Disegna la stringa della modalità di gioco selezionata alla riga 12
;---------------------------------------------------------------------------
Title_DrawGameMode:
    push bc
    push de
    push hl
    ld   a, (selected_game_mode)
    cp   GAME_MODE_MANIC_MINER
    jr   z, .draw_manic
    cp   GAME_MODE_MANIC_MINER_BW
    jr   z, .draw_bw
    ld   hl, title_str_mode_lost
    jr   .do_print
.draw_manic:
    ld   hl, title_str_mode_manic
    jr   .do_print
.draw_bw:
    ld   hl, title_str_mode_bw
.do_print:
    ld   b, 12
    ld   c, 2
    ld   e, 28
    ld   d, $F1                ; Bianco MSX
    call VDP_PrintString
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; Title_CheckGameModeInput
; Controlla le frecce Sinistra e Destra (e Joy 1 / tasti O, P) per selezionare
; la modalità di gioco ciclicamente tra:
;   - Lost in the Mine (GAME_MODE_LOST_IN_THE_MINE = 0)
;   - Manic Miner      (GAME_MODE_MANIC_MINER = 1)
;   - Manic Miner B/N  (GAME_MODE_MANIC_MINER_BW = 2)
;---------------------------------------------------------------------------
Title_CheckGameModeInput:
    push bc
    push de
    push hl

    ; 1. Legge Row 8 (Bit 4 = Sinistra, Bit 7 = Destra; 0 = premuto)
    ld   a, 8
    call SNSMAT
    ld   b, a                  ; B = Row 8

    ; Controlla se entrambi i tasti freccia sono premuti contemporaneamente
    bit  4, b
    jr   nz, .chk_right_key
    bit  7, b
    jr   z, .no_input          ; Entrambi premuti -> ignora per evitare conflitti
    jr   .select_prev

.chk_right_key:
    bit  7, b
    jr   z, .select_next

    ; 2. Controlla tasti O e P (Row 4: Bit 4 = O, Bit 5 = P)
    ld   a, 4
    call SNSMAT
    bit  4, a
    jr   z, .select_prev
    bit  5, a
    jr   z, .select_next

    ; 3. Controlla Joystick Porta 1
    ld   a, 1
    call GTSTCK                ; A = direzione joystick (0..8)
    ; Sinistra: 6 <= A <= 8
    cp   6
    jr   c, .chk_joy_r
    cp   9
    jr   c, .select_prev
.chk_joy_r:
    ; Destra: 2 <= A <= 4
    cp   2
    jr   c, .no_input
    cp   5
    jr   c, .select_next
    jr   .no_input

.select_next:
    ld   a, (title_mode_debounce)
    or   a
    jr   nz, .done
    ld   a, 1
    ld   (title_mode_debounce), a

    ld   a, (selected_game_mode)
    inc  a
    cp   3
    jr   c, .set_mode
    xor  a
    jr   .set_mode

.select_prev:
    ld   a, (title_mode_debounce)
    or   a
    jr   nz, .done
    ld   a, 1
    ld   (title_mode_debounce), a

    ld   a, (selected_game_mode)
    dec  a
    cp   $FF
    jr   nz, .set_mode
    ld   a, 2

.set_mode:
    ld   (selected_game_mode), a
    call Title_DrawGameMode
    jr   .done

.no_input:
    xor  a
    ld   (title_mode_debounce), a

.done:
    pop  hl
    pop  de
    pop  bc
    ret

;---------------------------------------------------------------------------
; LoadRoomAndRestart
; Carica la stanza corrente e riavvia il loop
;---------------------------------------------------------------------------
LoadRoomAndRestart:
    ld   sp, STACK_POINTER

    ; Inizializza l'audio e assicura il silenzio assoluto durante il caricamento a schermo nero
    call Audio_Init

    ld   a, (current_room)
    call Mapper_SelectRoomBank

    ; Sincronizza room_ptr con RoomsListTable
    ld   e, a
    ld   d, 0
    ld   hl, RoomsListTable
    add  hl, de
    add  hl, de
    ld   e, (hl)
    inc  hl
    ld   d, (hl)
    ld   (room_ptr), de

    call Phys_LoadRoomSettings

    ; Azzera la griglia dei pavimenti sgretolabili
    ld   hl, crumbling_grid
    ld   de, crumbling_grid + 1
    ld   (hl), 0
    ld   bc, 511
    ldir
    xor  a
    ld   (crumbling_active_count), a
    ld   (crumbling_anim_timer), a
    ld   (portal_anim_timer), a
    ld   (portal_anim_frame), a

    call VDP_DrawRoom
    call Gfx_DrawConveyorsAndRamps
    call Gfx_PrintRoomName
    call Gfx_InitAirBar
    call Items_ResetCurrentRoomItems
    call Items_DrawRoom
    call Enemy_LoadRoom
    call Enemy_RenderRoom

    ld   a, (transition_active)
    or   a
    jr   nz, .skip_player_pos
    call LoadPositionPlayeinRoom
    jr   .after_player_pos
.skip_player_pos:
    xor  a
    ld   (transition_active), a
.after_player_pos:

    ; Colore bordo hardware dalla stanza
    ld   hl, (room_ptr)
    ld   de, OFFSET_BORDER_COLOR
    add  hl, de
    ld   a, (hl)
    and  7
    ld   (room_border_color), a
    call VDP_SetBorderColor

    ld   a, $FF
    ld   (player_drawn_pos+1), a
    call Gfx_PrintPlayer

Main_loop:
.sync_loop:
    ld   hl, (counter)
    ld   de, (last_frame_counter)
    or   a
    sbc  hl, de
    ld   a, l
    cp   GAME_SPEED_DELAY
    jr   nc, .sync_done
    halt
    jr   .sync_loop

.sync_done:
    ld   hl, (counter)
    ld   (last_frame_counter), hl


    ; Invulnerabilità post-morte
    ld   a, (willy_safety_timer)
    or   a
    jr   z, .no_safety_dec
    dec  a
    ld   (willy_safety_timer), a
.no_safety_dec:

    ; 1. Salva posizioni vecchie del giocatore
    ld   bc, (PlayerPos)
    ld   (PlayerPosOld), bc

    ; 2. FASE DI INPUT E MOVIMENTO (calcola le nuove posizioni per il frame corrente)
    call Input_CheckCtrl
    call MovePlayer
    call Phys_ApplyGravity
    IF ENABLE_FALL_DEATH != 0
    jp   c, willy_dies
    ENDIF

    call Enemy_Update
    call Items_CheckCollision
    call Items_Animate
    call Kong_CheckSwitches

    ; 3. FASE DI AGGIORNAMENTO GRAFICA A VIDEO
    ; Cancella e disegna prima i guardiani
    call Enemy_EraseRoom
    call Enemy_DrawRoom

    ; Cancella e disegna Willy in sequenza immediata (evita che Willy rimanga
    ; assente da VRAM durante l'aggiornamento dei nemici, eliminando il flickering)
    call Gfx_ErasePlayer
    call Gfx_DrawPlayer
    call Gfx_AnimateConveyor
    call Gfx_AnimatePortal

    ; 6. Consumo aria
    call Phys_UpdateAir
    jp   c, willy_dies

    ; 7. Audio
    IF ENABLE_EFFECTS != 0
    call Audio_UpdateJumpSound
    call Audio_UpdateCollectSound
    ENDIF

    IF ENABLE_MUSIC != 0
    call Audio_UpdateMusic
    ENDIF

    ; 8. Vite
    IF ENABLE_ANIMATE_LIVES != 0
    call Gfx_PrintWillyLives
    ENDIF

    ; 9. Controllo portale
    call CheckPortalTransition
    jp   c, TriggerPortalTransition

    ; 10. Collisione Nasty
    IF ENABLE_NASTY_COLLISION_DEATH != 0
    call Phys_CheckNastyCollision
    jr   c, willy_dies
    ENDIF

    ; 11. Collisione Guardiani (sulle posizioni effettivamente a schermo)
    call CheckCollision
    jr   c, .guardian_collision_found
    jp   Main_loop

.guardian_collision_found:
    IF ENABLE_GUARDIAN_COLLISION_DEATH != 0
    jp   willy_dies
    ELSE
    jp   Main_loop
    ENDIF

;---------------------------------------------------------------------------
; willy_dies
; Sequenza di morte di Willy
;---------------------------------------------------------------------------
willy_dies:
    ld   hl, willy_lives
    ld   a, (hl)
    or   a
    jr   z, .check_game_over
    dec  (hl)
    jr   z, .check_game_over
    jr   .normal_respawn

.check_game_over:
    IF ENABLE_GAME_OVER_RESTART != 0
    jp   TriggerGameOver
    ELSE
    ld   a, 1
    ld   (willy_lives), a
    jr   .normal_respawn
    ENDIF

.normal_respawn:
    call Items_ResetCurrentRoomItems

    ; Breve pausa d'impatto a schermo (~0.24s a 50Hz) per visualizzare il contatto
    ld   b, 12
.death_impact_pause:
    halt
    djnz .death_impact_pause

    ; Silenzia tutti i canali audio prima dello schermo nero di morte
    call Audio_SilenceAll

    call VDP_ClearScreenBlack

    ld   b, 15
.death_pause:
    halt
    djnz .death_pause

    ; Reimposta la fisica di Willy
    xor  a
    ld   (velocity_y), a
    ld   (jump_pressed), a
    ld   (coyote_timer), a
    ld   (jump_frame), a
    ld   (jump_dir), a
    ld   (jump_apex_pause_timer), a
    ld   (body_state), a
    ld   (player_old_body), a
    ld   (player_old_dir), a
    ld   (sprite_shift), a
    ld   (collision_active), a
    ld   (willy_needs_redraw), a
    ld   (current_input_dir), a
    ld   (conveyor_caught), a
    ld   (transition_active), a
    ld   a, 1
    ld   (on_ground), a

    ld   a, RESPAWN_SAFETY_TIME
    ld   (willy_safety_timer), a

    jp   LoadRoomAndRestart

;---------------------------------------------------------------------------
; TriggerGameOver
; Schermata di Game Over fedele alla versione originale ZX Spectrum:
; - Mantiene intatto l'HUD nella parte inferiore (righe 16..23)
; - Pulisce l'area di gioco (righe 0..15)
; - Disegna Willy in piedi sul piedistallo (Plinth) al centro dello schermo
; - Il Piede gigante (Monty Python boot) scende dall'alto a 50Hz lasciando
;   il gambale continuo (trouser leg) disegnato dietro di sé
; - Tono sonoro PSG a frequenza crescente durante la discesa
; - Flash ritmico a 4 colori del Paper dello sfondo
; - Impatto sonoro (crunch noise) quando il piede schiaccia Willy sul piedistallo
; - Stampa "GAME" a sinistra e "OVER" a destra del gambale a riga 6
; - Animazione ad arcobaleno scintillante (glistening) sul testo "GAME OVER"
; - Ritorno al Title Screen
;---------------------------------------------------------------------------
TriggerGameOver:
    call Score_CheckAndUpdateHighScore

    ; 1. Silenzia Canale B (musica) e Canale C (effetti) del PSG
    ld   a, 9
    ld   e, 0
    call WRTPSG
    ld   a, 10
    ld   e, 0
    call WRTPSG

    ; Imposta Mixer PSG: Canale A abilitato a tono, disabilita rumore ($B8 = %10111000)
    ld   a, 7
    ld   e, %10111000
    call WRTPSG

    ; Attiva flag di game over
    ld   a, 1
    ld   (game_over_active), a

    ; Bordo a nero
    xor  a
    ld   (title_mode_debounce), a
    call VDP_SetBorderColor

    ; 2. Pulisci solo l'area di gioco superiore (righe 0..15, $1000 = 4096 byte)
    ;    preservando l'HUD delle stanze e il punteggio nelle righe 16..23
    ld   hl, VRAM_PGT
    ld   bc, $1000
    xor  a
    call FILVRM

    ld   hl, VRAM_PCT
    ld   bc, $1000
    ld   a, $F1                ; Bianco su sfondo Nero
    call FILVRM

    ; 3. Disegna il Piedistallo (Plinth) alle righe 14 e 15 (colonne 15 e 16)
    call GameOver_DrawPlinth

    ; 4. Disegna Willy sul piedistallo (Row 12 e 13, X=124, Y=96)
    ld   bc, $607C             ; B = Y = 96, C = X = 124
    ld   ix, Willy + (0 * 8)   ; Testa
    call Gfx_DrawPixelSprite8x8
    ld   bc, $687C             ; B = Y = 104, C = X = 124
    ld   ix, Willy + (1 * 8)   ; Corpo (frame 0)
    call Gfx_DrawPixelSprite8x8

    ; Pausa breve iniziale (~0.4s) prima della discesa del Piede
    ld   b, 20
.go_init_pause:
    halt
    djnz .go_init_pause

    ; 5. Discesa del Piede (50 passi, da Y=0 a Y=98 a passi di 2 pixel)
    ld   c, 0                  ; C = step (0..49)
.boot_descent_loop:
    push bc

    ; Calcola Y = C * 2
    ld   a, c
    add  a, a
    ld   b, a                  ; B = curr_y (0..98)

    ; Aggiorna variabile di distanza per compatibilità
    ld   a, c
    add  a, a : add a, a       ; step * 4
    ld   (game_over_distance), a

    ; Disegna lo sprite del Piede a quota B (senza cancellare sopra)
    call GameOver_DrawBoot

    ; Suono PSG: tono a pitch crescente sul Canale A
    ; Periodo = 1000 - step * 16 (da 1000 giù a ~216)
    ld   a, c
    ld   l, a
    ld   h, 0
    add  hl, hl : add hl, hl : add hl, hl : add hl, hl ; HL = step * 16
    ex   de, hl
    ld   hl, 1000
    or   a
    sbc  hl, de                ; HL = 1000 - step * 16
    ld   a, 0
    ld   e, l
    call WRTPSG
    ld   a, 1
    ld   e, h
    call WRTPSG
    ld   a, 8
    ld   e, 13                 ; Volume Canale A
    call WRTPSG

    ; Flash ciclico dei colori dello sfondo (righe 0..15)
    ld   a, c
    and  3
    ld   e, a
    ld   d, 0
    ld   hl, GameOver_PaperColors
    add  hl, de
    ld   a, (hl)               ; Colore MSX ($F1, $F4, $F8, $FD)
    ld   hl, VRAM_PCT
    ld   bc, $1000
    call FILVRM

    ; Attendi VBlank a 50Hz
    halt

    pop  bc
    inc  c
    ld   a, c
    cp   50                    ; 50 passi completati?
    jr   c, .boot_descent_loop

    ; 6. Impatto dello schiacciamento (Crunch / Squash sound con flash)
    call GameOver_PlaySquashSound

    ; Pausa post-schiacciamento (~0.3s)
    ld   b, 15
.post_squash_pause:
    halt
    djnz .post_squash_pause

    ; 7. Stampa "GAME" a sinistra e "OVER" a destra del gambale a riga 6
    ld   hl, game_over_game_str
    ld   b, 6
    ld   c, 10
    ld   e, 4
    ld   d, $F1
    call VDP_PrintString

    ld   hl, game_over_over_str
    ld   b, 6
    ld   c, 18
    ld   e, 4
    ld   d, $F1
    call VDP_PrintString

    ; 8. Effetto luccichio arcobaleno (glistening) sulle lettere di "GAME OVER"
    ld   e, 120                ; 120 frame (~2.4s)
    ld   d, 0                  ; Contatore animazione colori
.glisten_frame:
    push de

    ; Per ciascuna delle 8 lettere (k = 0..7)
    ld   b, 0                  ; B = indice lettera
.letter_col_loop:
    push bc
    push de

    ; Leggi colonna per la lettera B
    ld   e, b
    ld   d, 0
    ld   hl, GameOver_TextCols
    add  hl, de
    ld   c, (hl)               ; C = Colonna

    ; Indice colore = (D_counter + B_letter) & 7
    pop  de                    ; Ripristina D = counter
    push de
    ld   a, d
    add  a, b
    and  7
    ld   l, a
    ld   h, 0
    ld   de, GameOver_RainbowColors
    add  hl, de
    ld   d, (hl)               ; D = Colore MSX

    call GameOver_SetCellColorR6

    pop  de
    pop  bc
    inc  b
    ld   a, b
    cp   8
    jr   c, .letter_col_loop

    halt

    ; Possibilità di uscire premendo ENTER (Row 7, Bit 7) o SPAZIO (Row 8, Bit 0)
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .glisten_skip
    ld   a, 8
    call SNSMAT
    bit  0, a
    jr   z, .glisten_skip

    pop  de
    inc  d
    dec  e
    jr   nz, .glisten_frame
    jr   .glisten_done

.glisten_skip:
    pop  de
.glisten_done:

    ; 9. Silenzia PSG e reset stato audio
    call Audio_Init

    ; 10. Disattiva flag Game Over
    xor  a
    ld   (game_over_active), a

    ; 11. Attendi rilascio tasti prima di tornare al titolo
.wait_go_keys_release:
    halt
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .wait_go_keys_release
    ld   a, 8
    call SNSMAT
    bit  0, a
    jr   z, .wait_go_keys_release

    jp   ShowTitleScreen

; --- Routine di supporto per Game Over ---

; Scrive 8 byte di colore nella riga 6 per la colonna C
GameOver_SetCellColorR6:
    push bc
    push de
    push hl
    ld   a, c
    rlca : rlca : rlca         ; * 8: a = (c & 31) << 3
    and  $F8
    ld   l, a
    ld   h, $26                ; PCT riga 6 base = $2600
    call VDP_SetWriteAddress
    ld   c, VDP_DATA
    ld   b, 8
.gcc_loop:
    out  (c), d
    djnz .gcc_loop
    pop  hl
    pop  de
    pop  bc
    ret

; Disegna il Piedistallo (Plinth 16x16) su VRAM PGT alle righe 14 e 15 (colonne 15 e 16)
GameOver_DrawPlinth:
    push hl
    push de
    push bc

    ld   hl, $0E78             ; Row 14, Col 15 PGT
    call VDP_SetWriteAddress
    ld   hl, Plinth_R14_C15
    call .w8_bytes

    ld   hl, $0E80             ; Row 14, Col 16 PGT
    call VDP_SetWriteAddress
    ld   hl, Plinth_R14_C16
    call .w8_bytes

    ld   hl, $0F78             ; Row 15, Col 15 PGT
    call VDP_SetWriteAddress
    ld   hl, Plinth_R15_C15
    call .w8_bytes

    ld   hl, $0F80             ; Row 15, Col 16 PGT
    call VDP_SetWriteAddress
    ld   hl, Plinth_R15_C16
    call .w8_bytes

    pop  bc
    pop  de
    pop  hl
    ret

.w8_bytes:
    ld   c, VDP_DATA
    ld   b, 8
.w8_lp:
    ld   a, (hl)
    out  (c), a
    inc  hl
    djnz .w8_lp
    ret

; Disegna le 16 scanline del Piede a partire da scanline B = curr_y
GameOver_DrawBoot:
    push bc
    push de
    push hl
    push ix

    ld   ix, Boot_Graphic
    ld   c, 16                 ; 16 scanline dello sprite Piede
.boot_scan_loop:
    ld   a, b                  ; A = scanline_y
    ld   d, (ix+0)             ; D = byte colonna 15
    ld   e, (ix+1)             ; E = byte colonna 16
    call GameOver_DrawBootLine
    inc  ix
    inc  ix
    inc  b                     ; scanline_y++
    dec  c
    jr   nz, .boot_scan_loop

    pop  ix
    pop  hl
    pop  de
    pop  bc
    ret

; Scrive i due byte di una riga del Piede a scanline A (D su Col 15, E su Col 16)
GameOver_DrawBootLine:
    push af
    push bc
    push de
    push hl

    ld   b, a                  ; B = scanline_y
    rrca : rrca : rrca
    and  $0F                   ; Row (0..15)
    ld   h, a

    ld   a, b
    and  7                     ; Scanline nella cella (0..7)
    add  a, 120                ; 15 * 8 = 120
    ld   l, a                  ; HL = Row * 256 + 120 + Scanline
    call VDP_SetWriteAddress
    ld   a, d
    out  (VDP_DATA), a         ; Col 15

    ld   a, l
    add  a, 8                  ; 16 * 8 + Scanline = 128 + Scanline
    ld   l, a
    call VDP_SetWriteAddress
    ld   a, e
    out  (VDP_DATA), a         ; Col 16

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

; Effetto sonoro d'impatto schiacciamento (Noise PSG su Canale A + Flash video)
GameOver_PlaySquashSound:
    ; Mixer: Abilita rumore su Canale A, disabilita tono (%10110110)
    ld   a, 7
    ld   e, %10110110
    call WRTPSG

    ; Periodo rumore: 22 (suono di impatto profondo)
    ld   a, 6
    ld   e, 22
    call WRTPSG

    ; Volume Canale A = 15 (massimo)
    ld   a, 8
    ld   e, 15
    call WRTPSG

    ; Flash a video per impatto visivo (Rosso/Bianco)
    ld   hl, VRAM_PCT
    ld   bc, $1000
    ld   a, $9F
    call FILVRM

    ; Mantieni impatto per 8 frame
    ld   b, 8
.squash_hold:
    halt
    djnz .squash_hold

    ; Ripristina sfondo nero ($F1)
    ld   hl, VRAM_PCT
    ld   bc, $1000
    ld   a, $F1
    call FILVRM

    ; Decadimento volume rumore
    ld   b, 12
.decay_loop:
    push bc
    ld   a, 8
    ld   e, b
    call WRTPSG
    halt
    pop  bc
    djnz .decay_loop

    ; Muta Canale A e ripristina mixer
    ld   a, 8
    ld   e, 0
    call WRTPSG
    ld   a, 7
    ld   e, %10111000
    call WRTPSG
    ret

; --- Tabelle Dati Grafici e Colori Game Over ---

game_over_game_str:
    db "GAME"

game_over_over_str:
    db "OVER"

GameOver_TextCols:
    db 10, 11, 12, 13, 18, 19, 20, 21

GameOver_RainbowColors:
    db $B1  ; Giallo brillante
    db $71  ; Ciano brillante
    db $31  ; Verde brillante
    db $D1  ; Magenta brillante
    db $91  ; Rosso brillante
    db $51  ; Blu chiaro
    db $F1  ; Bianco
    db $A1  ; Giallo scuro

GameOver_PaperColors:
    db $F1  ; Bianco su Nero
    db $F4  ; Bianco su Blu scuro
    db $F8  ; Bianco su Rosso medio
    db $FD  ; Bianco su Magenta

; Dati grafici del Piedistallo (Plinth, 16x16, decompresso per le 4 celle)
Plinth_R14_C15:
    db $FF, $72, $8A, $AA, $4A, $12, $22, $2A
Plinth_R14_C16:
    db $FF, $4E, $51, $55, $52, $48, $44, $54
Plinth_R15_C15:
    db $2A, $2A, $2A, $2A, $2A, $2A, $2A, $2A
Plinth_R15_C16:
    db $54, $54, $54, $54, $54, $54, $54, $54

; Dati grafici del Piede gigante (Monty Python boot, 16x16, 32 byte - da routine originale 47840)
Boot_Graphic:
    db $2A, $C0, $35, $40, $3F, $C0, $09, $00
    db $09, $00, $1F, $80, $10, $80, $10, $80
    db $11, $80, $22, $40, $20, $B8, $59, $24
    db $44, $42, $44, $02, $44, $02, $FF, $FF

;---------------------------------------------------------------------------
; TriggerVictory
; Schermata di Vittoria
;---------------------------------------------------------------------------
TriggerVictory:
    ; Silenzia PSG e interrompe la musica di sottofondo
    call Audio_Init

    call Score_CheckAndUpdateHighScore
    call VDP_ClearScreenBlack

    ; Bordo a nero
    xor  a
    ld   (title_mode_debounce), a
    call VDP_SetBorderColor

    ld   hl, victory_str_1
    ld   b, 6
    ld   c, 2
    ld   e, 28
    ld   d, $B1                ; Giallo brillante
    call VDP_PrintString

    ld   hl, victory_str_2
    ld   b, 8
    ld   c, 2
    ld   e, 28
    ld   d, $71                ; Cyan brillante
    call VDP_PrintString

    ld   hl, victory_str_3
    ld   b, 10
    ld   c, 2
    ld   e, 28
    ld   d, $31                ; Verde brillante
    call VDP_PrintString

    ; Attendi rilascio preventivo dei tasti ENTER (Row 7, Bit 7) e SPAZIO (Row 8, Bit 0)
.wait_init_rel:
    halt
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .wait_init_rel
    ld   a, 8
    call SNSMAT
    bit  0, a
    jr   z, .wait_init_rel

    ; Mostra la schermata e attendi pressione di un tasto o timeout (~10s a 50Hz)
    ld   bc, 500
.wait_victory:
    halt

    ; Controlla ENTER
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .victory_key_pressed

    ; Controlla SPAZIO
    ld   a, 8
    call SNSMAT
    bit  0, a
    jr   z, .victory_key_pressed

    dec  bc
    ld   a, b
    or   c
    jr   nz, .wait_victory
    jr   .victory_done

.victory_key_pressed:
    ; Attendi rilascio tasti prima di tornare al titolo
.wait_victory_rel:
    halt
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .wait_victory_rel
    ld   a, 8
    call SNSMAT
    bit  0, a
    jr   z, .wait_victory_rel

.victory_done:
    jp   ShowTitleScreen

;---------------------------------------------------------------------------
; CheckPortalTransition
; Controlla se Willy collide con il portale dopo aver raccolto tutti gli item
; Output: Carry Set se transizione attiva
;---------------------------------------------------------------------------
CheckPortalTransition:
    push bc
    push de
    push hl

    call CheckAllItemsCollected
    jr   nc, .no_portal

    ; PortalX in E, PortalY in D
    ld   a, (portal_col)
    add  a, a : add a, a : add a, a
    ld   e, a

    ld   a, (portal_row)
    add  a, a : add a, a : add a, a
    ld   d, a

    ld   bc, (PlayerPos)       ; C = WillyX, B = WillyY

    ; |WillyX - PortalX| < 12
    ld   a, e
    sub  c
    jr   nc, .x_diff
    neg
.x_diff:
    cp   12
    jr   nc, .no_portal

    ; |WillyY - PortalY| < 14
    ld   a, d
    sub  b
    jr   nc, .y_diff
    neg
.y_diff:
    cp   14
    jr   nc, .no_portal

    pop  hl
    pop  de
    pop  bc
    scf
    ret

.no_portal:
    pop  hl
    pop  de
    pop  bc
    or   a
    ret

;---------------------------------------------------------------------------
; TriggerPortalTransition
; Avanzamento alla stanza successiva
;---------------------------------------------------------------------------
TriggerPortalTransition:
    ; Arresta immediatamente musica e salto appena si tocca il portale
    call Audio_SilenceAll

    call Air_DepleteCountdown

    ; Arresta completamente ogni suono (incluso l'ultimo beep dell'aria su Canale C)
    call Audio_SilenceAll

    ld   a, (current_room)
    inc  a
    ld   b, a                  ; B = prossimo ID stanza

    ; Controlla se la stanza successiva supera il limite della modalità attiva
    ld   a, (selected_game_mode)
    cp   GAME_MODE_LOST_IN_THE_MINE
    jr   z, .chk_lost_max
    ld   a, NUM_ROOMS_CLASSIC
    jr   .chk_limit
.chk_lost_max:
    ld   a, NUM_ROOMS_LOST
.chk_limit:
    cp   b
    jr   z, .all_done
    jr   c, .all_done

    ld   a, b
    ld   (current_room), a
    call Mapper_SelectRoomBank

    ld   e, a
    ld   d, 0
    ld   hl, RoomsListTable
    add  hl, de
    add  hl, de
    ld   e, (hl)
    inc  hl
    ld   d, (hl)
    ld   (room_ptr), de

    xor  a
    ld   (transition_active), a
    ld   (velocity_y), a
    ld   (game_objective_completed), a
    ld   a, 1
    ld   (on_ground), a

    call VDP_ClearScreenBlack
    jp   LoadRoomAndRestart

.all_done:
    IF ENABLE_VICTORY_SCREEN != 0
    jp   TriggerVictory
    ELSE
    call Audio_SilenceAll
    xor  a
    ld   (current_room), a
    call Mapper_SelectRoomBank
    ld   de, (RoomsListTable)
    ld   (room_ptr), de
    xor  a
    ld   (transition_active), a
    ld   (velocity_y), a
    ld   (game_objective_completed), a
    ld   a, 1
    ld   (on_ground), a
    call VDP_ClearScreenBlack
    jp   LoadRoomAndRestart
    ENDIF

;---------------------------------------------------------------------------
; Air_DepleteCountdown
; Svuota l'aria residua convertendola in punteggio
;---------------------------------------------------------------------------
Air_DepleteCountdown:
    push af
    push bc
    push de
    push hl

.cd_loop:
    ld   a, (air_pixels)
    or   a
    jr   z, .cd_done

    dec  a
    ld   (air_pixels), a

    call Gfx_UpdateAirBar
    call Score_Add1Point

    ; Beep audio PSG
    call Audio_PlayCollectSound

    ; Breve pausa
    ld   b, 2
.pause:
    halt
    djnz .pause

    jr   .cd_loop

.cd_done:
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; ResetFullGameState
; Ripristina tutti i dati per una nuova partita
;---------------------------------------------------------------------------
ResetFullGameState:
    call VDP_ClearScreenBlack

    ld   a, INITIAL_LIVES
    ld   (willy_lives), a

    xor  a
    ld   (items_collected), a
    ld   (body_state), a
    ld   (w_warp_state), a
    ld   (w_key_prev), a
    ld   (enter_key_prev), a
    ld   (velocity_y), a
    ld   (jump_pressed), a
    ld   (coyote_timer), a
    ld   (jump_frame), a
    ld   (jump_dir), a
    ld   (transition_active), a
    ld   (willy_safety_timer), a
    ld   a, $FF
    ld   (digit_key_prev), a
    ld   a, 1
    ld   (q_prev), a
    ld   (a_prev), a
    ld   (on_ground), a
    ld   a, WILLY_WALK_SPEED
    ld   (player_speed), a
    ld   a, DEFAULT_AIR_SPEED_PRESET
    ld   (player_air_speed), a

    IF ENABLE_MUSIC != 0
    xor  a
    ld   (Audio_music_note_idx), a
    ld   a, 1
    ld   (Audio_music_frame_counter), a
    ENDIF

    call Score_ResetGameScore
    call ResetItemsTable
    call InitRoomEntryPositions

    xor  a
    ld   (current_room), a
    call Mapper_SelectRoomBank
    ld   hl, CentralCavernLayout
    ld   (room_ptr), hl
    ret
