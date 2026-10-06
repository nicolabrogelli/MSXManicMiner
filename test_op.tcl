# Test O and P keys
after realtime 7.0 {
    # Press Enter (Row 7, bit 7)
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 {
            set fp [open [file normalize "test_op_results.txt"] w]
            
            set px_0 [debug read memory 0xC000]
            puts $fp "Start X: $px_0"
            
            # Press 'P' (Row 4, bit 5 = 32)
            keymatrixdown 4 32
            after realtime 0.5 {
                set px_p [debug read memory 0xC000]
                puts $fp "After P (Right): $px_p"
                keymatrixup 4 32
                
                after realtime 0.2 {
                    # Press 'O' (Row 4, bit 4 = 16)
                    keymatrixdown 4 16
                    after realtime 0.5 {
                        set px_o [debug read memory 0xC000]
                        puts $fp "After O (Left): $px_o"
                        keymatrixup 4 16
                        
                        close $fp
                        quit
                    }
                }
            }
        }
    }
}
