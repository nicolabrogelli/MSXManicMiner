after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 9.0 { keymatrixdown 2 64 }
after time 9.2 { keymatrixup 2 64 }
after time 10.5 {
    debug write memory 0xC007 100
    debug write memory 0xC008 40
}
after time 11.0 {
    set f [open out/willy_vram.txt w]
    puts $f "VRAM PGT at 0x0560 (Row 5, Col 12):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x0560 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b] ([format %08b $b])"
    }
    puts $f "VRAM PCT at 0x2560 (Row 5, Col 12):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x2560 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b]"
    }
    close $f
    exit
}
