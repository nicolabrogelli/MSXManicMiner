set fp [open [file normalize "scratch/jump_trajectory_output.txt"] w]

proc log_frame {label fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jf [debug read memory 0xC015]
    set jd [debug read memory 0xC014]
    puts $fp [format "%-15s: X=%3d Y=%3d on_ground=%d vy=%3d jf=%2d jd=%d" $label $px $py $og $vy $jf $jd]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            
            # ========================================================
            # TEST 1: VERTICAL JUMP
            # Initial position: X=100, Y=104, on_ground=1
            # ========================================================
            puts $fp "=== TEST 1: VERTICAL JUMP ==="
            debug write memory 0xC000 100
            debug write memory 0xC001 104
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            debug write memory 0xC00E 0
            debug write memory 0xC010 0
            debug write memory 0xC011 0
            debug write memory 0xC014 0
            debug write memory 0xC015 0
            
            log_frame "T1 Init" $fp
            
            # Press Space only
            keymatrixdown 8 1
            after realtime 0.05 {
                keymatrixup 8 1
            }
            
            # Poll at 20ms intervals (approx 1 frame in 50Hz) for 25 frames
            set f 0
            proc check_vjump {} {
                global f fp
                incr f
                log_frame "T1 Frame $f" $fp
                if {$f < 25} {
                    after realtime 0.02 check_vjump
                } else {
                    test_djump
                }
            }
            after realtime 0.02 check_vjump
        }
    }
}

proc test_djump {} {
    global fp
    puts $fp "\n=== TEST 2: DIRECTIONAL JUMP RIGHT ==="
    debug write memory 0xC000 100
    debug write memory 0xC001 104
    debug write memory 0xC007 2
    debug write memory 0xC00F 1
    debug write memory 0xC00E 0
    debug write memory 0xC010 0
    debug write memory 0xC011 0
    debug write memory 0xC014 0
    debug write memory 0xC015 0
    
    log_frame "T2 Init" $fp
    
    # Press Right + Space
    keymatrixdown 4 32
    keymatrixdown 8 1
    after realtime 0.05 {
        keymatrixup 8 1
        keymatrixup 4 32
    }
    
    set ::f2 0
    proc check_djump {} {
        global fp
        incr ::f2
        log_frame "T2 Frame $::f2" $fp
        if {$::f2 < 25} {
            after realtime 0.02 check_djump
        } else {
            test_skylab
        }
    }
    after realtime 0.02 check_djump
}

proc test_skylab {} {
    global fp
    puts $fp "\n=== TEST 3: SKYLAB LANDING BAY (TILE 7 SOLID TEST) ==="
    
    # Switch room to Skylab Landing Bay (room 4)
    # Set current_cavern = 4
    debug write memory 0xC009 4
    # Call LoadRoom (or trigger room load) - let's check current_cavern address
    # Or teleport directly to Skylab layout
    # In SkylabLandingBay, row 11 has tile 7 platforms
    # Check Phys_CheckSolid directly or test Willy standing on Row 10 (feet on Row 11)
    
    close $fp
    exit
}
