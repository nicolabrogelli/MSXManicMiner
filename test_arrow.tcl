# Test script for openMSX
after realtime 7.0 {
    # Press Enter to start game (Row 7, bit 7 = 128)
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 {
            set fp [open [file normalize "test_right_arrow.txt"] w]
            
            set px_0 [debug read memory 0xC000]
            set py_0 [debug read memory 0xC001]
            set spd [debug read memory 0xC037]
            set flg_0 [debug read memory 0xC008]
            set rm_0 [debug read memory 0xC028]
            
            puts $fp "=== AT START ==="
            puts $fp "PlayerPos: X=$px_0, Y=$py_0"
            puts $fp "player_speed at 0xC037: $spd"
            puts $fp "flags at 0xC008: $flg_0"
            puts $fp "current_room at 0xC028: $rm_0"
            
            # Press Right Arrow (Row 8, bit 7 = 128)
            keymatrixdown 8 128
            after realtime 0.5 {
                set px_1 [debug read memory 0xC000]
                set py_1 [debug read memory 0xC001]
                set flg_1 [debug read memory 0xC008]
                set dir_1 [debug read memory 0xC007]
                set bstate_1 [debug read memory 0xC006]
                
                puts $fp "\n=== DURING RIGHT ARROW ==="
                puts $fp "PlayerPos: X=$px_1, Y=$py_1"
                puts $fp "flags: $flg_1, direction: $dir_1, body_state: $bstate_1"
                
                keymatrixup 8 128
                
                # Take screenshot while walking right
                screenshot [file normalize "walking_right.png"]
                
                close $fp
                quit
            }
        }
    }
}
