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
                # In Ore Refinery:
                # Portal is at Row 13, Col 1 (2x2 cells, Rows 13..14, Cols 1..2).
                # Floor is at Row 15 (pixel Y = 15*8 - 16 = 104).
                # Col 1 is X = 8..15. Col 2 is X = 16..23.
                # Col 0 is Wall (X = 0..7). Col 3 is Wall/Extra (X = 24..31).
                # Place Willy at X=20, Y=104 (standing on floor right in front of/inside portal)
                screenshot [file normalize "scratch/ore_initial.png"]
                
                debug write memory 0xC000 20
                debug write memory 0xC001 104
                debug write memory 0xC007 1 ;# facing left
                debug write memory 0xC00F 1
                debug write memory 0xC00E 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0
                
                after realtime 0.2 {
                    screenshot [file normalize "scratch/ore_willy_at_portal.png"]
                    
                    # Walk left into portal (O key: Row 4, bit 4)
                    keymatrixdown 4 16
                    after realtime 0.3 {
                        screenshot [file normalize "scratch/ore_walk_portal_1.png"]
                        after realtime 0.3 {
                            keymatrixup 4 16
                            screenshot [file normalize "scratch/ore_walk_portal_2.png"]
                            
                            # Walk right out of portal (P key: Row 4, bit 5)
                            keymatrixdown 4 32
                            after realtime 0.3 {
                                screenshot [file normalize "scratch/ore_walk_portal_3.png"]
                                after realtime 0.3 {
                                    keymatrixup 4 32
                                    screenshot [file normalize "scratch/ore_walk_portal_4.png"]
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
