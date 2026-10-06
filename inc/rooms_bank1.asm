;===========================================================================
; rooms_bank1.asm - Manic Miner Rooms 00..15 (ASCII-16 MegaROM Bank 1)
; Address range: $8000..$BFFF (16 KB)
; Each room is exactly 1024 bytes. 16 rooms * 1024 = 16384 bytes.
;===========================================================================

    include "../rooms/CentralCavern.asm"               ; ID 00 ($8000)
    include "../rooms/TheColdRoom.asm"                 ; ID 01 ($8400)
    include "../rooms/TheMenagerie.asm"                ; ID 02 ($8800)
    include "../rooms/AbandonedUraniumWorkings.asm"    ; ID 03 ($8C00)
    include "../rooms/EugeneLair.asm"                  ; ID 04 ($9000)
    include "../rooms/ProcessingPlant.asm"             ; ID 05 ($9400)
    include "../rooms/TheVat.asm"                      ; ID 06 ($9800)
    include "../rooms/MinerWillymeetstheKongBeast.asm" ; ID 07 ($9C00)
    include "../rooms/WackyAmoebatrons.asm"            ; ID 08 ($A000)
    include "../rooms/TheEndorianForest.asm"           ; ID 09 ($A400)
    include "../rooms/AttackoftheMutantTelephones.asm" ; ID 10 ($A800)
    include "../rooms/ReturnoftheAlienKongBeast.asm"   ; ID 11 ($AC00)
    include "../rooms/OreRefinery.asm"                 ; ID 12 ($B000)
    include "../rooms/SkylabLandingBay.asm"            ; ID 13 ($B400)
    include "../rooms/TheBanck.asm"                    ; ID 14 ($B800)
    include "../rooms/TheSixteenthCavern.asm"          ; ID 15 ($BC00)
