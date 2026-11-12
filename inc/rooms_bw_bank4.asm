;===========================================================================
; rooms_bw_bank4.asm - Manic Miner B/N Rooms 00..15 (Bank 4)
; Address range: $8000..$BFFF (16 KB)
; Each room is exactly 1024 bytes. 16 rooms * 1024 = 16384 bytes.
;===========================================================================

    include "../rooms_bw/CentralCavern.asm"               ; ID 00 ($8000)
    include "../rooms_bw/TheColdRoom.asm"                 ; ID 01 ($8400)
    include "../rooms_bw/TheMenagerie.asm"                ; ID 02 ($8800)
    include "../rooms_bw/AbandonedUraniumWorkings.asm"    ; ID 03 ($8C00)
    include "../rooms_bw/EugeneLair.asm"                  ; ID 04 ($9000)
    include "../rooms_bw/ProcessingPlant.asm"             ; ID 05 ($9400)
    include "../rooms_bw/TheVat.asm"                      ; ID 06 ($9800)
    include "../rooms_bw/MinerWillymeetstheKongBeast.asm" ; ID 07 ($9C00)
    include "../rooms_bw/WackyAmoebatrons.asm"            ; ID 08 ($A000)
    include "../rooms_bw/TheEndorianForest.asm"           ; ID 09 ($A400)
    include "../rooms_bw/AttackoftheMutantTelephones.asm" ; ID 10 ($A800)
    include "../rooms_bw/ReturnoftheAlienKongBeast.asm"   ; ID 11 ($AC00)
    include "../rooms_bw/OreRefinery.asm"                 ; ID 12 ($B000)
    include "../rooms_bw/SkylabLandingBay.asm"            ; ID 13 ($B400)
    include "../rooms_bw/TheBanck.asm"                    ; ID 14 ($B800)
    include "../rooms_bw/TheSixteenthCavern.asm"          ; ID 15 ($BC00)
