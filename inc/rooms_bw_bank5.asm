;===========================================================================
; rooms_bw_bank5.asm - Manic Miner B/N Rooms 16..19 + Landscape Data (Bank 5)
; Address range: $8000..$BFFF (16 KB)
;===========================================================================

    include "../rooms_bw/TheWarehouse.asm"                ; ID 16 ($8000)
    include "../rooms_bw/AmoebatronsRevenge.asm"          ; ID 17 ($8400)
    include "../rooms_bw/SolarPowerGenerator.asm"         ; ID 18 ($8800)
    include "../rooms_bw/TheFInalBarrier.asm"             ; ID 19 ($8C00)

    ; Landscape graphic data for The Final Barrier ($9000)
    include "../data/datalandscape_bw.asm"
