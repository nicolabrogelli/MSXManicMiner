;===========================================================================
; player.asm - Player (Willy) Movement, Physics Hook & Rendering for MSX1
;===========================================================================

; -------------------------------------------------------------------
; MovePlayer
; Gestisce il movimento orizzontale di Willy
; Input: D = stato controlli (bit 0 = Sinistra, bit 1 = Destra)
; -------------------------------------------------------------------
MovePlayer:
    ld   a, (on_ground)
    or   a
    jr   nz, .on_ground_check

    xor  a
    ld   (conveyor_caught), a

    ld   a, (jump_dir)
    or   a
    ret  z

    ld   ix, flags
    res  0, (ix)

    ld   bc, (PlayerPos)
    cp   1
    jp   z, movePlayer_left
    cp   2
    jp   z, movePlayer_right
    ret

.on_ground_check:
    call CheckWillyOnConveyor
    jr   c, .on_conveyor_ground

    xor  a
    ld   (conveyor_caught), a

    ld   ix, flags
    bit  0, (ix)
    ret  z

    res  0, (ix)
    ld   bc, (PlayerPos)

.ground_input:
    bit  1, d
    jp   nz, movePlayer_right

    bit  0, d
    ret  z
    jp   movePlayer_left

.on_conveyor_ground:
    ; Se jump_pressed è attivo e non c'è input direzionale (bit 0 = 0 e bit 1 = 0 in D),
    ; Willy inizia un salto verticale verso l'alto: non muovere orizzontalmente!
    ld   a, (jump_pressed)
    or   a
    jr   z, .conv_check_dir
    ld   a, d
    and  3                     ; bit 0 = Sinistra, bit 1 = Destra
    ret  z                     ; Nessun tasto direzionale: salto verticale, resta fermo!

.conv_check_dir:
    ld   a, (conveyor_dir)
    or   a
    jr   nz, .conv_right

    ; Conveyor a sinistra
    ld   a, (conveyor_caught)
    or   a
    jr   nz, .force_conveyor_left

    bit  1, d
    jr   z, .force_conveyor_left
    ld   bc, (PlayerPos)
    jp   movePlayer_right

.force_conveyor_left:
    ld   a, 1
    ld   (conveyor_caught), a
    ld   a, 1
    ld   (direction), a
    ld   ix, flags
    set  0, (ix)
    ld   bc, (PlayerPos)
    jp   movePlayer_left

.conv_right:
    ; Conveyor a destra
    ld   a, (conveyor_caught)
    or   a
    jr   nz, .force_conveyor_right

    bit  0, d
    jr   z, .force_conveyor_right
    ld   bc, (PlayerPos)
    jp   movePlayer_left

.force_conveyor_right:
    ld   a, 1
    ld   (conveyor_caught), a
    ld   a, 2
    ld   (direction), a
    ld   ix, flags
    set  0, (ix)
    ld   bc, (PlayerPos)
    jp   movePlayer_right

movePlayer_left:
    ld   a, 1
    ld   (direction), a

    ld   a, (body_state)
    inc  a
    cp   3
    jr   c, .anim_ok_left
    xor  a
.anim_ok_left:
    ld   (body_state), a

.do_move_left:
    ld   a, (on_ground)
    or   a
    jr   nz, .use_ground_speed_left
    ld   a, (player_air_speed)
    or   a
    jr   nz, .use_preset_air_left
    ld   a, DEFAULT_AIR_SPEED_PRESET
.use_preset_air_left:
    ld   e, a
    jr   .speed_ready_left
.use_ground_speed_left:
    ld   a, (player_speed)
    ld   e, a
.speed_ready_left:

.move_loop_left:
    ld   a, c
    cp   PLAYER_MIN_X
    jr   z, .hit_wall_left
    jr   c, .hit_wall_left

    dec  c
    call CheckWillyWallCollision
    jr   c, .hit_wall_revert_left

    dec  e
    jr   nz, .move_loop_left
    jr   .done_left

.hit_wall_revert_left:
    inc  c
.hit_wall_left:
    ld   a, (on_ground)
    or   a
    jr   nz, .done_left
    xor  a
    ld   (jump_dir), a

.done_left:
    ld   (PlayerPos), bc
    ret

movePlayer_right:
    ld   a, 2
    ld   (direction), a

    ld   a, (body_state)
    inc  a
    cp   3
    jr   c, .anim_ok_right
    xor  a
.anim_ok_right:
    ld   (body_state), a

.do_move_right:
    ld   a, (on_ground)
    or   a
    jr   nz, .use_ground_speed_right
    ld   a, (player_air_speed)
    or   a
    jr   nz, .use_preset_air_right
    ld   a, DEFAULT_AIR_SPEED_PRESET
.use_preset_air_right:
    ld   e, a
    jr   .speed_ready_right
.use_ground_speed_right:
    ld   a, (player_speed)
    ld   e, a
.speed_ready_right:

.move_loop_right:
    ld   a, c
    cp   PLAYER_MAX_X
    jr   z, .hit_wall_right
    jr   nc, .hit_wall_right

    inc  c
    push bc
    ld   a, c
    add  a, 7
    ld   c, a
    call CheckWillyWallCollision
    pop  bc
    jr   c, .hit_wall_revert_right

    dec  e
    jr   nz, .move_loop_right
    jr   .done_right

.hit_wall_revert_right:
    dec  c
.hit_wall_right:
    ld   a, (on_ground)
    or   a
    jr   nz, .done_right
    xor  a
    ld   (jump_dir), a

.done_right:
    ld   (PlayerPos), bc
    ret

; -------------------------------------------------------------------
; LoadPositionPlayeinRoom
; Inizializza la posizione e l'aspetto di Willy leggendo da room_ptr
; -------------------------------------------------------------------
LoadPositionPlayeinRoom:
    ld   hl, (room_ptr)
    ld   de, OFFSET_POS_WILLY
    add  hl, de

    ; Byte 0: Y * 2
    ld   a, (hl)
    srl  a
    ld   d, a                  ; D = PlayerY

    ; Byte 1: Anim frame
    inc  hl
    ld   a, (hl)
    and  3
    cp   3
    jr   c, .valid_anim
    xor  a
.valid_anim:
    ld   (body_state), a
    ld   (player_old_body), a

    ; Byte 2: Direction (0 = right, 1 = left in formato MM)
    inc  hl
    ld   a, (hl)
    and  1
    jr   z, .facing_right
    ld   a, 1
    jr   .set_dir
.facing_right:
    ld   a, 2
.set_dir:
    ld   (direction), a
    ld   (player_old_dir), a

    ; Byte 4-5: AttrAddr
    inc  hl
    inc  hl
    ld   c, (hl)
    inc  hl
    ld   a, (hl)

    ld   h, a
    ld   l, c
    ld   bc, -23552
    add  hl, bc
    
    ld   a, l
    and  31
    add  a, a : add a, a : add a, a ; Col * 8 = Pixel X
    ld   c, a
    ld   b, d

    ld   (PlayerPos), bc
    ld   (PlayerPosOld), bc

    xor  a
    ld   (sprite_shift), a
    ld   (collision_active), a
    ld   (willy_needs_redraw), a
    ld   (current_input_dir), a
    ld   (conveyor_caught), a
    ld   (velocity_y), a
    ld   (jump_pressed), a
    ld   (jump_frame), a
    ld   (jump_dir), a
    ld   (coyote_timer), a
    ld   (ramp_entry_guard), a
    ld   a, 1
    ld   (on_ground), a
    ld   a, WILLY_WALK_SPEED
    ld   (player_speed), a
    ld   a, $FF
    ld   (player_drawn_pos), a
    ld   (player_drawn_pos+1), a
    ret

; -------------------------------------------------------------------
; InitRoomEntryPositions
; -------------------------------------------------------------------
InitRoomEntryPositions:
    ld   hl, RoomsListTable
    ld   de, room_entry_positions
    ld   b, NUM_ROOMS
    xor  a                     ; A = room ID (0..NUM_ROOMS-1)
.entry_loop:
    push af
    push bc
    push de
    call Mapper_SelectRoomBankA

    ld   e, (hl)
    inc  hl
    ld   d, (hl)
    inc  hl
    push hl

    ld   hl, OFFSET_POS_WILLY
    add  hl, de
    
    ld   a, (hl)
    srl  a
    push af
    
    inc  hl : inc hl : inc hl : inc hl
    ld   c, (hl)
    inc  hl
    ld   a, (hl)
    
    ld   h, a
    ld   l, c
    ld   bc, -23552
    add  hl, bc
    ld   a, l
    and  31
    add  a, a : add a, a : add a, a
    ld   c, a
    pop  af
    ld   b, a

    pop  hl
    pop  de
    ld   a, c
    ld   (de), a
    inc  de
    ld   a, b
    ld   (de), a
    inc  de

    pop  bc
    pop  af
    inc  a
    djnz .entry_loop

    call Mapper_SelectRoomBank
    ret

; -------------------------------------------------------------------
; Gfx_PrintPlayer
; Disegna lo sprite di Willy (8x16 = testa 8x8 + corpo 8x8) a video
; -------------------------------------------------------------------
Gfx_PrintPlayer:
    push ix
    push de
    push hl
    push bc

    ; 1. Testa
    ld   a, (direction)
    cp   1
    jr   nz, .right_head

    ld   ix, Willy + (4 * 8)   ; HEAD_GRAPH_LEFT
    jr   .draw_head

.right_head:
    ld   ix, Willy + (0 * 8)   ; HEAD_GRAPH_RIGHT

.draw_head:
    ld   bc, (PlayerPos)
    call Gfx_DrawPixelSprite8x8

    ; 2. Corpo
    ld   a, (direction)
    cp   1
    jr   nz, .right_body

    ; Corpo a sinistra (tile 5, 6, 7)
    ld   a, (body_state)
    add  a, 5
    add  a, a : add a, a : add a, a ; *8
    ld   e, a
    ld   d, 0
    ld   ix, Willy
    add  ix, de
    jr   .draw_body

.right_body:
    ; Corpo a destra (tile 1, 2, 3)
    ld   a, (body_state)
    add  a, 1
    add  a, a : add a, a : add a, a ; *8
    ld   e, a
    ld   d, 0
    ld   ix, Willy
    add  ix, de

.draw_body:
    ld   bc, (PlayerPos)
    ld   a, b
    add  a, 8
    ld   b, a                  ; PlayerY + 8
    call Gfx_DrawPixelSprite8x8

    pop  bc
    pop  hl
    pop  de
    pop  ix
    ret

; -------------------------------------------------------------------
; -------------------------------------------------------------------
; Gfx_ErasePlayer
; Cancella Willy dalla vecchia posizione a video (se mosso o cambiato)
; -------------------------------------------------------------------
Gfx_ErasePlayer:
    push bc
    push de
    push hl

    ld   a, (player_drawn_pos+1)
    cp   $FF
    jr   z, .erase_p_done

    ; Se in fase di invulnerabilità lampeggiante invisibile, cancella sempre
    ld   a, (willy_safety_timer)
    or   a
    jr   z, .check_p_moved
    ld   a, (counter)
    and  4
    jr   z, .do_erase_p

.check_p_moved:
    ; Controlla se si è mosso o cambiato stato
    ld   bc, (PlayerPos)
    ld   de, (player_drawn_pos)
    ld   a, b
    cp   d
    jr   nz, .do_erase_p
    ld   a, c
    cp   e
    jr   nz, .do_erase_p

    ld   a, (direction)
    ld   hl, player_old_dir
    cp   (hl)
    jr   nz, .do_erase_p

    ld   a, (body_state)
    ld   hl, player_old_body
    cp   (hl)
    jr   nz, .do_erase_p
    jr   .erase_p_done

.do_erase_p:
    ld   bc, (player_drawn_pos)
    call Gfx_ErasePixelSprite8x8   ; Cancella testa
    ld   bc, (player_drawn_pos)
    ld   a, b
    add  a, 8
    ld   b, a
    call Gfx_ErasePixelSprite8x8   ; Cancella corpo

.erase_p_done:
    pop  hl
    pop  de
    pop  bc
    ret

; -------------------------------------------------------------------
; Gfx_DrawPlayer
; Disegna Willy nella sua nuova posizione
; -------------------------------------------------------------------
Gfx_DrawPlayer:
    push bc
    push de
    push hl

    ; Invulnerabilità lampeggiante
    ld   a, (willy_safety_timer)
    or   a
    jr   z, .target_visible_draw

    ld   a, (counter)
    and  4
    jr   nz, .target_visible_draw

    ; Fase off: invisibile
    ld   a, $FF
    ld   (player_drawn_pos+1), a
    pop  hl
    pop  de
    pop  bc
    ret

.target_visible_draw:
    call Gfx_PrintPlayer

    ld   bc, (PlayerPos)
    ld   (player_drawn_pos), bc

    ld   a, (direction)
    ld   (player_old_dir), a
    ld   a, (body_state)
    ld   (player_old_body), a
    xor  a
    ld   (willy_needs_redraw), a

    pop  hl
    pop  de
    pop  bc
    ret

; -------------------------------------------------------------------
; Gfx_UpdatePlayer
; -------------------------------------------------------------------
Gfx_UpdatePlayer:
    call Gfx_ErasePlayer
    call Gfx_DrawPlayer
    ret
