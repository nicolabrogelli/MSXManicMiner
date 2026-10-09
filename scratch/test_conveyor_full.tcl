set fp [open [file normalize "scratch/conveyor_full_output.txt"] w]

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
            # Central Cavern: Conveyor is at row 9, cols 8..27 (dir = left).
            
            # === TEST 1: Conveyor Drag Test (no keys pressed) ===
            puts $fp "=== TEST 1: Conveyor dragging Willy without input ==="
            debug write memory 0xC000 120
            debug write memory 0xC001 56
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0
            debug write memory 0xC010 0
            debug write memory 0xC011 0
            debug write memory 0xC014 0
            debug write memory 0xC017 0
            debug write memory 0xC02D 0
            log_state "T1 Start" $fp
            
            after realtime 0.2 {
                log_state "T1 After 0.2s" $fp
                
                # === TEST 2: Vertical Jump (Space only) ===
                puts $fp "\n=== TEST 2: Vertical Jump on Conveyor (Space only) ==="
                debug write memory 0xC000 120
                debug write memory 0xC001 56
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                debug write memory 0xC017 0
                debug write memory 0xC02D 0
                log_state "T2 Init" $fp
                
                keymatrixdown 8 1 ;# Space
                after realtime 0.04 {
                    log_state "T2 Frame 1 (jumped)" $fp
                    keymatrixup 8 1
                    after realtime 0.2 {
                        log_state "T2 Mid-air" $fp
                        after realtime 0.5 {
                            log_state "T2 Landed & Dragged" $fp
                            
                            # === TEST 3: Jump Right (Space + P) ===
                            puts $fp "\n=== TEST 3: Jump Right against Conveyor (Space + P) ==="
                            debug write memory 0xC000 120
                            debug write memory 0xC001 56
                            debug write memory 0xC00F 1
                            debug write memory 0xC00E 0
                            debug write memory 0xC010 0
                            debug write memory 0xC011 0
                            debug write memory 0xC014 0
                            debug write memory 0xC017 0
                            debug write memory 0xC02D 0
                            log_state "T3 Init" $fp
                            
                            keymatrixdown 4 32 ;# P (Right)
                            keymatrixdown 8 1  ;# Space
                            after realtime 0.04 {
                                log_state "T3 Frame 1 (jumped)" $fp
                                keymatrixup 8 1
                                keymatrixup 4 32
                                after realtime 0.2 {
                                    log_state "T3 Mid-air" $fp
                                    after realtime 0.5 {
                                        log_state "T3 Landed" $fp
                                        
                                        # === TEST 4: Jump Left (Space + O) ===
                                        puts $fp "\n=== TEST 4: Jump Left with Conveyor (Space + O) ==="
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
                                        
                                        keymatrixdown 4 16 ;# O (Left)
                                        keymatrixdown 8 1  ;# Space
                                        after realtime 0.04 {
                                            log_state "T4 Frame 1 (jumped)" $fp
                                            keymatrixup 8 1
                                            keymatrixup 4 16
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
                        }
                    }
                }
            }
        }
    }
}
