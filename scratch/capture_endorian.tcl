set count 0

proc do_step {} {
    global count
    if {$count < 9} {
        incr count
        keymatrixdown 4 64 ;# Q
        after realtime 0.15 {
            keymatrixup 4 64
            after realtime 0.35 do_step
        }
    } else {
        after realtime 0.8 {
            set r [debug read memory 0xC034]
            puts "Reached Room: $r"
            screenshot [file normalize "scratch/endorian_after.png"]
            after realtime 0.2 exit
        }
    }
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 do_step
    }
}
