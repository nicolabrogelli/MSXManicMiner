# Test script for jumping near a tile
set fp [open [file normalize "test_jump_results.txt"] w]

after realtime 7.0 {
    # Press Enter to start game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # In Central Cavern: Willy at X=16, Y=104
            set px [debug read memory 0xC000]
            set py [debug read memory 0xC001]
            puts $fp "=== START Central Cavern ==="
            puts $fp "Pos: X=$px, Y=$py"

            # 1. Walk left against the left wall (Col 0, X=0..7)
            # Row 4, bit 4 is 'O' (walk left)
            keymatrixdown 4 16
            after realtime 1.0 {
                keymatrixup 4 16
                after realtime 0.2 {
                    set px_wall [debug read memory 0xC000]
                    set py_wall [debug read memory 0xC001]
                    set og_wall [debug read memory 0xC00F]
                    puts $fp "At Left Wall: X=$px_wall, Y=$py_wall, on_ground=$og_wall"

                    # Now try to JUMP while at the wall!
                    # Press Space (Row 8, bit 0)
                    keymatrixdown 8 1
                    after realtime 0.1 {
                        keymatrixup 8 1
                        after realtime 0.2 {
                            set px_j1 [debug read memory 0xC000]
                            set py_j1 [debug read memory 0xC001]
                            set vy_j1 [debug read memory 0xC00E]
                            set jp_j1 [debug read memory 0xC010]
                            set og_j1 [debug read memory 0xC00F]
                            puts $fp "After Jump at Wall: X=$px_j1, Y=$py_j1, vy=$vy_j1, jp=$jp_j1, on_ground=$og_j1"

                            # Now try to JUMP + RIGHT away from wall
                            keymatrixdown 4 32 ;# 'P'
                            keymatrixdown 8 1  ;# Space
                            after realtime 0.1 {
                                keymatrixup 8 1
                                after realtime 0.3 {
                                    keymatrixup 4 32
                                    set px_jr [debug read memory 0xC000]
                                    set py_jr [debug read memory 0xC001]
                                    puts $fp "After Jump+Right from wall: X=$px_jr, Y=$py_jr"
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
