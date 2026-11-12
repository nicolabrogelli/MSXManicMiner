with open('out/ManicMiner.rom', 'rb') as f:
    rom = f.read()

print('ROM total size:', len(rom))

# Bank 4: offset 0x10000 (since Bank 0 is 0x0000..0x3FFF, Bank 1 is 0x4000..0x7FFF, Bank 2 is 0x8000..0xBFFF, Bank 3 is 0xC000..0xFFFF, Bank 4 is 0x10000..0x13FFF)
print('\n--- BANK 4 (B/N Rooms 00..15) ---')
for i in range(16):
    r_offset = 0x10000 + i * 1024
    name_bytes = rom[r_offset + 512 : r_offset + 544]
    name = bytes([b if 32 <= b < 127 else 32 for b in name_bytes]).decode('ascii').strip()
    border = rom[r_offset + 627]
    print(f'Room {i:02d}: "{name}", BorderColor={border}')

print('\n--- BANK 5 (B/N Rooms 16..19) ---')
for i in range(4):
    r_offset = 0x14000 + i * 1024
    name_bytes = rom[r_offset + 512 : r_offset + 544]
    name = bytes([b if 32 <= b < 127 else 32 for b in name_bytes]).decode('ascii').strip()
    border = rom[r_offset + 627]
    print(f'Room {16+i:02d}: "{name}", BorderColor={border}')
