after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Press Q to go to Room 1 (The Cold Room)
            keymatrixdown 4 64
            after realtime 0.2 {
                keymatrixup 4 64
                after realtime 1.0 {
                    # Press Q to go to Room 2 (The Menagerie)
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 1.5 {
                            screenshot [file normalize "scratch/menagerie_before.png"]
                            
                            # Press Q to go to Room 3 (Abandoned Uranium Workings)
                            keymatrixdown 4 64
                            after realtime 0.2 {
                                keymatrixup 4 64
                                after realtime 1.5 {
                                    screenshot [file normalize "scratch/uranium_before.png"]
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
