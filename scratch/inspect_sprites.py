with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024

def inspect_guardians(room_num):
    r_start = base_room0 + room_num * 1024
    room = tzx[r_start : r_start + 1024]
    name = room[512:544].decode('latin1')
    print(f"=== Room {room_num}: '{name}' ===")
    gg = room[768:1024]
    # Each frame is 16x16 pixels. In ZX Spectrum Manic Miner:
    # 16 lines, 2 bytes per line = 32 bytes per frame.
    # 8 frames: 0..7 (8 * 32 = 256 bytes)
    for f in range(8):
        frame_bytes = gg[f*32 : (f+1)*32]
        print(f"Frame {f}:")
        for y in range(16):
            b1 = frame_bytes[y*2]
            b2 = frame_bytes[y*2 + 1]
            line_str = f"{b1:08b}{b2:08b}".replace('0', ' ').replace('1', '#')
            print(f"  {line_str}")

inspect_guardians(12)
inspect_guardians(6)
