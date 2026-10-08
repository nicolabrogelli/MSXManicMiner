after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 9.0 { keymatrixdown 2 64 }
after time 9.2 { keymatrixup 2 64 }
after time 10.5 {
    set f [open out/pct_check.txt w]
    puts $f "PCT Row 5 Col 24 (0x25C0): [format 0x%02X [debug read VRAM 0x25C0]]"
    puts $f "PCT Row 6 Col 24 (0x26C0): [format 0x%02X [debug read VRAM 0x26C0]]"
    puts $f "PCT Row 7 Col 24 (0x27C0): [format 0x%02X [debug read VRAM 0x27C0]]"
    puts $f "PCT Row 8 Col 24 (0x28C0): [format 0x%02X [debug read VRAM 0x28C0]]"
    close $f
    exit
}
