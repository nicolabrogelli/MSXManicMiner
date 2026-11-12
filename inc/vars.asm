;===========================================================================
; vars.asm - RAM Variables for Manic Miner MSX1
; Located at 0xC000 (RAM area)
;===========================================================================

    ORG $C000

; --- Posizioni Player ---
PlayerPos:              EQU $                   ; B = Y pixel (0..191), C = X pixel (0..255)
PlayerPosOld:           EQU PlayerPos + 2
bodyPos:                EQU PlayerPosOld + 2

; --- Stato Player ---
body_state:             EQU bodyPos + 2
direction:              EQU body_state + 1      ; 1 = Sinistra, 2 = Destra
flags:                  EQU direction + 1
collision_active:       EQU flags + 1
items_collected:        EQU collision_active + 1
sprite_shift:           EQU items_collected + 1
room_border_color:      EQU sprite_shift + 1
willy_lives:            EQU room_border_color + 1

; --- Fisica e Salto ---
velocity_y:             EQU willy_lives + 1
on_ground:              EQU velocity_y + 1
jump_pressed:           EQU on_ground + 1
jump_prev:              EQU jump_pressed + 1
coyote_timer:           EQU jump_prev + 1
jump_start_y:           EQU coyote_timer + 1
jump_dir:               EQU jump_start_y + 1
jump_frame:             EQU jump_dir + 1
jump_apex_pause_timer:  EQU jump_frame + 1
current_input_dir:      EQU jump_apex_pause_timer + 1
q_prev:                 EQU current_input_dir + 1
a_prev:                 EQU q_prev + 1
w_warp_state:           EQU a_prev + 1
w_warp_d1:              EQU w_warp_state + 1
w_warp_d2:              EQU w_warp_d1 + 1
w_key_prev:             EQU w_warp_d2 + 1
enter_key_prev:         EQU w_key_prev + 1
digit_key_prev:         EQU enter_key_prev + 1
room_jump_strength:     EQU digit_key_prev + 1
room_gravity_preset:    EQU room_jump_strength + 1
room_apex_pause:        EQU room_gravity_preset + 1

; --- Contatori e Sincronizzazione ---
counter:                EQU room_apex_pause + 1 ; 2 byte
last_music_counter_low: EQU counter + 2
last_frame_counter:     EQU last_music_counter_low + 1 ; 2 byte

; --- Gestione Stanze ---
current_room:           EQU last_frame_counter + 2
conveyor_dir:           EQU current_room + 1
conveyor_len:           EQU conveyor_dir + 1
conveyor_row:           EQU conveyor_len + 1
conveyor_col:           EQU conveyor_row + 1
conveyor_caught:        EQU conveyor_col + 1
ramp_dir:               EQU conveyor_caught + 1
ramp_len:               EQU ramp_dir + 1
ramp_row:               EQU ramp_len + 1
ramp_col:               EQU ramp_row + 1
num_room_items:         EQU ramp_col + 1
room_ptr:               EQU num_room_items + 1  ; 2 byte: puntatore ai dati della stanza
enemy_update_rate:      EQU room_ptr + 2
enemy_update_timer:     EQU enemy_update_rate + 1
player_speed:           EQU enemy_update_timer + 1
player_air_speed:       EQU player_speed + 1
transition_active:      EQU player_air_speed + 1
ramp_entry_guard:       EQU transition_active + 1
ramp_entry_guard_x:     EQU ramp_entry_guard + 1
ramp_entry_guard_dir:   EQU ramp_entry_guard_x + 1
room_change_grounded:   EQU ramp_entry_guard_dir + 1
player_drawn_pos:       EQU room_change_grounded + 1 ; 2 byte
player_old_dir:         EQU player_drawn_pos + 2
player_old_body:        EQU player_old_dir + 1
enemy_was_updated:      EQU player_old_body + 1
room_has_v_guardians:   EQU enemy_was_updated + 1
willy_safety_timer:     EQU room_has_v_guardians + 1
willy_needs_redraw:     EQU willy_safety_timer + 1
willy_on_ramp:          EQU willy_needs_redraw + 1
kong_switch_left:       EQU willy_on_ramp + 1
kong_switch_right:      EQU kong_switch_left + 1
lost04_switch:          EQU kong_switch_right + 1
game_over_active:       EQU lost04_switch + 1

; --- Modalità di Gioco ---
selected_game_mode:     EQU game_over_active + 1 ; 0 = Lost, 1 = Manic, 2 = Manic B/N
title_mode_debounce:    EQU selected_game_mode + 1

; --- Crumbling Floor (Pavimenti Sgretolabili) ---
crumbling_active_count: EQU title_mode_debounce + 1
crumbling_anim_timer:   EQU crumbling_active_count + 1
room_bg_color:          EQU crumbling_anim_timer + 1 ; Colore MSX di Tile 0 (Ink $F, Paper stanza)

; --- Punteggio e Obiettivi ---
player_score:           EQU room_bg_color + 1        ; 3 byte BCD
high_score:             EQU player_score + 3         ; 3 byte BCD
game_objective_completed: EQU high_score + 3
portal_anim_timer:      EQU game_objective_completed + 1
portal_anim_frame:      EQU portal_anim_timer + 1
portal_static_color:    EQU portal_anim_frame + 1
portal_row:             EQU portal_static_color + 1
portal_col:             EQU portal_row + 1
game_over_distance:     EQU portal_col + 1

; --- Audio PSG ---
Audio_jump_sound_note:  EQU game_over_distance + 1
Audio_jump_sound_timer: EQU Audio_jump_sound_note + 1
Audio_music_note_idx:   EQU Audio_jump_sound_timer + 1
Audio_music_frame_counter: EQU Audio_music_note_idx + 1
Audio_collect_sound_timer: EQU Audio_music_frame_counter + 1

; --- Barra dell'Aria ---
air_pixels:             EQU Audio_collect_sound_timer + 1
air_timer:              EQU air_pixels + 1
air_deplete_rate:       EQU air_timer + 1

; --- Variabili Temporanee Collisione ---
willy_head_ptr:         EQU air_deplete_rate + 1 ; 2 byte
willy_body_ptr:         EQU willy_head_ptr + 2   ; 2 byte
guard_sprite_ptr:       EQU willy_body_ptr + 2   ; 2 byte
collision_delta_x:      EQU guard_sprite_ptr + 2
collision_delta_y:      EQU collision_delta_x + 1
row_enemy_cur:          EQU collision_delta_y + 1
row_willy_cur:          EQU row_enemy_cur + 1
overlap_num_lines:      EQU row_willy_cur + 1

; --- Hook e Mapper ---
OldHook:                EQU overlap_num_lines + 1 ; 5 byte
current_bank_page2:     EQU OldHook + 5

; --- Buffer e Griglie in RAM ---
current_room_items:     EQU current_bank_page2 + 1 ; 80 byte
room_entry_positions:   EQU current_room_items + 80 ; (TOTAL_ROOMS * 2) = 40 byte
ActiveEnemies:          EQU room_entry_positions + 40 ; 8 nemici * 11 byte = 88 byte
unpacked_layout:        EQU ActiveEnemies + 88    ; 512 byte (16x32)
items_grid:             EQU unpacked_layout + 512 ; 512 byte
room_cell_colors:       EQU items_grid + 512      ; 512 byte
crumbling_grid:         EQU room_cell_colors + 512 ; 512 byte
item_collected_room:    EQU crumbling_grid + 512  ; 8 byte (flag per item 0..7 della stanza)
status_line_buffer:     EQU item_collected_room + 8 ; 32 byte (buffer riga punteggio/vite)
room_tile_table:        EQU status_line_buffer + 32 ; 16 byte (8 word: puntatori bitmap tile 0..7)
cell_temp_buffer:       EQU room_tile_table + 16    ; 8 byte (buffer per cella sfondo 8x8)
draw_temp_buf0:         EQU cell_temp_buffer + 8    ; 8 byte (buffer colonna sinistra disegno fast)
draw_temp_buf1:         EQU draw_temp_buf0 + 8      ; 8 byte (buffer colonna centro disegno fast)
draw_temp_buf2:         EQU draw_temp_buf1 + 8      ; 8 byte (buffer colonna destra disegno fast 16x16)
draw_shift_counter:     EQU draw_temp_buf2 + 8      ; 1 byte (contatore loop shift fast 16x16)
conveyor_tile_ram:      EQU draw_shift_counter + 1  ; 8 byte (buffer RAM bitmap tile Conveyor animato)

; Calcolo dimensione totale variabili da azzerare all'avvio
RAM_VARS_END:           EQU conveyor_tile_ram + 8
RAM_VARS_SIZE:          EQU RAM_VARS_END - $C000

; Stack Pointer sicuro al di sotto dell'area di lavoro BIOS ($F380)
STACK_POINTER:          EQU $F300

