after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # In Central Cavern. Press Q to go to Room 1 (The Cold Room)
            keymatrixdown 4 64
            after realtime 0.2 {
                keymatrixup 4 64
                after realtime 1.5 {
                    # Take screenshot of The Cold Room
                    screenshot [file normalize "scratch/coldroom_nasty2_fixed.png"]
                    exit
                }
            }
        }
    }
}
