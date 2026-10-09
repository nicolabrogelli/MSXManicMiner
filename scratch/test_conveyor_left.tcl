set fp [open [file normalize "scratch/conveyor_left_output.txt"] w]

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
            debug write memory 0xC000 120
            debug write memory 0xC001 56
            debug write memory 0xC00F 1
            debug write memory 0xC00E 0
            debug write memory 0xC010 0
            debug write memory 0xC011 0
            debug write memory 0xC014 0
            debug write memory 0xC017 0
            debug write memory 0xC02D 0
            log_state "T4 Init" $fp
            
            # Press Left Arrow + Space: Row 8, Bit 4 (Left=16) + Bit 0 (Space=1) = 17
            keymatrixdown 8 17
            after realtime 0.04 {
                log_state "T4 Frame 1 (jumped)" $fp
                keymatrixup 8 17
                after realtime 0.2 {
                    log_state "T4 Mid-air" $fp
                    after realtime 0.5 {
                        log_state "T4 Landed" $fp
                        close $fp
                        exit
                    }
                }
            }
        }
    }
}
