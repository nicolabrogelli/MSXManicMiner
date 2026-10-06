after realtime 7.0 {
    keymatrixdown 7 128
    after realtime 0.5 {
        keymatrixup 7 128
        after realtime 1.5 {
            set fp [open [file normalize "willy_debug.txt"] w]
            set px [debug read memory 0xC000]
            set py [debug read memory 0xC001]
            set ox [debug read memory 0xC002]
            set oy [debug read memory 0xC003]
            set bstate [debug read memory 0xC006]
            set dir [debug read memory 0xC007]
            set lives [debug read memory 0xC00D]
            set vy [debug read memory 0xC00E]
            set ong [debug read memory 0xC00F]
            set drawn_x [debug read memory 0xC03E]
            set drawn_y [debug read memory 0xC03F]
            set safety [debug read memory 0xC044]
            
            puts $fp "PlayerPos: X=$px, Y=$py"
            puts $fp "PlayerPosOld: X=$ox, Y=$oy"
            puts $fp "body_state=$bstate, direction=$dir, lives=$lives"
            puts $fp "velocity_y=$vy, on_ground=$ong"
            puts $fp "player_drawn_pos: X=$drawn_x, Y=$drawn_y"
            puts $fp "willy_safety_timer=$safety"
            
            close $fp
            quit
        }
    }
}
