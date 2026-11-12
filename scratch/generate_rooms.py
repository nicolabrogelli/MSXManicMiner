import os

with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024

def mirror_byte(b):
    return int('{:08b}'.format(b)[::-1], 2)

def mirror_frame(fb):
    res = bytearray(32)
    for y in range(16):
        res[y*2] = mirror_byte(fb[y*2+1])
        res[y*2+1] = mirror_byte(fb[y*2])
    return bytes(res)

def format_defb(bytes_data, per_line=8, indent="\tDEFB "):
    lines = []
    for i in range(0, len(bytes_data), per_line):
        chunk = bytes_data[i:i+per_line]
        lines.append(indent + ','.join(f"{b:3d}" for b in chunk))
    return '\n'.join(lines)

def generate_room_asm(room_num, room_prefix, room_name_str, fix_room12_sprites=False):
    r_start = base_room0 + room_num * 1024
    room = tzx[r_start : r_start + 1024]
    
    # Check length
    assert len(room) == 1024, f"Room {room_num} length is {len(room)}, expected 1024"
    
    # 0..511: Layout
    layout = room[0:512]
    layout_lines = []
    for r in range(16):
        row = layout[r*32 : (r+1)*32]
        layout_lines.append(f"\t; Riga {r}")
        for c in range(0, 32, 8):
            chunk = row[c:c+8]
            layout_lines.append("\tDEFB " + ','.join(f"{b:3d}" for b in chunk))
    layout_asm = '\n'.join(layout_lines)
    
    # 512..543: Name
    assert len(room_name_str) == 32
    
    # 544..615: Tiles (8 tiles * 9 bytes)
    tile_names = [
        'Background', 'Floor', 'CrumblingFloor', 'Wall',
        'Conveyor', 'Nasty1', 'Nasty2', 'Extra'
    ]
    tiles_asm = []
    for i, tname in enumerate(tile_names):
        tb = room[544+i*9 : 544+(i+1)*9]
        attr = tb[0]
        bm = list(tb[1:])
        tiles_asm.append(f"{room_prefix}{tname}:")
        tiles_asm.append(f"\tDEFB {attr:3d}, " + ','.join(f"{b:3d}" for b in bm))
        tiles_asm.append("")
    tiles_asm_str = '\n'.join(tiles_asm)
    
    # 616..622: Willy (7 bytes)
    wb = room[616:623]
    willy_attr_addr = wb[4] + wb[5]*256
    willy_asm = f"""{room_prefix}WillyAppearanceAndPosition:
\tDEFB {wb[0]:3d}                              ; Y pixel * 2
\tDEFB {wb[1]:3d}                              ; Animation frame
\tDEFB {wb[2]:3d}                              ; Direction
\tDEFB {wb[3]:3d}                              ; Airborne status
\tDEFW {willy_attr_addr:<5d}                            ; AttrAddr
\tDEFB {wb[6]:3d}                              ; Jumping animation counter"""

    # 623..626: Conveyor (4 bytes)
    cb = room[623:627]
    conveyor_vram = cb[1] + cb[2]*256
    conveyor_asm = f"""{room_prefix}ConveyorData:
\tDEFB {cb[0]:3d}                                ; Direzione
\tDEFW {conveyor_vram:<5d}                            ; Locazione VRAM Spectrum
\tDEFB {cb[3]:3d}                                ; Lunghezza blocchi"""

    # 627..628: Border & Apex (2 bytes)
    border_apex_asm = f"""{room_prefix}BorderColor:
\tDEFB {room[627]:3d}                                ; Colore bordo MSX

{room_prefix}ApexPause:
\tDEFB {room[628]:3d}                                ; Apex Pause standard"""

    # 629..654: Items (26 bytes)
    ib = room[629:655]
    items_asm_lines = [f"{room_prefix}LocationColorItems:"]
    p = 0
    item_num = 1
    while p < len(ib):
        if ib[p] == 255:
            items_asm_lines.append(f"\tDEFB 255                                ; Terminatore lista item")
            p += 1
            while p < len(ib):
                items_asm_lines.append(f"\tDEFB {ib[p]:3d}                                ; Padding")
                p += 1
            break
        attr = ib[p]
        addr = ib[p+1] + ib[p+2]*256
        b3 = ib[p+3]
        b4 = ib[p+4]
        items_asm_lines.append(f"\tDEFB {attr:3d}                                ; Item {item_num} Attr")
        items_asm_lines.append(f"\tDEFW {addr:<5d}                              ; AttrAddr")
        items_asm_lines.append(f"\tDEFB {b3:3d}, {b4:3d}")
        p += 5
        item_num += 1
    items_asm_str = '\n'.join(items_asm_lines)

    # 655..691: Portal (37 bytes: 1B attr + 32B graphic + 2B attrAddr + 2B scrAddr)
    pb = room[655:692]
    portal_attr = pb[0]
    portal_gfx = pb[1:33]
    portal_attr_addr = pb[33] + pb[34]*256
    portal_scr_addr = pb[35] + pb[36]*256
    portal_gfx_lines = []
    for g in range(0, 32, 8):
        portal_gfx_lines.append("\tDEFB " + ','.join(f"{b:3d}" for b in portal_gfx[g:g+8]))
    portal_gfx_str = '\n'.join(portal_gfx_lines)
    portal_asm = f"""{room_prefix}Portal:
\tDEFB {portal_attr:3d}                               ; Attributo colore
{portal_gfx_str}
\tDEFW {portal_attr_addr:<5d}                            ; AttrAddr
\tDEFW {portal_scr_addr:<5d}                            ; ScrAddr"""

    # 692..699: ItemGraphic (8 bytes)
    igb = room[692:700]
    item_gfx_asm = f"""{room_prefix}ItemGraphic:
\tDEFB """ + ','.join(f"{b:3d}" for b in igb)

    # 700..701: InitialAir & GameClock (2 bytes)
    air_clock_asm = f"""{room_prefix}InitialAir:
\tDEFB {room[700]:3d}                               ; Riserva aria

{room_prefix}GameClock:
\tDEFB {room[701]:3d}                              ; Clock divisore standard"""

    # 702..730: HorizontalGuardians (29 bytes: 4 slots * 7B + 1B terminator)
    hgb = room[702:731]
    hg_asm_lines = [f"{room_prefix}HorizontalGuardians:"]
    for s in range(4):
        slot = hgb[s*7 : (s+1)*7]
        attr = slot[0]
        if attr == 0 or attr == 255:
            hg_asm_lines.append(f"\tDEFB " + ','.join(f"{b:3d}" for b in slot) + f"\t\t\t; Guardiano {s+1} (inutilizzato)")
        else:
            addr = slot[1] + slot[2]*256
            anim = slot[3]
            frame = slot[4]
            min_lim = slot[5]
            max_lim = slot[6]
            hg_asm_lines.append(f"\tDEFB {attr:3d}\t\t\t\t\t\t\t; Guardiano {s+1}: Attr")
            hg_asm_lines.append(f"\tDEFW {addr:<5d}\t\t\t\t\t\t; Start AttrAddr")
            hg_asm_lines.append(f"\tDEFB {anim:3d}\t\t\t\t\t\t\t; Anim mask")
            hg_asm_lines.append(f"\tDEFB {frame:3d}\t\t\t\t\t\t\t; Frame iniziale")
            hg_asm_lines.append(f"\tDEFB {min_lim:3d}\t\t\t\t\t\t\t; Min Col limit")
            hg_asm_lines.append(f"\tDEFB {max_lim:3d}\t\t\t\t\t\t\t; Max Col limit")
    hg_asm_lines.append(f"\tDEFB {hgb[28]:3d}\t\t\t\t\t\t\t; Terminatore lista guardiani orizzontali")
    hg_asm_str = '\n'.join(hg_asm_lines)

    # 731..735: AirSpeed & VGuardians (5 bytes)
    as_vg_asm = f"""{room_prefix}AirSpeed:
\tDEFB {room[731]:3d}                                ; Air speed preset standard

{room_prefix}Unused2:
\tDEFB {room[732]:3d}                                ; Riserva

{room_prefix}VGuardians:
\tDEFB {room[733]:3d}                              ; Terminatore: nessun guardiano verticale

{room_prefix}Unused3:
\tDEFB {room[734]:3d}, {room[735]:3d}                             ; Riserva (2 byte)"""

    # 736..767: GraphicElement (32 bytes)
    geb = room[736:768]
    ge_lines = []
    for g in range(0, 32, 8):
        ge_lines.append("\tDEFB " + ','.join(f"{b:3d}" for b in geb[g:g+8]))
    ge_str = '\n'.join(ge_lines)
    ge_asm = f"""{room_prefix}GraphicElement:
{ge_str}"""

    # 768..1023: GraphicGuardian (256 bytes)
    gg = bytearray(room[768:1024])
    if fix_room12_sprites:
        # For Room 12: frames 4..7 contain the 4 rolling phases of the car.
        # Mirror them and arrange:
        # Frame 0..3: car facing right (phases 0, 1, 2, 3)
        # Frame 4..7: car mirrored facing left (phases 3, 2, 1, 0, so that 7 is phase 0 left)
        car_r0 = bytes(room[768+4*32 : 768+5*32])
        car_r1 = bytes(room[768+5*32 : 768+6*32])
        car_r2 = bytes(room[768+6*32 : 768+7*32])
        car_r3 = bytes(room[768+7*32 : 768+8*32])
        
        car_l0 = mirror_frame(car_r0)
        car_l1 = mirror_frame(car_r1)
        car_l2 = mirror_frame(car_r2)
        car_l3 = mirror_frame(car_r3)
        
        gg[0*32 : 1*32] = car_r0
        gg[1*32 : 2*32] = car_r1
        gg[2*32 : 3*32] = car_r2
        gg[3*32 : 4*32] = car_r3
        gg[4*32 : 5*32] = car_l3
        gg[5*32 : 6*32] = car_l2
        gg[6*32 : 7*32] = car_l1
        gg[7*32 : 8*32] = car_l0
    
    gg_lines = []
    for f in range(8):
        frame_bytes = gg[f*32 : (f+1)*32]
        dir_comment = f"; Frame {f}"
        if fix_room12_sprites:
            if f < 4:
                dir_comment += f" (Movimento verso destra - fase {f})"
            else:
                dir_comment += f" (Movimento verso sinistra - fase {7-f})"
        gg_lines.append(f"\t{dir_comment}")
        for r in range(0, 32, 8):
            gg_lines.append("\tDEFB " + ','.join(f"{b:3d}" for b in frame_bytes[r:r+8]))
    gg_asm_str = '\n'.join(gg_lines)
    gg_asm = f"""{room_prefix}GraphicGuardian:
{gg_asm_str}"""

    # Assemble full room text
    full_asm = f""";===========================================================================
; {room_prefix[:-1]}.asm
;
; Lost in the Mine - {room_prefix[:-1]} (1024 Bytes totali esatti)
;
; {room_prefix}Layout            Size 512 Byte, Offset   0
; {room_prefix}Tile              Size  32 Byte, Offset 512
; {room_prefix}Background        Size   9 Byte, Offset 544
; {room_prefix}Floor             Size   9 Byte, Offset 553
; {room_prefix}CrumblingFloor    Size   9 Byte, Offset 562
; {room_prefix}Wall              Size   9 Byte, Offset 571
; {room_prefix}Conveyor          Size   9 Byte, Offset 580
; {room_prefix}Nasty1            Size   9 Byte, Offset 589
; {room_prefix}Nasty2            Size   9 Byte, Offset 598
; {room_prefix}Extra             Size   9 Byte, Offset 607
; {room_prefix}WillyAppearanceAndPosition Size 7 Byte, Offset 616
; {room_prefix}ConveyorData      Size   4 Byte, Offset 623
; {room_prefix}BorderColor       Size   1 Byte, Offset 627
; {room_prefix}ApexPause         Size   1 Byte, Offset 628
; {room_prefix}LocationColorItems Size 26 Byte, Offset 629
; {room_prefix}Portal            Size  37 Byte, Offset 655
; {room_prefix}ItemGraphic       Size   8 Byte, Offset 692
; {room_prefix}InitialAir        Size   1 Byte, Offset 700
; {room_prefix}GameClock         Size   1 Byte, Offset 701
; {room_prefix}HorizontalGuardians Size 29 Byte, Offset 702
; {room_prefix}AirSpeed          Size   1 Byte, Offset 731
; {room_prefix}Unused2           Size   1 Byte, Offset 732
; {room_prefix}VGuardians        Size   1 Byte, Offset 733
; {room_prefix}Unused3           Size   2 Byte, Offset 734
; {room_prefix}GraphicElement    Size  32 Byte, Offset 736
; {room_prefix}GraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

\t; Matrice di Layout 16x32 (512 Byte)
{room_prefix}Layout:
{layout_asm}

; 512..543: Nome della stanza (32 caratteri ASCII)
{room_prefix}Tile:
\tDEFM "{room_name_str}"

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
{tiles_asm_str}
; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
{willy_asm}

; 623..626: Configurazione Nastro Trasportatore (4 byte)
{conveyor_asm}

; 627..628: Colore Bordo e Salto Apex (2 byte)
{border_apex_asm}

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
{items_asm_str}

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
{portal_asm}

; 692..699: Bitmap 8x8 grafica dell'Item
{item_gfx_asm}

; 700..701: Riserva Aria e Game Clock (2 byte)
{air_clock_asm}

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
{hg_asm_str}

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
{as_vg_asm}

; 736..767: Grafica Extra (32 byte)
{ge_asm}

; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
{gg_asm}
"""
    return full_asm

asm_lost05 = generate_room_asm(12, "Lost05_TheFungusLabyrinth", "      The Fungus Labyrinth      ", fix_room12_sprites=True)
asm_lost06 = generate_room_asm(6, "Lost06_CrumblingAqueduct", "       Crumbling Aqueduct       ", fix_room12_sprites=False)

with open('scratch/Lost05_test.asm', 'w', encoding='utf-8') as f:
    f.write(asm_lost05)

with open('scratch/Lost06_test.asm', 'w', encoding='utf-8') as f:
    f.write(asm_lost06)

print("Generated test files successfully!")
