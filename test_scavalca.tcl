# openMSX script to test jumping over the 1-tile block in Central Cavern
set fp [open [file normalize "test_scavalca_results.txt"] w]

after realtime 7.0 {
    # Press Enter to start game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Teleport Willy in front of the wall block at Row 11 (Col 12, X=96):
            # Willy at X=88 (touching Col 12), Y=80 (feet on Row 12 platform)
            debug write memory 0xC000 88
            debug write memory 0xC001 80
            debug write memory 0xC007 2  ;# facing right
            debug write memory 0xC00F 1  ;# on_ground = 1
            
            set px [debug read memory 0xC000]
            set py [debug read memory 0xC001]
            set og [debug read memory 0xC00F]
            puts $fp "=== Positioned in front of obstacle ==="
            puts $fp "Pos: X=$px, Y=$py, on_ground=$og"
            
            screenshot [file normalize "scavalca_before.png"]
            
            # Now press Right ('P': Row 4, bit 5 = 32) and Jump (Space: Row 8, bit 0 = 1)
            keymatrixdown 4 32
            keymatrixdown 8 1
            
            # Step frame by frame or check after short intervals
            after realtime 0.05 {
                set px1 [debug read memory 0xC000]
                set py1 [debug read memory 0xC001]
                set og1 [debug read memory 0xC00F]
                set vy1 [debug read memory 0xC00E]
                set jd1 [debug read memory 0xC014]
                set jp1 [debug read memory 0xC010]
                puts $fp "Frame +1: X=$px1, Y=$py1, on_ground=$og1, vy=$vy1, jump_dir=$jd1, jp=$jp1"
                
                after realtime 0.05 {
                    set px2 [debug read memory 0xC000]
                    set py2 [debug read memory 0xC001]
                    set og2 [debug read memory 0xC00F]
                    set vy2 [debug read memory 0xC00E]
                    set jd2 [debug read memory 0xC014]
                    puts $fp "Frame +2: X=$px2, Y=$py2, on_ground=$og2, vy=$vy2, jump_dir=$jd2"
                    
                    after realtime 0.1 {
                        keymatrixup 8 1
                        set px3 [debug read memory 0xC000]
                        set py3 [debug read memory 0xC001]
                        set og3 [debug read memory 0xC00F]
                        set vy3 [debug read memory 0xC00E]
                        set jd3 [debug read memory 0xC014]
                        puts $fp "Frame +3: X=$px3, Y=$py3, on_ground=$og3, vy=$vy3, jump_dir=$jd3"
                        
                        after realtime 0.3 {
                            keymatrixup 4 32
                            set px_end [debug read memory 0xC000]
                            set py_end [debug read memory 0xC001]
                            set og_end [debug read memory 0xC00F]
                            puts $fp "End of jump: X=$px_end, Y=$py_end, on_ground=$og_end"
                            screenshot [file normalize "scavalca_after.png"]
                            close $fp
                            exit
                        }
                    }
                }
            }
        }
    }
}
