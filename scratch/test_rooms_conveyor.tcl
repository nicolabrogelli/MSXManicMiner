set fp [open [file normalize "scratch/rooms_conveyor_test.txt"] w]

proc log_state {msg fp} {
    set px [debug read memory 0xC000]
    set py [debug read memory 0xC001]
    set og [debug read memory 0xC00F]
    set vy [debug read memory 0xC00E]
    set jd [debug read memory 0xC014]
    set jp [debug read memory 0xC010]
    set cr [debug read memory 0xC028]
    set conv_row [debug read memory 0xC02B]
    set conv_col [debug read memory 0xC02C]
    set conv_dir [debug read memory 0xC029]
    puts $fp [format "%-30s: Room=%2d X=%3d Y=%3d og=%d jd=%d jp=%d | ConvRow=%2d ConvCol=%2d ConvDir=%d" $msg $cr $px $py $og $jd $jp $conv_row $conv_col $conv_dir]
}

after realtime 7.0 {
    # Enter game
    keymatrixdown 7 128
    after realtime 0.3 {
        keymatrixup 7 128
        after realtime 1.0 {
            # Skip to Room 2 (The Menagerie)
            keymatrixdown 4 64
            after realtime 0.2 {
                keymatrixup 4 64
                after realtime 0.5 {
                    keymatrixdown 4 64
                    after realtime 0.2 {
                        keymatrixup 4 64
                        after realtime 1.0 {
                            # Willy in The Menagerie: Conveyor is at Row 9, Col 6..11 (X=48..95).
                            # Feet at Row 9 -> Y = 9*8 - 16 = 56.
                            # Place Willy on conveyor at X=70, Y=56.
                            debug write memory 0xC000 70
                            debug write memory 0xC001 56
                            debug write memory 0xC00F 1
                            debug write memory 0xC00E 0
                            debug write memory 0xC010 0
                            debug write memory 0xC011 0
                            debug write memory 0xC014 0
                            log_state "Menagerie Init" $fp
                            
                            # Let conveyor drag Willy (direction 0 = left)
                            after realtime 0.3 {
                                log_state "Menagerie After Drag" $fp
                                
                                # Now test vertical jump on Menagerie conveyor
                                keymatrixdown 8 1 ;# Space
                                after realtime 0.04 {
                                    log_state "Menagerie Jump Frame 1" $fp
                                    keymatrixup 8 1
                                    after realtime 0.2 {
                                        log_state "Menagerie Mid-Jump" $fp
                                        after realtime 0.4 {
                                            log_state "Menagerie Landed" $fp
                                            
                                            # Skip to Room 3 (Abandoned Uranium Workings)
                                            keymatrixdown 4 64
                                            after realtime 0.2 {
                                                keymatrixup 4 64
                                                after realtime 1.0 {
                                                    # Conveyor at Row 10, Col 1..3 (X=8..31).
                                                    # Feet at Row 10 -> Y = 10*8 - 16 = 64.
                                                    # Place Willy on conveyor at X=16, Y=64.
                                                    debug write memory 0xC000 16
                                                    debug write memory 0xC001 64
                                                    debug write memory 0xC00F 1
                                                    debug write memory 0xC00E 0
                                                    debug write memory 0xC010 0
                                                    debug write memory 0xC011 0
                                                    debug write memory 0xC014 0
                                                    log_state "Uranium Init" $fp
                                                    
                                                    # Let conveyor drag Willy (direction 1 = right)
                                                    after realtime 0.3 {
                                                        log_state "Uranium After Drag" $fp
                                                        
                                                        # Test vertical jump on Uranium conveyor
                                                        keymatrixdown 8 1 ;# Space
                                                        after realtime 0.04 {
                                                            log_state "Uranium Jump Frame 1" $fp
                                                            keymatrixup 8 1
                                                            after realtime 0.2 {
                                                                log_state "Uranium Mid-Jump" $fp
                                                                after realtime 0.4 {
                                                                    log_state "Uranium Landed" $fp
                                                                    close $fp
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
                }
            }
        }
    }
}
