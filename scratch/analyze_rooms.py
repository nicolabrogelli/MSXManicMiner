import os

with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024

def analyze_room(room_num):
    r_start = base_room0 + room_num * 1024
    room = tzx[r_start : r_start + 1024]
    name = room[512:544].decode('latin1')
    print(f"==================================================")
    print(f"ROOM {room_num}: '{name}' (start {r_start})")
    print(f"==================================================")
    
    # Layout 16x32
    layout = room[0:512]
    print("Unique layout tile numbers:", sorted(set(layout)))
    
    # Tiles (544..615)
    tiles = ['Background', 'Floor', 'CrumblingFloor', 'Wall', 'Conveyor', 'Nasty1', 'Nasty2', 'Extra']
    for i, t in enumerate(tiles):
        tb = room[544+i*9 : 544+(i+1)*9]
        print(f"  {t:15s}: attr={tb[0]:3d}, bitmap={list(tb[1:])}")
        
    # Willy (616..622)
    wb = room[616:623]
    print(f"Willy: Y={wb[0]}, frame={wb[1]}, dir={wb[2]}, air={wb[3]}, attrAddr={wb[4]+wb[5]*256}, jump={wb[6]}")
    
    # Conveyor (623..626)
    cb = room[623:627]
    print(f"Conveyor: dir={cb[0]}, vram={cb[1]+cb[2]*256}, len={cb[3]}")
    
    # Border & Apex (627..628)
    print(f"Border={room[627]}, ApexPause={room[628]}")
    
    # Items (629..654)
    ib = room[629:655]
    print(f"Items raw ({len(ib)} bytes):", list(ib))
    p = 0
    item_num = 1
    while p < len(ib):
        if ib[p] == 255:
            print(f"  Item terminator 255 at index {p}")
            break
        attr = ib[p]
        addr = ib[p+1] + ib[p+2]*256
        b3 = ib[p+3]
        b4 = ib[p+4]
        # Calculate row and col from ZX spectrum screen address:
        # Spectrum attr addr = 22528 + row*32 + col
        # If addr in 22528..23295:
        row = (addr - 22528) // 32
        col = (addr - 22528) % 32
        print(f"  Item {item_num}: attr={attr}, addr={addr} (Row {row}, Col {col}), b3={b3}, b4={b4}")
        p += 5
        item_num += 1
        
    # Portal (655..691)
    pb = room[655:692]
    print(f"Portal: attr={pb[0]}, attrAddr={pb[33]+pb[34]*256}, scrAddr={pb[35]+pb[36]*256}")
    portal_row = (pb[33]+pb[34]*256 - 22528) // 32
    portal_col = (pb[33]+pb[34]*256 - 22528) % 32
    print(f"  Portal pos: Row {portal_row}, Col {portal_col}")
    
    # Item graphic (692..699)
    print("Item Graphic (8 bytes):", list(room[692:700]))
    
    # Air & Clock (700..701)
    print(f"Air={room[700]}, Clock={room[701]}")
    
    # Horizontal guardians (702..730)
    hgb = room[702:731]
    for g in range(4):
        slot = hgb[g*7:(g+1)*7]
        attr = slot[0]
        addr = slot[1] + slot[2]*256
        row = (addr - 22528) // 32 if addr >= 22528 else -1
        col = (addr - 22528) % 32 if addr >= 22528 else -1
        print(f"  H-Guardian slot {g+1}: attr={attr}, addr={addr} (Row {row}, Col {col}), anim={slot[3]}, frame={slot[4]}, min={slot[5]}, max={slot[6]}")
    print("H-Guardians terminator:", hgb[28])
    
    # AirSpeed & VGuardians (731..735)
    as_vg = room[731:736]
    print(f"AirSpeed..VGuardians (5 bytes):", list(as_vg))
    print(f"  AirSpeed={as_vg[0]}, Unused2={as_vg[1]}, VGuardians={as_vg[2]}, Unused3={list(as_vg[3:5])}")
    
    # Graphic Element (736..767)
    print("Graphic Element non-zero?", any(b != 0 for b in room[736:768]))
    if any(b != 0 for b in room[736:768]):
        print("Graphic Element (32 bytes):", list(room[736:768]))
        
    # Graphic Guardian (768..1023)
    print(f"Graphic Guardian (256 bytes) non-zero? {any(b != 0 for b in room[768:1024])}")
    
    return room

r12 = analyze_room(12)
r6 = analyze_room(6)
