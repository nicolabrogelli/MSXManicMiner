set fp [open [file normalize "scratch/no_snapping_output.txt"] w]

proc log_state {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jf [debug read memory 0xC015]
    set jd [debug read memory 0xC014]
    puts $fp [format "%-30s: X=%3d Y=%3d on_ground=%d vy=%3d jf=%2d jd=%d" $msg $px $py $og $vy $jf $jd]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Freeze enemies
            for {set i 0} {$i < 8} {incr i} {
                debug write memory [expr {0xC0EB + $i * 11}] 0
            }
            
            # ========================================================
            # TEST 1: UNREACHABLE PLATFORM TEST (PREVENT SNAPPING)
            # Row 13 has platform at Col 5..19 (surface at 104, Willy Y=88).
            # Put a solid Wall tile at Row 11, Col 8 (surface at 88, Willy Y=72).
            # Willy is at X=48, Y=88 on Row 13 platform.
            # Height to Row 11 is 16 pixels.
            # Put a solid Wall at Row 10, Col 8 (surface at 80, Willy Y=64).
            # Height to Row 10 is 24 pixels (3 tiles).
            # Willy's jump height is 20 pixels. Willy CANNOT reach Row 10 (peak Y=68, feet at 84 > 80).
            # With old bug: Willy snapped on top of Row 10 (Y=64).
            # Expected now: Willy hits wall or falls back to Row 13 (Y=88)!
            # ========================================================
            puts $fp "=== TEST 1: 3-TILE HIGH UNREACHABLE WALL (HEIGHT 24px) ==="
            # Set Row 10, Col 8 = 3 (Wall)
            debug write memory [expr {0xC143 + 10 * 32 + 8}] 3
            # Set Row 11, Col 8 = 3 (Wall)
            debug write memory [expr {0xC143 + 11 * 32 + 8}] 3
            # Set Row 12, Col 8 = 3 (Wall)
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
            
            log_state "T1 Init" $fp
            
            # Jump Right
            keymatrixdown 4 32
            keymatrixdown 8 1
            after realtime 0.08 {
                keymatrixup 8 1
                keymatrixup 4 32
            }
            
            after realtime 1.5 {
                log_state "T1 Finished" $fp
                set py [debug read memory 0xC001]
                set og [debug read memory 0xC00F]
                if {$py != 64} {
                    puts $fp "PASS: Willy did NOT snap onto unreachable Row 10 (Y=$py != 64)!"
                } else {
                    puts $fp "FAIL: Willy snapped onto unreachable Row 10 (Y=64)!"
                }
                
                # ========================================================
                # TEST 2: LEGITIMATE JUMP TO 2-TILE PLATFORM (Row 13 from Row 15)
                # Willy starts at X=16, Y=104 (Row 15 floor).
                # Jumps right towards Row 13 platform (Col 5..19, surface at 104, Willy Y=88).
                # Height difference: 16 pixels. Willy max elevation: 20 pixels.
                # Willy MUST land legitimately on Row 13 platform at Y=88!
                # ========================================================
                puts $fp "\n=== TEST 2: LEGITIMATE JUMP TO 2-TILE ELEVATION ==="
                debug write memory 0xC000 16
                debug write memory 0xC001 104
                debug write memory 0xC007 2
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                debug write memory 0xC015 0
                
                log_state "T2 Init" $fp
                
                keymatrixdown 4 32
                keymatrixdown 8 1
                after realtime 0.08 {
                    keymatrixup 8 1
                    keymatrixup 4 32
                }
                
                after realtime 1.5 {
                    log_state "T2 Finished" $fp
                    set px2 [debug read memory 0xC000]
                    set py2 [debug read memory 0xC001]
                    set og2 [debug read memory 0xC00F]
                    if {$py2 == 88 && $og2 == 1} {
                        puts $fp "PASS: Legitimate landing on Row 13 platform succeeded (Y=88, on_ground=1)!"
                    } else {
                        puts $fp "FAIL: Legitimate landing failed (Y=$py2, on_ground=$og2)!"
                    }
                    
                    # ========================================================
                    # TEST 3: NORMAL FLAT JUMP ON ROW 13
                    # Willy at X=48, Y=88 on Row 13 (remove wall at Col 8).
                    # Jump right on flat platform: lands at X=84, Y=88!
                    # ========================================================
                    puts $fp "\n=== TEST 3: NORMAL FLAT JUMP ==="
                    # Restore layout at Row 10, 11, 12, Col 8 = 0 (Background)
                    debug write memory [expr {0xC143 + 10 * 32 + 8}] 0
                    debug write memory [expr {0xC143 + 11 * 32 + 8}] 0
                    debug write memory [expr {0xC143 + 12 * 32 + 8}] 0
                    
                    debug write memory 0xC000 48
                    debug write memory 0xC001 88
                    debug write memory 0xC007 2
                    debug write memory 0xC00F 1
                    debug write memory 0xC00E 0
                    debug write memory 0xC010 0
                    debug write memory 0xC011 0
                    debug write memory 0xC014 0
                    debug write memory 0xC015 0
                    
                    log_state "T3 Init" $fp
                    
                    keymatrixdown 4 32
                    keymatrixdown 8 1
                    after realtime 0.08 {
                        keymatrixup 8 1
                        keymatrixup 4 32
                    }
                    
                    after realtime 1.5 {
                        log_state "T3 Finished" $fp
                        set px3 [debug read memory 0xC000]
                        set py3 [debug read memory 0xC001]
                        set og3 [debug read memory 0xC00F]
                        if {$px3 == 84 && $py3 == 88 && $og3 == 1} {
                            puts $fp "PASS: Flat jump landed at X=84 (exactly 36px reach), Y=88, on_ground=1!"
                        } else {
                            puts $fp "FAIL: Flat jump end state (X=$px3, Y=$py3, on_ground=$og3)!"
                        }
                        
                        close $fp
                        exit
                    }
                }
            }
        }
    }
}
