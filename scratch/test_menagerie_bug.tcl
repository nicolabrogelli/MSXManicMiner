after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Skip to Room 2 (The Menagerie)
            reg a 2
            reg pc 0x505E
            after realtime 1.5 {
                # In The Menagerie:
                # Row 5, Col 5..30 is crumbling floor.
                # Set crumbling_grid for Row 5, Col 5..6 to stage 3
                debug write memory 0xC7E8 3
                debug write memory 0xC7E9 3

                # Put Willy at X=42 (X%8 = 2), Y=40 (Row 5 head, Row 6 body).
                debug write memory 0xC000 42
                debug write memory 0xC001 40
                debug write memory 0xC007 0 ;# facing right
                debug write memory 0xC00F 1 ;# on_ground = 1
                debug write memory 0xC00E 0 ;# vy = 0
                debug write memory 0xC010 0
                debug write memory 0xC011 0
                debug write memory 0xC014 0

                after realtime 0.2 {
                    set sp_shift [debug read memory 0xC00B]
                    puts "sprite_shift in RAM: $sp_shift"
                    screenshot [file normalize "scratch/menagerie_fixed_standing.png"]

                    # Now let's try walking right a couple steps
                    keymatrixdown 4 32 ;# P (walk right)
                    after realtime 0.3 {
                        keymatrixup 4 32
                        set sp_shift [debug read memory 0xC00B]
                        puts "sprite_shift after walking: $sp_shift"
                        screenshot [file normalize "scratch/menagerie_fixed_walk.png"]
                        exit
                    }
                }
            }
        }
    }
}
