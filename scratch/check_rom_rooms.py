with open('out/ManicMiner.rom', 'rb') as f:
    rom = f.read()

print('ROM length:', len(rom))

# Bank 1: offset 0x4000
for i in range(16):
    r_offset = 0x4000 + i * 1024
    name_bytes = rom[r_offset + 512 : r_offset + 544]
    name = bytes([b if 32 <= b < 127 else 32 for b in name_bytes]).decode('ascii')
    print(f'Room {i:02d}: "{name}"')

# Bank 2: offset 0x8000
for i in range(4):
    r_offset = 0x8000 + i * 1024
    name_bytes = rom[r_offset + 512 : r_offset + 544]
    name = bytes([b if 32 <= b < 127 else 32 for b in name_bytes]).decode('ascii')
    print(f'Room {16+i:02d}: "{name}"')
