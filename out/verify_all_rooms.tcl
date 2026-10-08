after time 7.5 { keymatrixdown 7 128 }
after time 7.8 { keymatrixup 7 128 }

# At 9.0s: Room 0 (Central Cavern)
after time 9.0 {
    screenshot out/verify_room0.png
    # Press Q to go to Room 1 (The Cold Room)
    keymatrixdown 4 64
}
after time 9.2 {
    keymatrixup 4 64
}

# At 9.8s: Room 1 (The Cold Room)
after time 9.8 {
    screenshot out/verify_room1.png
    # Press Q 3 times to go to Room 4
    keymatrixdown 4 64
}
after time 10.0 { keymatrixup 4 64 }
after time 10.2 { keymatrixdown 4 64 }
after time 10.4 { keymatrixup 4 64 }
after time 10.6 { keymatrixdown 4 64 }
after time 10.8 { keymatrixup 4 64 }

# At 11.4s: Room 4 (Eugene's Lair)
after time 11.4 {
    screenshot out/verify_room4.png
    # Now press A 5 times to go back to Room 19
    keymatrixdown 2 64
}
after time 11.6 { keymatrixup 2 64 }
after time 11.8 { keymatrixdown 2 64 }
after time 12.0 { keymatrixup 2 64 }
after time 12.2 { keymatrixdown 2 64 }
after time 12.4 { keymatrixup 2 64 }
after time 12.6 { keymatrixdown 2 64 }
after time 12.8 { keymatrixup 2 64 }
after time 13.0 { keymatrixdown 2 64 }
after time 13.2 { keymatrixup 2 64 }

# At 13.8s: Should be Room 19 (The Final Barrier)
after time 13.8 {
    screenshot out/verify_room19.png
    # Press A to go to Room 18 (Solar Power Generator)
    keymatrixdown 2 64
}
after time 14.0 { keymatrixup 2 64 }

# At 14.6s: Room 18
after time 14.6 {
    screenshot out/verify_room18.png
    # Press A to go to Room 17 (Amoebatrons' Revenge)
    keymatrixdown 2 64
}
after time 14.8 { keymatrixup 2 64 }

# At 15.4s: Room 17
after time 15.4 {
    screenshot out/verify_room17.png
    # Press A to go to Room 16 (The Warehouse)
    keymatrixdown 2 64
}
after time 15.6 { keymatrixup 2 64 }

# At 16.2s: Room 16
after time 16.2 {
    screenshot out/verify_room16.png
    exit
}
