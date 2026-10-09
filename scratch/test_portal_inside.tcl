after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Warp to Room 12 (Ore Refinery)
            reg a 12
            reg pc 0x5061
            after realtime 1.5 {
                # Place Willy directly inside the portal: X=10, Y=104
                debug write memory 0xC000 10
                debug write memory 0xC001 104
                debug write memory 0xC007 1 ;# facing left
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                
                after realtime 0.05 {
                    screenshot [file normalize "scratch/willy_inside_portal_1.png"]
                    after realtime 0.1 {
                        screenshot [file normalize "scratch/willy_inside_portal_2.png"]
                        after realtime 0.2 {
                            screenshot [file normalize "scratch/willy_inside_portal_3.png"]
                            exit
                        }
                    }
                }
            }
        }
    }
}
