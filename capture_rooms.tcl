# Capture rooms
after realtime 3.0 {
    # Press Enter
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Now in Room 0 (Central Cavern). Press Q to go to Room 1 (The Cold Room)
            keymatrixdown 4 64
            after realtime 0.3 {
                keymatrixup 4 64
                after realtime 1.0 {
                    screenshot [file normalize "room1_coldroom_current.png"]
                    # Press Q 3 times to go to Room 4 (Eugene's Lair)
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 0.4 {
                            keymatrixdown 4 64
                            after realtime 0.2 {
                                keymatrixup 4 64
                                after realtime 0.4 {
                                    keymatrixdown 4 64
                                    after realtime 0.2 {
                                        keymatrixup 4 64
                                        after realtime 1.0 {
                                            screenshot [file normalize "room4_eugene_current.png"]
                                            after realtime 0.5 {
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
}
