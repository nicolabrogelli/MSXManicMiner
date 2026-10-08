after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }
# Go to room 19 with key A
after time 9.2 { keymatrixdown 2 64 }
after time 9.5 { keymatrixup 2 64 }

# At 10.5s: freeze or disable vertical guardian so it doesn't kill Willy during walk test
after time 10.2 {
    set base [expr {0xC0EB + 11}]
    # move guardian out of way (X=100, Y=120)
    debug write memory [expr {$base + 2}] 100
    debug write memory [expr {$base + 3}] 120
    debug write memory [expr {$base + 4}] 120
    debug write memory [expr {$base + 5}] 120
}

# Teleport Willy to upper right platform: X=224, Y=48
after time 10.5 {
    debug write memory 0xC000 224
    debug write memory 0xC001 48
}

# Press Left (Row 8, Bit 4 = 16)
after time 11.0 {
    keymatrixdown 8 16
}

after time 11.4 {
    screenshot out/willy_walking_left1.png
}

after time 11.8 {
    screenshot out/willy_walking_left2.png
    keymatrixup 8 16
    # Press Jump (Row 8, Bit 0 = 1)
    keymatrixdown 8 1
}

after time 12.2 {
    screenshot out/willy_jumping.png
    keymatrixup 8 1
}

after time 12.8 {
    screenshot out/willy_after_jump.png
    exit
}
