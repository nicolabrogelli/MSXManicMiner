after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
# Go to room 19 with key A
after time 8.5 { keymatrixdown 2 64 }
after time 8.7 { keymatrixup 2 64 }
after time 10.0 {
    set f [open out/vg_log.txt w]
    for {set i 0} {$i < 2} {incr i} {
        set base [expr {0xC0EB + $i * 11}]
        set flags [debug read memory $base]
        set frame [debug read memory [expr {$base + 1}]]
        set cur_x [debug read memory [expr {$base + 2}]]
        set cur_y [debug read memory [expr {$base + 3}]]
        set min_y [debug read memory [expr {$base + 4}]]
        set max_y [debug read memory [expr {$base + 5}]]
        set dir   [debug read memory [expr {$base + 6}]]
        set step  [debug read memory [expr {$base + 7}]]
        set old_x [debug read memory [expr {$base + 8}]]
        set old_y [debug read memory [expr {$base + 9}]]
        set col   [debug read memory [expr {$base + 10}]]
        puts $f "Slot $i: flags=$flags, X=$cur_x, Y=$cur_y, OldX=$old_x, OldY=$old_y"
    }
    close $f
    exit
}
