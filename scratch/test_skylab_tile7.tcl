set fp [open [file normalize "scratch/skylab_tile7_output.txt"] w]

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Switch to Room 13 (Skylab Landing Bay)
            # Call PerformRoomChangeApply (0x5060) with A=13
            # Or press 'A' (Row 2, bit 6) 7 times to cycle 0 -> 19 -> 18 -> 17 -> 16 -> 15 -> 14 -> 13
            debug set_register A 13
            debug set_register PC 0x5060
            
            after realtime 1.5 {
                set cur_room [debug read memory 0xC028]
                puts $fp "Current room index: $cur_room (expected 13 for Skylab Landing Bay)"
                
                # Check layout pointer
                set rptr_low [debug read memory 0xC033]
                set rptr_high [debug read memory 0xC034]
                set rptr [expr {$rptr_high * 256 + $rptr_low}]
                puts $fp [format "room_ptr: 0x%04X" $rptr]
                
                # Freeze enemies so they don't hit Willy
                for {set i 0} {$i < 8} {incr i} {
                    debug write memory [expr {0xC0EB + $i * 11}] 0
                }
                
                # Place Willy at X=32, Y=32 (standing on Row 6, Col 4 which is Tile 7 / attribute 12!)
                debug write memory 0xC000 32
                debug write memory 0xC001 32
                debug write memory 0xC007 2  ;# facing right
                debug write memory 0xC00F 1  ;# on_ground = 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                debug write memory 0xC015 0
                
                puts $fp "Placed Willy on Tile 7 (Extra) at X=32, Y=32"
                
                # Wait 0.5s (approx 10 game frames) to verify Willy does NOT fall
                after realtime 0.5 {
                    set px [debug read memory 0xC000]
                    set py [debug read memory 0xC001]
                    set og [debug read memory 0xC00F]
                    set vy [debug read memory 0xC00E]
                    puts $fp [format "State after 0.5s: X=%d Y=%d on_ground=%d vy=%d" $px $py $og $vy]
                    
                    if {$py == 32 && $og == 1} {
                        puts $fp "PASS: Tile 7 in Skylab Landing Bay is SOLID! Willy stands stably at Y=32."
                    } else {
                        puts $fp "FAIL: Willy fell through Tile 7 (Y=$py, on_ground=$og)"
                    }
                    
                    # Now test jumping right from X=32 to land on the next platform
                    # Platform at Row 6, Col 11..12 has another pair of Tile 1 + Tile 7 at X=88..103
                    # Willy jumps right:
                    puts $fp "\n=== TESTING JUMP FROM TILE 7 ==="
                    keymatrixdown 4 32
                    keymatrixdown 8 1
                    after realtime 0.08 {
                        keymatrixup 8 1
                        keymatrixup 4 32
                    }
                    
                    after realtime 1.5 {
                        set px2 [debug read memory 0xC000]
                        set py2 [debug read memory 0xC001]
                        set og2 [debug read memory 0xC00F]
                        puts $fp [format "State after jump: X=%d Y=%d on_ground=%d" $px2 $py2 $og2]
                        if {$og2 == 1} {
                            puts $fp "PASS: Willy jumped and landed safely!"
                        }
                        
                        screenshot [file normalize "scratch/skylab_tile7_test.png"]
                        close $fp
                        exit
                    }
                }
            }
        }
    }
}
