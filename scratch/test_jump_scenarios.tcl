set fp [open [file normalize "scratch/jump_scenarios_output.txt"] w]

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
            
            # --- SCENARIO A: Willy at X=32, Y=104 touching WALL (type 3) at Row 14, Col 5 (X=40..47) ---
            # Set unpacked_layout at Row 14, Col 5 = 3 (Wall)
            debug write memory [expr {0xC143 + 14 * 32 + 5}] 3
            
            # Reset Willy
            debug write memory 0xC000 32
            debug write memory 0xC001 104
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0  ;# vy = 0
            debug write memory 0xC010 0  ;# jp = 0
            debug write memory 0xC011 0  ;# jprev = 0
            debug write memory 0xC014 0  ;# jd = 0
            
            puts $fp "=== SCENARIO A: Jump + Right while touching WALL ==="
            log_state "A Init" $fp
            
            # Press Space + P
            keymatrixdown 4 32 ;# P
            keymatrixdown 8 1  ;# Space
            
            after realtime 0.04 {
                log_state "A Frame 1" $fp
                after realtime 0.04 {
                    log_state "A Frame 2" $fp
                    after realtime 0.04 {
                        log_state "A Frame 3" $fp
                        after realtime 0.04 {
                            log_state "A Frame 4" $fp
                            after realtime 0.04 {
                                log_state "A Frame 5" $fp
                                after realtime 0.2 {
                                    log_state "A Mid-jump" $fp
                                    keymatrixup 8 1
                                    keymatrixup 4 32
                                    after realtime 0.3 {
                                        log_state "A Landed" $fp
                                        
                                        # --- SCENARIO B: Willy at X=112, Y=104 touching CRUMBLING (type 2) at Row 14, Col 15 (X=120..127) ---
                                        debug write memory [expr {0xC143 + 14 * 32 + 15}] 2
                                        debug write memory 0xC000 112
                                        debug write memory 0xC001 104
                                        debug write memory 0xC007 2
                                        debug write memory 0xC00F 1
                                        debug write memory 0xC00E 0
                                        debug write memory 0xC010 0
                                        debug write memory 0xC011 0
                                        debug write memory 0xC014 0
                                        
                                        puts $fp "\n=== SCENARIO B: Jump + Right while touching CRUMBLING ==="
                                        log_state "B Init" $fp
                                        
                                        # Release keys first
                                        keymatrixup 8 1
                                        keymatrixup 4 32
                                        
                                        after realtime 0.1 {
                                            keymatrixdown 4 32 ;# P
                                            keymatrixdown 8 1  ;# Space
                                            
                                            after realtime 0.04 {
                                                log_state "B Frame 1" $fp
                                                after realtime 0.04 {
                                                    log_state "B Frame 2" $fp
                                                    after realtime 0.04 {
                                                        log_state "B Frame 3" $fp
                                                        after realtime 0.04 {
                                                            log_state "B Frame 4" $fp
                                                            after realtime 0.04 {
                                                                log_state "B Frame 5" $fp
                                                                after realtime 0.2 {
                                                                    log_state "B Mid-jump" $fp
                                                                    keymatrixup 8 1
                                                                    keymatrixup 4 32
                                                                    after realtime 0.3 {
                                                                        log_state "B Landed" $fp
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
                            }
                        }
                    }
                }
            }
        }
    }
}
