;===========================================================================
; audio.asm - MSX PSG (AY-3-8910) Sound Driver for Manic Miner
; Channel A: Jump sound effects
; Channel B: Background music ("In the Hall of the Mountain King")
; Channel C: Item pickup sound effects
;===========================================================================

;---------------------------------------------------------------------------
; Audio_Init
; Inizializza il PSG AY-3-8910 per MSX1 e silenzia tutti i canali
;---------------------------------------------------------------------------
Audio_Init:
    push af
    push de

    ; Mixer (Reg 7): Canale A, B e C tono attivo, rumore disattivato ($B8 = %10111000)
    ld   a, 7
    ld   e, %10111000
    call WRTPSG

    pop  de
    pop  af
    call Audio_SilenceAll
    ret

;---------------------------------------------------------------------------
; Audio_SilenceAll
; Silenzia immediatamente tutti i canali del PSG (Volume A, B, C = 0)
; e azzera tutti gli stati/timer di salto, raccolta e musica.
; Preserva tutti i registri CPU.
;---------------------------------------------------------------------------
Audio_SilenceAll:
    push af
    push bc
    push de
    push hl

    ; Volume Canale A = 0 (Muto)
    ld   a, 8
    ld   e, 0
    call WRTPSG

    ; Volume Canale B = 0 (Muto)
    ld   a, 9
    ld   e, 0
    call WRTPSG

    ; Volume Canale C = 0 (Muto)
    ld   a, 10
    ld   e, 0
    call WRTPSG

    ld   a, 18
    ld   (Audio_jump_sound_note), a
    xor  a
    ld   (Audio_jump_sound_timer), a
    ld   (Audio_collect_sound_timer), a
    ld   (Audio_music_note_idx), a
    ld   a, 1
    ld   (Audio_music_frame_counter), a

    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

;---------------------------------------------------------------------------
; Audio_UpdateJumpSound
; Gestisce l'effetto sonoro del salto frame-by-frame sul Canale A del PSG
;---------------------------------------------------------------------------
Audio_UpdateJumpSound:
    push af
    push bc
    push de
    push hl

    ld   a, (Audio_jump_sound_note)
    cp   18
    jr   nc, .silence_jump

    ; HL = puntatore word frequenza PSG (2 byte per nota)
    ld   e, a
    ld   d, 0
    ld   hl, Audio_PSG_JumpFrequencies
    add  hl, de
    add  hl, de

    ld   e, (hl)               ; E = low byte periodo
    inc  hl
    ld   d, (hl)               ; D = high byte periodo

    ; Scrivi Periodo Canale A (Reg 0 e 1)
    ld   a, 0
    call WRTPSG

    ld   a, 1
    ld   e, d
    call WRTPSG

    ; Volume Canale A = 13 (Forte)
    ld   a, 8
    ld   e, 13
    call WRTPSG

    ; Avanza alla nota successiva
    ld   a, (Audio_jump_sound_note)
    inc  a
    ld   (Audio_jump_sound_note), a
    jr   .done

.silence_jump:
    ; Terminato: azzera volume Canale A
    ld   a, 8
    ld   e, 0
    call WRTPSG

.done:
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

; Periodi PSG per il salto
Audio_PSG_JumpFrequencies:
    dw 580, 520, 440, 380, 300, 240, 160, 100
    dw 160, 240, 300, 380, 440, 520, 580, 660, 740, 820

;---------------------------------------------------------------------------
; Audio_UpdateMusic
; Riproduce "In the Hall of the Mountain King" su Canale B del PSG
;---------------------------------------------------------------------------
    IF ENABLE_MUSIC != 0
Audio_UpdateMusic:
    push af
    push bc
    push de
    push hl

    IF MUTE_MUSIC_ON_JUMP != 0
    ld   a, (Audio_jump_sound_note)
    cp   18
    jr   c, .silence_music
    ENDIF

    ; Controllo divisore di frame
    IF MUSIC_FRAME_DIVIDER > 1
    ld   a, (Audio_music_frame_counter)
    dec  a
    ld   (Audio_music_frame_counter), a
    jr   nz, .play_current_frame
    ld   a, MUSIC_FRAME_DIVIDER
    ld   (Audio_music_frame_counter), a
    ENDIF

    ; Avanza l'indice del burst della melodia (64 note * 2 burst = 128 burst)
    ld   a, (Audio_music_note_idx)
    inc  a
    and  127
    ld   (Audio_music_note_idx), a

.play_current_frame:
    ld   a, (Audio_music_note_idx)
    ; Se bit 0 è 1, staccato: abbassa il volume
    bit  0, a
    jr   nz, .staccato_frame

    ; Primo frame della nota: carica periodo e imposta volume pieno
    rrca                       ; A = indice nota 0..63
    and  63
    ld   e, a
    ld   d, 0
    ld   hl, Audio_PSG_TuneNotes
    add  hl, de
    add  hl, de

    ld   e, (hl)               ; Periodo Low
    inc  hl
    ld   d, (hl)               ; Periodo High

    ; Reg 2: Periodo B Low
    ld   a, 2
    call WRTPSG

    ; Reg 3: Periodo B High
    ld   a, 3
    ld   e, d
    call WRTPSG

    ; Reg 9: Volume B = 10
    ld   a, 9
    ld   e, 10
    call WRTPSG
    jr   .done_music

.staccato_frame:
    ; Secondo frame: volume attenuato per staccato (volume 5)
    ld   a, 9
    ld   e, 5
    call WRTPSG
    jr   .done_music

.silence_music:
    ld   a, 9
    ld   e, 0
    call WRTPSG

.done_music:
    pop  hl
    pop  de
    pop  bc
    pop  af
    ret

; Tabella periodi PSG per le 64 note di "In the Hall of the Mountain King"
; B3=453, C#4=404, D4=381, E4=339, F#4=302, G4=285, B4=226
Audio_PSG_TuneNotes:
    ; Frase 1 (16 note)
    dw 453, 404, 381, 339, 302, 381, 302, 302
    dw 285, 339, 285, 285, 302, 381, 302, 302
    ; Frase 2 (16 note)
    dw 453, 404, 381, 339, 302, 381, 302, 302
    dw 285, 339, 285, 285, 302, 302, 302, 302
    ; Frase 3 (16 note)
    dw 453, 404, 381, 339, 302, 381, 302, 302
    dw 285, 339, 285, 285, 302, 381, 302, 302
    ; Frase 4 (16 note)
    dw 453, 404, 381, 339, 302, 381, 302, 226
    dw 302, 381, 453, 381, 302, 302, 302, 302
    ELSE
Audio_UpdateMusic:
    ret
    ENDIF

;---------------------------------------------------------------------------
; Audio_PlayCollectSound
; Emette un breve chirp sul Canale C del PSG quando viene raccolto un oggetto
;---------------------------------------------------------------------------
Audio_PlayCollectSound:
    push af
    push de
    ; Periodo Canale C: 150 (alta frequenza)
    ld   a, 4
    ld   e, 150
    call WRTPSG

    ld   a, 5
    ld   e, 0
    call WRTPSG

    ; Volume Canale C = 12
    ld   a, 10
    ld   e, 12
    call WRTPSG

    ld   a, 5                  ; Durata: 5 frame
    ld   (Audio_collect_sound_timer), a
    pop  de
    pop  af
    ret

;---------------------------------------------------------------------------
; Audio_UpdateCollectSound
; Gestisce lo spegnimento dell'effetto raccolta item
;---------------------------------------------------------------------------
Audio_UpdateCollectSound:
    ld   a, (Audio_collect_sound_timer)
    or   a
    ret  z
    dec  a
    ld   (Audio_collect_sound_timer), a
    ret  nz

    ; Timer scaduto: azzera Volume C
    push af
    push de
    ld   a, 10
    ld   e, 0
    call WRTPSG
    pop  de
    pop  af
    ret
