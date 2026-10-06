;===========================================================================
; rooms_bank2.asm - Manic Miner Rooms 16..19 + Landscape Data (Bank 2)
; Address range: $8000..$BFFF (16 KB)
;===========================================================================

    include "../rooms/TheWarehouse.asm"                ; ID 16 ($8000)
    include "../rooms/AmoebatronsRevenge.asm"          ; ID 17 ($8400)
    include "../rooms/SolarPowerGenerator.asm"         ; ID 18 ($8800)
    include "../rooms/TheFInalBarrier.asm"             ; ID 19 ($8C00)

    ; Landscape graphic data for The Final Barrier ($9000)
    include "../data/datalandscape.asm"
