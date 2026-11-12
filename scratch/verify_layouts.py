from PIL import Image

with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024

def compare_room_to_image(room_num, img_path):
    r_start = base_room0 + room_num * 1024
    room = tzx[r_start : r_start + 1024]
    name = room[512:544].decode('latin1')
    layout = room[0:512]
    
    im = Image.open(img_path).resize((256, 192), Image.NEAREST)
    print(f"=== Room {room_num}: '{name}' vs {img_path} ===")
    
    # In Manic Miner, playfield is 16 rows, 32 columns.
    # Each tile is 8x8 pixels.
    # Let's inspect the layout grid:
    for r in range(16):
        row_tiles = layout[r*32 : (r+1)*32]
        # check colors in image for this row
        # let's print a simplified view: '.' for 0, tile byte for others
        row_str = ' '.join(f"{b:2d}" if b != 0 else " ." for b in row_tiles)
        print(f"Row {r:2d}: {row_str}")

compare_room_to_image(12, 'assets/img/mm2.png')
compare_room_to_image(6, 'assets/img/mm3.png')
