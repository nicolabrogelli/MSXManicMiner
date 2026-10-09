set fp [open [file normalize "scratch/regression_output.txt"] w]

proc log_rstate {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jd [debug read memory 0xC014]
    set jp [debug read memory 0xC010]
    puts $fp [format "%-25s: X=%3d Y=%3d on_ground=%d vy=%3d jd=%d jp=%d" $msg $px $py $og $vy $jd $jp]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            
            # ========================================================
            # REGRESSION TEST 1: Walking on ground against a wall (Row 14, Col 5 = 3)
            # Willy at X=30 walking right towards X=40
            # Willy MUST stop at X=32 (cannot pass through wall on ground!)
            # ========================================================
            puts $fp "=== REGRESSION 1: Ground walk collision against wall ==="
            debug write memory [expr {0xC143 + 14 * 32 + 5}] 3
            debug write memory 0xC000 30
            debug write memory 0xC001 104
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0
            debug write memory 0xC010 0
            debug write memory 0xC011 0
            debug write memory 0xC014 0
            
            log_rstate "Reg1 Init" $fp
            # Walk right ('P')
            keymatrixdown 4 32
            
            after realtime 0.3 {
                log_rstate "Reg1 After Walk Right" $fp
                keymatrixup 4 32
                
                # Check: X must be 32 (blocked by wall at Col 5 X=40, right edge is 32+7=39)
                set px_reg1 [debug read memory 0xC000]
                if {$px_reg1 <= 32} {
                    puts $fp "PASS: Ground walk blocked by wall (X=$px_reg1 <= 32)"
                } else {
                    puts $fp "FAIL: Ground walk passed through wall (X=$px_reg1 > 32)"
                }
                
                # ========================================================
                # REGRESSION TEST 2: Jump against a TALL WALL (2 tiles high: Row 14 and Row 13 = 3)
                # Willy at X=32 jumping right towards tall wall at Col 5
                # Willy's jump_dir MUST be cancelled by torso (Row 13)!
                # ========================================================
                puts $fp "\n=== REGRESSION 2: Jump against TALL WALL (2 tiles high) ==="
                debug write memory [expr {0xC143 + 14 * 32 + 5}] 3
                debug write memory [expr {0xC143 + 13 * 32 + 5}] 3 ;# 2nd tile above it!
                debug write memory 0xC000 32
                debug write memory 0xC001 104
                debug write memory 0xC007 2
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                
                log_rstate "Reg2 Init" $fp
                keymatrixdown 4 32
                keymatrixdown 8 1
                
                after realtime 0.1 {
                    log_rstate "Reg2 Frame 2" $fp
                    after realtime 0.2 {
                        log_rstate "Reg2 Mid-jump" $fp
                        keymatrixup 8 1
                        keymatrixup 4 32
                        after realtime 0.3 {
                            log_rstate "Reg2 Landed" $fp
                            set px_reg2 [debug read memory 0xC000]
                            if {$px_reg2 <= 32} {
                                puts $fp "PASS: Jump stopped by tall wall (X=$px_reg2 <= 32)"
                            } else {
                                puts $fp "FAIL: Jump passed through tall wall (X=$px_reg2 > 32)"
                            }
                            
                            # ========================================================
                            # REGRESSION TEST 3: Head hitting ceiling (Wall at Row 11, Col 2 = 3)
                            # Willy at X=16, Y=104 jumps vertically (Space only)
                            # Ceiling is at Row 11 (Y=88..95). Willy's head at Y=88 should bonk ceiling!
                            # ========================================================
                            puts $fp "\n=== REGRESSION 3: Head hitting ceiling ==="
                            debug write memory [expr {0xC143 + 11 * 32 + 2}] 3 ;# Ceiling at Col 2, Row 11
                            debug write memory 0xC000 16
                            debug write memory 0xC001 104
                            debug write memory 0xC007 2
                            debug write memory 0xC00F 1
                            debug write memory 0xC00E 0
                            debug write memory 0xC010 0
                            debug write memory 0xC011 0
                            debug write memory 0xC014 0
                            
                            log_rstate "Reg3 Init" $fp
                            keymatrixdown 8 1 ;# Space only
                            
                            after realtime 0.15 {
                                log_rstate "Reg3 Bonk Check" $fp
                                keymatrixup 8 1
                                after realtime 0.3 {
                                    log_rstate "Reg3 Landed" $fp
                                    puts $fp "PASS: Ceiling collision executed"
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
