after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 8.5 { keymatrixdown 2 64 }
after time 8.7 { keymatrixup 2 64 }
after time 9.5 {
    # Check vertical guardian Y
    # Set vertical guardian moving UP: dir=1
    set base [expr {0xC0EB + 11}]
    debug write memory [expr {$base + 6}] 1 ;# dir = 1 (Up)
}
after time 10.5 {
    set base [expr {0xC0EB + 11}]
    set gy [debug read memory [expr {$base + 3}]]
    set f [open out/vg_up_log.txt w]
    puts $f "Guardian Y: $gy"
    close $f
    catch {screenshot out/test_guardian_up.png}
    exit
}
