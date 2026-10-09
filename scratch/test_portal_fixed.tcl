after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Warp to Room 12 (Ore Refinery)
            reg a 12
            reg pc 0x505E
            after realtime 1.5 {
                # Place Willy directly inside the portal: X=10, Y=104 (Row 13, Col 1)
                debug write memory 0xC000 10
                debug write memory 0xC001 104
                debug write memory 0xC007 1 ;# facing left
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                
                after realtime 0.1 {
                    screenshot [file normalize "scratch/willy_inside_portal_fixed.png"]
                    after realtime 0.2 {
                        # Now move Willy away to X=40, Y=104 to verify portal background restoration
                        debug write memory 0xC000 40
                        debug write memory 0xC001 104
                        after realtime 0.1 {
                            screenshot [file normalize "scratch/portal_restored_fixed.png"]
                            exit
                        }
                    }
                }
            }
        }
    }
}
