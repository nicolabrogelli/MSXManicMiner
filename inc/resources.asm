;===========================================================================
; resources.asm - Room Tables and Bank Mapping for MSX Manic Miner
;===========================================================================

RoomsListTable:
    dw CentralCavernLayout              ; 00
    dw TheColdRoomLayout                ; 01
    dw TheMenagerieLayout               ; 02
    dw AbandonedUraniumWorkingsLayout   ; 03
    dw EugeneLairLayout                 ; 04
    dw ProcessingPlantLayout            ; 05
    dw TheVatLayout                     ; 06
    dw MinerWillymeetstheKongBeastLayout ; 07
    dw WackyAmoebatronsLayout           ; 08
    dw TheEndorianForestLayout          ; 09
    dw AttackoftheMutantTelephonesLayout ; 10
    dw ReturnoftheAlienKongBeastLayout  ; 11
    dw OreRefineryLayout                ; 12
    dw SkylabLandingBayLayout           ; 13
    dw TheBanckLayout                   ; 14
    dw TheSixteenthCavernLayout         ; 15
    dw TheWarehouseLayout               ; 16
    dw AmoebatronsRevengeLayout         ; 17
    dw SolarPowerGeneratorLayout        ; 18
    dw TheFinalBarrierLayout            ; 19
RoomsListTableEnd:

RoomsBankTable:
    db 1, 1, 1, 1, 1, 1, 1, 1           ; Stanze 00..07 in Banco 1
    db 1, 1, 1, 1, 1, 1, 1, 1           ; Stanze 08..15 in Banco 1
    db 2, 2, 2, 2                       ; Stanze 16..19 in Banco 2

RoomsBankTableBW:
    db 4, 4, 4, 4, 4, 4, 4, 4           ; Stanze 00..07 in Banco 4 (B/N)
    db 4, 4, 4, 4, 4, 4, 4, 4           ; Stanze 08..15 in Banco 4 (B/N)
    db 5, 5, 5, 5                       ; Stanze 16..19 in Banco 5 (B/N)
