;===========================================================================
; game.asm - Main Game Loop, Screens, Life/Death, Transitions for MSX1
;===========================================================================

title_str_1:        db "   MANIC MINER      "
title_str_2:        db " THE MSX MINING ADVENTURE  "
title_str_sep:      db "----------------------------"
title_str_goal:     db "COLLECT ALL KEYS IN CAVERNS "
title_str_start:    db "> > PRESS ENTER TO START < <"
title_str_ctrl_hdr: db "         CONTROLS:          "
title_str_ctrl_1:   db " ARROWS: MOVE   SPACE: JUMP "
title_str_ctrl_2:   db "      ENTER: START GAME     "
title_str_credit:   db " 2026 8BIT SOFTWARE PROJECT "

game_over_str:      db "       G A M E   O V E R    "
play_again_str:     db "      CONTINUE? (Y/N)       "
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

    ld   hl, title_str_start
    ld   b, 12
    ld   c, 2
    ld   e, 28
    ld   d, $B1                ; Giallo MSX
    call VDP_PrintString

    ld   hl, title_str_sep
    ld   b, 14
    ld   c, 2
    ld   e, 28
    ld   d, $51
    call VDP_PrintString

    ld   hl, title_str_ctrl_hdr
    ld   b, 15
    ld   c, 2
    ld   e, 28
    ld   d, $F1                ; Bianco MSX
    call VDP_PrintString

    ld   hl, title_str_ctrl_1
    ld   b, 16
    ld   c, 2
    ld   e, 28
    ld   d, $B1
    call VDP_PrintString

    ld   hl, title_str_ctrl_2
    ld   b, 17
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
    ld   b, 12
    ld   c, 2
    ld   e, 28
    call VDP_PrintString
    pop  bc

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
; LoadRoomAndRestart
; Carica la stanza corrente e riavvia il loop
;---------------------------------------------------------------------------
LoadRoomAndRestart:
    ld   sp, STACK_POINTER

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
; Schermata di Game Over
;---------------------------------------------------------------------------
TriggerGameOver:
    call Score_CheckAndUpdateHighScore
    call VDP_ClearScreenBlack

    ld   hl, game_over_str
    ld   b, 10
    ld   c, 2
    ld   e, 28
    ld   d, $91                ; Rosso brillante
    call VDP_PrintString

    ld   b, 100
.go_pause:
    halt
    djnz .go_pause

    jp   ShowTitleScreen

;---------------------------------------------------------------------------
; TriggerVictory
; Schermata di Vittoria
;---------------------------------------------------------------------------
TriggerVictory:
    call Score_CheckAndUpdateHighScore
    call VDP_ClearScreenBlack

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

    ld   hl, play_again_str
    ld   b, 14
    ld   c, 2
    ld   e, 28
    ld   d, $F1                ; Bianco
    call VDP_PrintString

.wait_choice:
    halt
    ; Controlla Y: Row 5, Bit 6 = 0
    ld   a, 5
    call SNSMAT
    bit  6, a
    jr   z, .play_again

    ; Controlla N: Row 4, Bit 3 = 0
    ld   a, 4
    call SNSMAT
    bit  3, a
    jr   z, .quit_title

    ; Controlla ENTER: Row 7, Bit 7 = 0
    ld   a, 7
    call SNSMAT
    bit  7, a
    jr   z, .play_again

    jr   .wait_choice

.play_again:
    call ResetFullGameState
    jp   LoadRoomAndRestart

.quit_title:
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
    call Air_DepleteCountdown

    ld   a, (current_room)
    inc  a
    cp   NUM_ROOMS
    jr   nc, .all_done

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
