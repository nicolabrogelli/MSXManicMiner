with open('rooms_lost/Lost04_AncientDwarvenForge.asm', 'r') as f:
    text = f.read()

# Extract layout lines
lines = text.splitlines()
layout_bytes = []
in_layout = False
for l in lines:
    if 'Lost04_AncientDwarvenForgeLayout:' in l:
        in_layout = True
        continue
    if in_layout:
        if 'Lost04_AncientDwarvenForgeTile:' in l or '512..543' in l:
            break
        if 'DEFB' in l:
            parts = l.split(';')[0].replace('DEFB', '').split(',')
            for p in parts:
                p = p.strip()
                if p:
                    layout_bytes.append(int(p))

print(f"Total layout bytes: {len(layout_bytes)}")

# Let's map existing items:
# Item 1: (Row 2, Col 13)
# Item 2: (Row 6, Col 14)
# Item 3: (Row 8, Col 2)
# Item 4: (Row 13, Col 29)
# Portal: (Row 13, Col 15)
# Willy: (Row 13, Col 2)
# Guardians:
# G1: Row 13, Col 9 (min 161, max 169)
# G2: Row 11, Col 11 (min 107, max 111)
# G4: Row 7, Col 18 (min 242, max 245)

items = {(2, 13): 'I1', (6, 14): 'I2', (8, 2): 'I3', (13, 29): 'I4'}

for r in range(16):
    row_chars = []
    for c in range(32):
        t = layout_bytes[r*32 + c]
        if (r, c) in items:
            row_chars.append(items[(r, c)])
        elif (r, c) == (13, 15):
            row_chars.append('PO')
        elif (r, c) == (13, 2):
            row_chars.append('WY')
        elif t == 0:
            row_chars.append(' .')
        elif t == 66: # Floor
            row_chars.append('FL')
        elif t == 50: # Wall
            row_chars.append('WL')
        elif t == 2: # Crumble
            row_chars.append('CR')
        elif t == 68: # Conveyor
            row_chars.append('CV')
        elif t == 4: # Nasty1
            row_chars.append('N1')
        elif t == 5: # Nasty2
            row_chars.append('N2')
        elif t == 7: # Extra
            row_chars.append('EX')
        else:
            row_chars.append(f'{t:2d}')
    print(f"R{r:2d}: " + ' '.join(row_chars))
