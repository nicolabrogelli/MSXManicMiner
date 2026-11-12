;===========================================================================
; rooms_lost_bank3.asm - Lost in the Mine Rooms 00..15 (Bank 3)
; Address range: $8000..$BFFF (16 KB)
; Each room is exactly 1024 bytes. 16 rooms * 1024 = 16384 bytes.
;===========================================================================

    include "../rooms_lost/Lost00_TheForgottenOutpost.asm"      ; ID 00 ($8000)
    include "../rooms_lost/Lost01_MagmaGrotto.asm"              ; ID 01 ($8400)
    include "../rooms_lost/Lost02_DeepMagmaChamber.asm"         ; ID 02 ($8800)
    include "../rooms_lost/Lost03_TheFloodedGallery.asm"        ; ID 03 ($8C00)
    include "../rooms_lost/Lost04_AncientDwarvenForge.asm"      ; ID 04 ($9000)
    include "../rooms_lost/Lost05_TheFungusLabyrinth.asm"       ; ID 05 ($9400)
    include "../rooms_lost/Lost06_CrumblingAqueduct.asm"        ; ID 06 ($9800)
    include "../rooms_lost/Lost07_TheClockworkCore.asm"         ; ID 07 ($9C00)
    include "../rooms_lost/Lost08_EchoingCatacombs.asm"         ; ID 08 ($A000)
    include "../rooms_lost/Lost09_TheLostLaboratory.asm"        ; ID 09 ($A400)
    include "../rooms_lost/Lost10_ToxicSteamVents.asm"          ; ID 10 ($A800)
    include "../rooms_lost/Lost11_TheSubterraneanVault.asm"     ; ID 11 ($AC00)
    include "../rooms_lost/Lost12_ChasmOfDespair.asm"           ; ID 12 ($B000)
    include "../rooms_lost/Lost13_TheEmeraldCavern.asm"         ; ID 13 ($B400)
    include "../rooms_lost/Lost14_ForgottenTrainStation.asm"    ; ID 14 ($B800)
    include "../rooms_lost/Lost15_TheAbyssalRift.asm"           ; ID 15 ($BC00)
