# Test Q navigation through all rooms
after realtime 7.0 {
    # Press Enter (Row 7, bit 7 = 128)
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 {
            set fp [open [file normalize "test_qa_results.txt"] w]
            
            # Start at room 0
            set r0 [debug read memory 0xC028]
            set x0 [debug read memory 0xC000]
            set y0 [debug read memory 0xC001]
            puts $fp "Room $r0: Willy at X=$x0, Y=$y0"
            
            # Cycle through all 19 subsequent rooms using Q (Row 4, bit 6 = 64)
            set count 1
            proc press_next_room {count max fp} {
                if {$count >= $max} {
                    close $fp
                    quit
                    return
                }
                keymatrixdown 4 64
                after realtime 0.15 {
                    keymatrixup 4 64
                    after realtime 0.35 {
                        set rm [debug read memory 0xC028]
                        set rx [debug read memory 0xC000]
                        set ry [debug read memory 0xC001]
                        puts $fp "Room $rm: Willy at X=$rx, Y=$ry"
                        incr count
                        press_next_room $count $max $fp
                    }
                }
            }
            
            press_next_room 1 21 $fp
        }
    }
}
