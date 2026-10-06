# Test script for openMSX
after realtime 7.0 {
    # Press Enter to start game from title screen (Row 7, bit 7)
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 {
            set fp [open [file normalize "test_results.txt"] w]
            
            # 1. Central Cavern Willy state
            set px [debug read memory 0xC000]
            set py [debug read memory 0xC001]
            set speed [debug read memory 0xC042]
            set room [debug read memory 0xC034]
            set vram_col [debug read "VRAM" 0x2D10]
            
            puts $fp "=== INITIAL CENTRAL CAVERN ==="
            puts $fp "Room: $room"
            puts $fp "WillyPos: X=$px, Y=$py"
            puts $fp "player_speed: $speed"
            puts $fp "VRAM PCT at (13,2): 0x[format %02X $vram_col]"
            
            # Take screenshot of Central Cavern
            screenshot [file normalize "central_cavern_willy.png"]
            
            # 2. Press 'P' (Walk Right: Row 4, bit 5) for 1 second
            # Row 4: bit 5 is 'P' in MSX keyboard matrix
            keymatrixdown 4 32
            after realtime 1.0 {
                keymatrixup 4 32
                after realtime 0.5 {
                    set px_after [debug read memory 0xC000]
                    set py_after [debug read memory 0xC001]
                    set bstate [debug read memory 0xC006]
                    set dir [debug read memory 0xC007]
                    
                    puts $fp "\n=== AFTER WALKING RIGHT (P) ==="
                    puts $fp "WillyPos: X=$px_after, Y=$py_after"
                    puts $fp "body_state=$bstate, direction=$dir"
                    
                    # Take screenshot after walking
                    screenshot [file normalize "central_cavern_walking.png"]
                    
                    # 3. Test Room Skip with Q (Row 4, bit 6)
                    keymatrixdown 4 64
                    after realtime 0.3 {
                        keymatrixup 4 64
                        after realtime 1.5 {
                            set r_after_q [debug read memory 0xC034]
                            set px_q [debug read memory 0xC000]
                            set py_q [debug read memory 0xC001]
                            
                            puts $fp "\n=== AFTER PRESSING Q ==="
                            puts $fp "Room after Q: $r_after_q"
                            puts $fp "WillyPos in new room: X=$px_q, Y=$py_q"
                            
                            screenshot [file normalize "room1_thecoldroom.png"]
                            
                            close $fp
                            quit
                        }
                    }
                }
            }
        }
    }
}
