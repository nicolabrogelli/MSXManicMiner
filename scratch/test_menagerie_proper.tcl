after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Press Q to go to Room 1 (The Cold Room)
            keymatrixdown 4 64
            after realtime 0.2 {
                keymatrixup 4 64
                after realtime 1.0 {
                    # Press Q to go to Room 2 (The Menagerie)
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 1.5 {
                            # Verify room is The Menagerie (room 2)
                            set r [debug read memory 0xC028]
                            puts "Current room: $r"

                            # Row 5, Col 5..6 is crumbling floor. Set to stage 3
                            # crumbling_grid is 0xC743. Offset = 5 * 32 + 5 = 165 = 0xA5
                            debug write memory 0xC7E8 3
                            debug write memory 0xC7E9 3

                            # Put Willy at X=42 (X%8 = 2), Y=40 (standing on Row 7 platform, head in Row 5 crumbling floor)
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
                                puts "sprite_shift standing: $sp_shift"
                                screenshot [file normalize "scratch/menagerie_proper_standing.png"]

                                # Walk right (P)
                                keymatrixdown 4 32
                                after realtime 0.3 {
                                    keymatrixup 4 32
                                    set sp_shift [debug read memory 0xC00B]
                                    puts "sprite_shift walking: $sp_shift"
                                    screenshot [file normalize "scratch/menagerie_proper_walk.png"]
                                    
                                    # Now let's test Willy ON the crumbling floor at Row 5:
                                    # Row 5 floor is at Y = 40, so Willy on floor is Y = 24.
                                    debug write memory 0xC000 40
                                    debug write memory 0xC001 24
                                    debug write memory 0xC007 0
                                    debug write memory 0xC00F 1
                                    debug write memory 0xC00E 0
                                    
                                    after realtime 0.2 {
                                        # Walk right on the crumbling floor
                                        keymatrixdown 4 32
                                        after realtime 0.3 {
                                            keymatrixup 4 32
                                            screenshot [file normalize "scratch/menagerie_proper_on_crumble.png"]
                                            exit
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
