set fp [open [file normalize "scratch/standing_on_crumble_output.txt"] w]

proc log_state {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jd [debug read memory 0xC014]
    set jp [debug read memory 0xC010]
    set jprev [debug read memory 0xC011]
    puts $fp [format "%-20s: X=%3d Y=%3d on_ground=%d vy=%3d jd=%d jp=%d jprev=%d" $msg $px $py $og $vy $jd $jp $jprev]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            
            # Put Crumbling floor at Row 15, Col 2 (where Willy is: X=16, Y=104)
            # unpacked_layout starts at 0xC143
            debug write memory [expr {0xC143 + 15 * 32 + 2}] 2
            
            # Position Willy at X=16, Y=104
            debug write memory 0xC000 16
            debug write memory 0xC001 104
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0  ;# vy = 0
            debug write memory 0xC010 0  ;# jp = 0
            debug write memory 0xC011 0  ;# jprev = 0
            debug write memory 0xC014 0  ;# jd = 0
            
            puts $fp "=== TEST: Willy standing ON crumbling tile, jumps ==="
            log_state "Init" $fp
            
            # Wait 0.1s while standing on crumbling tile
            after realtime 0.1 {
                log_state "Standing" $fp
                
                # Now press Jump + Right
                keymatrixdown 4 32 ;# P
                keymatrixdown 8 1  ;# Space
                
                after realtime 0.04 {
                    log_state "Frame 1" $fp
                    after realtime 0.04 {
                        log_state "Frame 2" $fp
                        after realtime 0.04 {
                            log_state "Frame 3" $fp
                            after realtime 0.04 {
                                log_state "Frame 4" $fp
                                after realtime 0.2 {
                                    log_state "Mid-jump" $fp
                                    keymatrixup 8 1
                                    keymatrixup 4 32
                                    after realtime 0.3 {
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
