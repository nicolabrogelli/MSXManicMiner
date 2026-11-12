with open('out/ManicMiner.rom', 'rb') as f:
    rom = f.read()

# Check all 20 rooms in ROM
for i in range(20):
    if i < 16:
        offset = 0x4000 + i * 1024
    else:
        offset = 0x8000 + (i - 16) * 1024
    
    room_data = rom[offset : offset + 1024]
    name_bytes = room_data[512 : 544]
    name = bytes([b if 32 <= b < 127 else 32 for b in name_bytes]).decode('ascii').strip()
    
    # 8 tiles start at 544
    tile_attrs = [room_data[544 + t * 9] for t in range(8)]
    # Layout 0..511
    layout = room_data[:512]
    layout_vals = set(layout)
    
    unmatched = [v for v in layout_vals if v not in tile_attrs]
    print(f'Room {i:02d} ({name:30s}): tile_attrs={tile_attrs}, distinct in layout={len(layout_vals)}, unmatched={unmatched}')
