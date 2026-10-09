after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Jump to TriggerVictory
            reg pc 0x6FD6
            after realtime 0.5 {
                screenshot [file normalize "scratch/victory_screen.png"]
                
                # Verify PSG volumes are 0
                set vol_a [debug read "PSG" 8]
                set vol_b [debug read "PSG" 9]
                set vol_c [debug read "PSG" 10]
                
                set fp [open [file normalize "scratch/victory_results.txt"] w]
                puts $fp "PSG Volume A: $vol_a"
                puts $fp "PSG Volume B: $vol_b"
                puts $fp "PSG Volume C: $vol_c"
                close $fp
                
                after realtime 1.0 {
                    # Press ENTER to return to title
                    keymatrixdown 7 128
                    after realtime 0.2 {
                        keymatrixup 7 128
                        after realtime 1.0 {
                            screenshot [file normalize "scratch/victory_to_title.png"]
                            exit
                        }
                    }
                }
            }
        }
    }
}
