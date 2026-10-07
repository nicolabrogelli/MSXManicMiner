after realtime 7.0 {
    # Press Enter (Row 7, bit 7)
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            set fp [open [file normalize "test_air_results.txt"] w]
            set a0 [debug read memory 0xC05E]
            set r0 [debug read memory 0xC060]
            puts $fp "Initial air_pixels: $a0, air_deplete_rate: $r0"
            
            # Wait 3 seconds of gameplay
            after realtime 3.0 {
                set a1 [debug read memory 0xC05E]
                puts $fp "After 3s air_pixels: $a1"
                
                # Take screenshot of air bar
                screenshot -doublesize "air_bar_test.png"
                
                close $fp
                quit
            }
        }
    }
}
