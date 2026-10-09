after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Skip to Room 4 (Eugene's Lair)
            # Press Q (Row 4, bit 6) 4 times
            keymatrixdown 4 64
            after realtime 0.2 {
                keymatrixup 4 64
                after realtime 0.5 {
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 0.5 {
                            keymatrixdown 4 64
                            after realtime 0.2 {
                                keymatrixup 4 64
                                after realtime 0.5 {
                                    keymatrixdown 4 64
                                    after realtime 0.2 {
                                        keymatrixup 4 64
                                        after realtime 1.5 {
                                            # Take screenshot of Eugene's Lair
                                            screenshot [file normalize "scratch/eugene_nasty2_fixed.png"]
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
    }
}
