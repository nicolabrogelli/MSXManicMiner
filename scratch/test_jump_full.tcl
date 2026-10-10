set fp [open [file normalize "scratch/jump_full_output.txt"] w]

proc log_state {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jf [debug read memory 0xC015]
    set jd [debug read memory 0xC014]
    puts $fp [format "%-25s: X=%3d Y=%3d on_ground=%d vy=%3d jf=%2d jd=%d" $msg $px $py $og $vy $jf $jd]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            
            # Freeze enemies so they don't interfere
            # Set enemy slots inactive or freeze
            for {set i 0} {$i < 8} {incr i} {
                debug write memory [expr {0xC0EB + $i * 11}] 0
            }
            
            # ========================================================
            # TEST 1: VERTICAL JUMP
            # Willy at X=16, Y=104 (bottom floor), on_ground=1
            # ========================================================
            puts $fp "=== TEST 1: VERTICAL JUMP ==="
            debug write memory 0xC000 16
            debug write memory 0xC001 104
            debug write memory 0xC007 2
            debug write memory 0xC00F 1
            debug write memory 0xC00E 0
            debug write memory 0xC010 0
            debug write memory 0xC011 0
            debug write memory 0xC014 0
            debug write memory 0xC015 0
            
            log_state "VJump Init" $fp
            
            # Press Space
            keymatrixdown 8 1
            after realtime 0.08 {
                keymatrixup 8 1
            }
            
            # Wait 1.5 seconds (approx 25 game frames at 16.6 FPS, jump should be fully complete)
            after realtime 1.5 {
                log_state "VJump Finished" $fp
                
                # Check: Y must be 104, X must be 16, on_ground must be 1
                set px [debug read memory 0xC000]
                set py [debug read memory 0xC001]
                set og [debug read memory 0xC00F]
                if {$py == 104 && $px == 16 && $og == 1} {
                    puts $fp "PASS: Vertical jump landed perfectly at start position (X=16, Y=104, on_ground=1)"
                } else {
                    puts $fp "FAIL: Vertical jump end state (X=$px, Y=$py, on_ground=$og)"
                }
                
                # ========================================================
                # TEST 2: DIRECTIONAL JUMP RIGHT (ROW 13 PLATFORM AT COL 6..11)
                # Willy at X=48, Y=88 on continuous flat platform with clear headroom
                # ========================================================
                puts $fp "\n=== TEST 2: DIRECTIONAL JUMP RIGHT ==="
                debug write memory 0xC000 48
                debug write memory 0xC001 88
                debug write memory 0xC007 2
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                debug write memory 0xC015 0
                
                log_state "DJump Init" $fp
                
                # Press Right ('P') and Space
                keymatrixdown 4 32
                keymatrixdown 8 1
                after realtime 0.08 {
                    keymatrixup 8 1
                    keymatrixup 4 32
                }
                
                # Wait 1.5 seconds
                after realtime 1.5 {
                    log_state "DJump Finished" $fp
                    
                    set px2 [debug read memory 0xC000]
                    set py2 [debug read memory 0xC001]
                    set og2 [debug read memory 0xC00F]
                    
                    # Original MSX: jump reach is exactly 36 pixels (48 + 36 = 84)
                    puts $fp "Distance travelled: [expr {$px2 - 48}] pixels"
                    if {$px2 == 84 && $py2 == 88 && $og2 == 1} {
                        puts $fp "PASS: Directional jump landed at X=84 (exactly +36 pixels!), Y=88, on_ground=1"
                    } else {
                        puts $fp "FAIL: Directional jump end state (X=$px2, Y=$py2, on_ground=$og2)"
                    }
                    
                    # ========================================================
                    # TEST 3: JUMP OVER OBSTACLE (1-tile Wall)
                    # Platform at Row 13 (feet at Y=104, Willy Y=88).
                    # Obstacle (Wall tile 3) on platform at Row 12, Col 8 (X=64..71).
                    # Willy at X=48 jumping right over the obstacle!
                    # ========================================================
                    puts $fp "\n=== TEST 3: OBSTACLE JUMP ==="
                    # Put wall at Row 12, Col 8
                    debug write memory [expr {0xC143 + 12 * 32 + 8}] 3
                    
                    debug write memory 0xC000 48
                    debug write memory 0xC001 88
                    debug write memory 0xC007 2
                    debug write memory 0xC00F 1
                    debug write memory 0xC00E 0
                    debug write memory 0xC010 0
                    debug write memory 0xC011 0
                    debug write memory 0xC014 0
                    debug write memory 0xC015 0
                    
                    log_state "ObsJump Init" $fp
                    
                    keymatrixdown 4 32
                    keymatrixdown 8 1
                    after realtime 0.08 {
                        keymatrixup 8 1
                        keymatrixup 4 32
                    }
                    
                    after realtime 1.5 {
                        log_state "ObsJump Finished" $fp
                        set px3 [debug read memory 0xC000]
                        set py3 [debug read memory 0xC001]
                        set og3 [debug read memory 0xC00F]
                        if {$px3 == 84 && $py3 == 88 && $og3 == 1} {
                            puts $fp "PASS: Willy jumped cleanly over obstacle! Landed at X=84 (48+36), Y=88"
                        } else {
                            puts $fp "RESULT: X=$px3, Y=$py3, on_ground=$og3"
                        }
                        
                        close $fp
                        exit
                    }
                }
            }
        }
    }
}
