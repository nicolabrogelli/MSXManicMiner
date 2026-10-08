# Test script for crumbling floor background in openMSX
set fp [open [file normalize "test_crumble_results.txt"] w]

after realtime 7.0 {
    # Press Enter to start game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.5 {
            # --- ROOM 0: Central Cavern ---
            set r0_room [debug read memory 0xC028]
            set r0_bg [debug read memory 0xC04C]
            set r0_bg_vram [debug read "VRAM" 0x2000]
            # Central Cavern crumble at Row 14, Col 21: 0x2000 + 14*256 + 21*8 = 0x2EC8
            set r0_cr_vram [debug read "VRAM" 0x2EC8]
            puts $fp "=== ROOM 0 (Central Cavern) ==="
            puts $fp "current_room: $r0_room"
            puts $fp "room_bg_color RAM: 0x[format %02X $r0_bg]"
            puts $fp "VRAM PCT BG (0,0): 0x[format %02X $r0_bg_vram]"
            puts $fp "VRAM PCT Crumble (14,21): 0x[format %02X $r0_cr_vram]"
            
            # Press Q to go to Room 1 (The Cold Room)
            keymatrixdown 4 64
            after realtime 0.3 {
                keymatrixup 4 64
                after realtime 1.5 {
                    # --- ROOM 1: The Cold Room ---
                    set r1_room [debug read memory 0xC028]
                    set r1_bg [debug read memory 0xC04C]
                    set r1_bg_vram [debug read "VRAM" 0x2000]
                    # The Cold Room crumble at Row 13, Col 8: 0x2000 + 13*256 + 8*8 = 0x2D40
                    set r1_cr_vram [debug read "VRAM" 0x2D40]
                    # Also check Row 7, Col 2: 0x2000 + 7*256 + 2*8 = 0x2710
                    set r1_cr2_vram [debug read "VRAM" 0x2710]
                    puts $fp "\n=== ROOM 1 (The Cold Room) ==="
                    puts $fp "current_room: $r1_room"
                    puts $fp "room_bg_color RAM: 0x[format %02X $r1_bg]"
                    puts $fp "VRAM PCT BG (0,0): 0x[format %02X $r1_bg_vram]"
                    puts $fp "VRAM PCT Crumble (13,8): 0x[format %02X $r1_cr_vram]"
                    puts $fp "VRAM PCT Crumble (7,2): 0x[format %02X $r1_cr2_vram]"
                    
                    screenshot [file normalize "coldroom_crumble_test.png"]
                    
                    # Press Q 3 times to reach Room 4 (Eugene's Lair)
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 0.4 {
                            keymatrixdown 4 64
                            after realtime 0.2 {
                                keymatrixup 4 64
                                after realtime 0.4 {
                                    keymatrixdown 4 64
                                    after realtime 0.2 {
                                        keymatrixup 4 64
                                        after realtime 1.5 {
                                            # --- ROOM 4: Eugene's Lair ---
                                            set r4_room [debug read memory 0xC028]
                                            set r4_bg [debug read memory 0xC04C]
                                            set r4_bg_vram [debug read "VRAM" 0x2000]
                                            # Eugene's Lair crumble at Row 5, Col 18: 0x2000 + 5*256 + 18*8 = 0x2590
                                            set r4_cr_vram [debug read "VRAM" 0x2590]
                                            # Eugene's Lair crumble at Row 11, Col 1: 0x2000 + 11*256 + 1*8 = 0x2B08
                                            set r4_cr2_vram [debug read "VRAM" 0x2B08]
                                            puts $fp "\n=== ROOM 4 (Eugene's Lair) ==="
                                            puts $fp "current_room: $r4_room"
                                            puts $fp "room_bg_color RAM: 0x[format %02X $r4_bg]"
                                            puts $fp "VRAM PCT BG (0,0): 0x[format %02X $r4_bg_vram]"
                                            puts $fp "VRAM PCT Crumble (5,18): 0x[format %02X $r4_cr_vram]"
                                            puts $fp "VRAM PCT Crumble (11,1): 0x[format %02X $r4_cr2_vram]"
                                            
                                            screenshot [file normalize "eugene_crumble_test.png"]
                                            close $fp
                                            
                                            after realtime 0.5 {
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
}
