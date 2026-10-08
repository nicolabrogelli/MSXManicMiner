after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
# Go to room 19 with key A (keymatrix 2 64)
after time 9.2 { keymatrixdown 2 64 }
after time 9.5 { keymatrixup 2 64 }

after time 11.0 {
    set f [open out/room19_pct_log.txt w]
    set cr [debug read memory 0xC028]
    puts $f "current_room: $cr"
    
    set base [expr {0xC0EB + 11}]
    set cur_y [debug read memory [expr {$base + 3}]]
    set cur_x [debug read memory [expr {$base + 2}]]
    puts $f "Vertical guardian: X=$cur_x, Y=$cur_y"

    puts $f "PCT Row 5 Col 24 (0x25C0): [format 0x%02X [debug read VRAM 0x25C0]]"
    puts $f "PCT Row 6 Col 24 (0x26C0): [format 0x%02X [debug read VRAM 0x26C0]]"
    puts $f "PCT Row 7 Col 24 (0x27C0): [format 0x%02X [debug read VRAM 0x27C0]]"
    puts $f "PCT Row 8 Col 24 (0x28C0): [format 0x%02X [debug read VRAM 0x28C0]]"
    
    # Also check cavern cols: 19, 20, 22, 23, 24, 25, 28, 29, 30
    foreach col {19 20 22 23 24 25 28 29 30} {
        set addr [expr {0x2500 + $col * 8}]
        puts $f "Row 5 Col $col: PCT=[format 0x%02X [debug read VRAM $addr]], PGT=[format 0x%02X [debug read VRAM [expr {$addr - 0x2000}]]]"
    }
    close $f
    screenshot out/room19_fix_screenshot.png
    exit
}
