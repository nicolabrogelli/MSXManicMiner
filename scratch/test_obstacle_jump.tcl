set fp [open [file normalize "scratch/test_obstacle_output.txt"] w]

# Helper to log frame
proc log_frame {label fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jd [debug read memory 0xC014]
    set jp [debug read memory 0xC010]
    set fl [debug read memory 0xC008]
    puts $fp "$label: X=$px, Y=$py, on_ground=$og, vy=$vy, jump_dir=$jd, jump_pressed=$jp, flags=$fl"
}

after realtime 7.0 {
    # Press Enter to start game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            puts $fp "=== TEST 1: Wall block (type 3) at Row 14, Col 5 (X=40..47) ==="
            # Set unpacked_layout at Row 14, Col 5 = 3
            # unpacked_layout starts at 0xC143
            set cell_addr [expr {0xC143 + 14 * 32 + 5}]
            debug write memory $cell_addr 3
            
            # Position Willy at X=32, Y=112 (touching X=40 with right edge 39)
            debug write memory 0xC000 32
            debug write memory 0xC001 112
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            
            log_frame "Initial" $fp
            
            # Press Right ('P': Row 4, bit 5 = 32) and Jump (Space: Row 8, bit 0 = 1)
            keymatrixdown 4 32
            keymatrixdown 8 1
            
            # Check frames
            set f 1
            for {set t 0.02} {$t <= 0.6} {set t [expr {$t + 0.02}]} {
                after realtime $t "log_frame \"Frame $f\" $fp; incr f"
            }
            
            after realtime 0.7 {
                keymatrixup 8 1
                keymatrixup 4 32
                log_frame "After jump" $fp
                
                screenshot [file normalize "scratch/test1_wall_after.png"]
                
                # --- TEST 2: Crumbling block (type 2) at Row 14, Col 15 (X=120..127) ---
                puts $fp "\n=== TEST 2: Crumbling block (type 2) at Row 14, Col 15 (X=120..127) ==="
                set cell_addr2 [expr {0xC143 + 14 * 32 + 15}]
                debug write memory $cell_addr2 2
                
                # Position Willy at X=112, Y=112 (touching X=120 with right edge 119)
                debug write memory 0xC000 112
                debug write memory 0xC001 112
                debug write memory 0xC007 2  ;# facing right
                debug write memory 0xC00F 1  ;# on_ground = 1
                debug write memory 0xC010 0
                debug write memory 0xC014 0
                debug write memory 0xC00E 0
                
                log_frame "Initial T2" $fp
                
                keymatrixdown 4 32
                keymatrixdown 8 1
                
                set f2 1
                for {set t2 0.02} {$t2 <= 0.6} {set t2 [expr {$t2 + 0.02}]} {
                    after realtime $t2 "log_frame \"T2 Frame $f2\" $fp; incr f2"
                }
                
                after realtime 0.7 {
                    keymatrixup 8 1
                    keymatrixup 4 32
                    log_frame "T2 After jump" $fp
                    screenshot [file normalize "scratch/test2_crumble_after.png"]
                    
                    close $fp
                    exit
                }
            }
        }
    }
}
