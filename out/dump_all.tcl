after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 9.0 { keymatrixdown 2 64 }
after time 9.2 { keymatrixup 2 64 }
after time 10.5 {
    set f [open out/vg_dump_all.txt w]
    set cr [debug read memory 0xC028]
    set rptr_lo [debug read memory 0xC033]
    set rptr_hi [debug read memory 0xC034]
    set rptr [format 0x%02X%02X $rptr_hi $rptr_lo]
    puts $f "current_room: $cr, room_ptr: $rptr"
    for {set i 0} {$i < 8} {incr i} {
        set base [expr {0xC0EB + $i * 11}]
        set flags [debug read memory $base]
        set frame [debug read memory [expr {$base + 1}]]
        set cur_x [debug read memory [expr {$base + 2}]]
        set cur_y [debug read memory [expr {$base + 3}]]
        set min   [debug read memory [expr {$base + 4}]]
        set max   [debug read memory [expr {$base + 5}]]
        set dir   [debug read memory [expr {$base + 6}]]
        set step  [debug read memory [expr {$base + 7}]]
        set old_x [debug read memory [expr {$base + 8}]]
        set old_y [debug read memory [expr {$base + 9}]]
        set col   [debug read memory [expr {$base + 10}]]
        puts $f "Slot $i: flags=$flags, X=$cur_x, Y=$cur_y, OldX=$old_x, OldY=$old_y, col=$col"
    }
    close $f
    exit
}
