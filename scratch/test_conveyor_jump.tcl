set fp [open [file normalize "scratch/conveyor_jump_output.txt"] w]

proc log_state {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jd [debug read memory 0xC014]
    set jp [debug read memory 0xC010]
    set cid [debug read memory 0xC017]
    set cc [debug read memory 0xC02D]
    puts $fp [format "%-25s: X=%3d Y=%3d on_ground=%d vy=%3d jd=%d jp=%d cid=%d cc=%d" $msg $px $py $og $vy $jd $jp $cid $cc]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Central Cavern: Conveyor is at row 9, cols 8..27 (X=64..223).
            # Willy's feet at row 9 -> Y = 9*8 - 16 = 56.
            # Place Willy at X=120, Y=56 on the conveyor!
            debug write memory 0xC000 120
            debug write memory 0xC001 56
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0  ;# vy = 0
            debug write memory 0xC010 0  ;# jp = 0
            debug write memory 0xC011 0  ;# jprev = 0
            debug write memory 0xC014 0  ;# jd = 0
            debug write memory 0xC017 0  ;# cid = 0
            debug write memory 0xC02D 0  ;# cc = 0
            
            puts $fp "=== TEST: Willy on Conveyor, pressing ONLY Space (Jump) ==="
            log_state "Init on conveyor" $fp
            
            # Press Space ONLY (Row 8, bit 0)
            keymatrixdown 8 1  ;# Space
            
            after realtime 0.04 {
                log_state "Frame 1 (Space down)" $fp
                after realtime 0.04 {
                    log_state "Frame 2" $fp
                    after realtime 0.04 {
                        log_state "Frame 3" $fp
                        after realtime 0.04 {
                            log_state "Frame 4" $fp
                            after realtime 0.04 {
                                log_state "Frame 5" $fp
                                keymatrixup 8 1
                                after realtime 0.2 {
                                    log_state "Mid-jump" $fp
                                    after realtime 0.4 {
                                        log_state "Landed" $fp
                                        close $fp
                                        exit
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
