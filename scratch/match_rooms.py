from PIL import Image

# ZX Spectrum ROM font or we can just extract the character bitmaps from mm2/mm3 or compare against the 20 room names
# In scratch/Manic Miner 2.tzx, let's see which room names match!
with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024

room_names = []
for r in range(20):
    r_start = base_room0 + r * 1024
    r_name = tzx[r_start+512 : r_start+544].decode('latin1')
    room_names.append((r, r_name))

print("Room names:")
for r, name in room_names:
    print(f"{r:2d}: '{name}'")
