after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
# Go to room 19 with key A
after time 9.2 { keymatrixdown 2 64 }
after time 9.5 { keymatrixup 2 64 }

# At 10.2s: set guardian moving UP (dir=1) from Y=56
after time 10.2 {
    set base [expr {0xC0EB + 11}]
    debug write memory [expr {$base + 3}] 56
    debug write memory [expr {$base + 6}] 1
}

# Capture while guardian is at Y < 64 (Row 6)
after time 10.6 {
    set base [expr {0xC0EB + 11}]
    set gy [debug read memory [expr {$base + 3}]]
    set f [open out/vg_moving_log.txt w]
    puts $f "Guardian at 10.6s: Y=$gy"
    close $f
    screenshot out/vg_y_upper1.png
}

# Capture while guardian is at Y < 48 (Row 5)
after time 11.2 {
    set base [expr {0xC0EB + 11}]
    set gy [debug read memory [expr {$base + 3}]]
    set f [open out/vg_moving_log.txt a]
    puts $f "Guardian at 11.2s: Y=$gy"
    close $f
    screenshot out/vg_y_upper2.png
}

# Now teleport Willy to Row 6 (Y=48, X=224, on the upper right ledge)
after time 11.6 {
    debug write memory 0xC000 224
    debug write memory 0xC001 48
}

after time 12.2 {
    set wx [debug read memory 0xC000]
    set wy [debug read memory 0xC001]
    set f [open out/vg_moving_log.txt a]
    puts $f "Willy at 12.2s: X=$wx, Y=$wy"
    close $f
    screenshot out/willy_upper_row6.png
    exit
}
