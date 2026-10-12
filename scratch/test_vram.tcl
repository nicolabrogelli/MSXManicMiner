after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 8.5 { keymatrixdown 2 64 }
after time 8.7 { keymatrixup 2 64 }
after time 10.0 {
    set f [open out/vram_dump.txt w]
    puts $f "VRAM PGT at 0x0778 (Row 7, Col 15):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x0778 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b] ([format %08b $b])"
    }
    puts $f "VRAM PCT at 0x2778 (Row 7, Col 15):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x2778 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b]"
    }
    # Also check Row 6, Col 15 (0x0678, 0x2678)
    puts $f "VRAM PGT at 0x0678 (Row 6, Col 15):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x0678 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b] ([format %08b $b])"
    }
    puts $f "VRAM PCT at 0x2678 (Row 6, Col 15):"
    for {set i 0} {$i < 8} {incr i} {
        set b [debug read "VRAM" [expr {0x2678 + $i}]]
        puts $f "  scanline $i: [format 0x%02X $b]"
    }
    close $f
    exit
}
