;===========================================================================
; macro.asm - Useful macros for MSX Manic Miner
;===========================================================================

    MACRO ITEM room_sublabel, x, y, color, state
        db (room_sublabel - RoomsListTable) / 2, x, y, color, state
    ENDM

    MACRO ROOM room_sublabel
        db (room_sublabel - RoomsListTable) / 2
    ENDM
