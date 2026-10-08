after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 9.0 { keymatrixdown 2 64 }
after time 9.2 { keymatrixup 2 64 }
after time 10.0 {
    # In room 19:
    # Fill Rows 5, 6, 7 where PCT is 0x11 with 0xF1!
    for {set r 5} {$r <= 7} {incr r} {
        for {set c 0} {$c < 32} {incr c} {
            set addr [expr {0x2000 + $r * 256 + $c * 8}]
            set cur [debug read VRAM $addr]
            if {$cur == 0x11} {
                for {set s 0} {$s < 8} {incr s} {
                    debug write VRAM [expr {$addr + $s}] 0xF1
                }
            }
        }
    }
}
after time 10.5 {
    catch {screenshot out/test_pct_fix.png}
    exit
}
