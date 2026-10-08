# Test Willy walking onto crumbling floor in The Cold Room
set fp [open [file normalize "test_walk_results.txt"] w]

after realtime 7.0 {
    # Press Enter
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # In Central Cavern. Press Q to go to The Cold Room
            keymatrixdown 4 64
            after realtime 0.3 {
                keymatrixup 4 64
                after realtime 1.0 {
                    # Take screenshot at start of The Cold Room
                    screenshot [file normalize "coldroom_before_walk.png"]
                    
                    # Walk right ('P': Row 4, bit 5 = 32)
                    keymatrixdown 4 32
                    after realtime 1.5 {
                        # Halfway across / crumbling
                        screenshot [file normalize "coldroom_crumbling_in_progress.png"]
                        set cr_stage [debug read memory 0xC3E8] ; Row 13, Col 8 in crumbling_grid (0xC200 + 13*32 + 8 = 0xC3A8 or similar)
                        puts $fp "Crumble grid check during walk: stage=$cr_stage"
                        
                        after realtime 1.5 {
                            # Walked further / crumbled through
                            keymatrixup 4 32
                            after realtime 0.5 {
                                screenshot [file normalize "coldroom_after_crumble.png"]
                                puts $fp "Done walk test"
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
