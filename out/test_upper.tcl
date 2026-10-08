after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
after time 9.0 { keymatrixdown 2 64 }
after time 9.2 { keymatrixup 2 64 }
after time 10.5 {
    # Set Willy position: PlayerPos is at 0xC007 (X=PlayerPos, Y=PlayerPos+1)
    # Let's check where PlayerPos is:
    # Set Willy at X=100, Y=40 (upper part!)
    debug write memory 0xC007 100
    debug write memory 0xC008 40
    # Also set vertical guardian Y to 48 (upper part)
    debug write memory [expr {0xC0EB + 11 + 3}] 48
    debug write memory [expr {0xC0EB + 11 + 9}] 48
}
after time 11.0 {
    set f [open out/y_test_log.txt w]
    set wx [debug read memory 0xC007]
    set wy [debug read memory 0xC008]
    set gy [debug read memory [expr {0xC0EB + 11 + 3}]]
    puts $f "Willy: X=$wx, Y=$wy"
    puts $f "Guardian: Y=$gy"
    catch {screenshot out/test_upper_invisible.png}
    close $f
    exit
}
